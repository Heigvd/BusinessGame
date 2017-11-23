module Parties::EtudeDeMarcheHelper
  
  # Fonction; Affiche un tableau contenant des cases a cocher
  def helper_afficher_tableau_etude_de_marche partie_id, liste_equipe_marche_coche
    code_html = ""
    # on charge et compte les marches
    liste_marche = Marche.where :script_id => partie_id
    nombre_marche = liste_marche.count
    #
    code_html += "<table>"
    # en tete
    code_html += "<tr>"
    code_html += "<td></td>"
    code_html += '<td class="td_espace"></td>'
    #
    liste_equipe = [t('equipe.rouge'), t('equipe.jaune'), t('equipe.bleu'), t('equipe.noir')]
    for equipe in liste_equipe
      code_html += '<td><b>' + equipe + '</b></td>'
      if liste_equipe.last != equipe
        code_html += '<td class="td_espace"></td>'
      end
    end
    code_html += "</tr>"
    #
    boucle = 0
    for marche in liste_marche
      code_html += "<tr>"
      code_html += '<td><b>' + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize + '</b></td>'
      code_html += '<td class="td_espace"></td>'
      # equipe rouge
      if liste_equipe_marche_coche[boucle][0] == 0
        code_html += '<td>' + check_box_tag("equipe_" + t('equipe.rouge')[0, 1] + "marche_" + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize) + '</td>'
      else
        code_html += '<td>' + check_box_tag("equipe_" + t('equipe.rouge')[0, 1] + "marche_" + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize, :checked, :value => "checked") + '</td>'
      end
      code_html += '<td class="td_espace"></td>'
      # equipe jaune
      if liste_equipe_marche_coche[boucle][0] == 0
        code_html += '<td>' + check_box_tag("equipe_" + t('equipe.jaune')[0, 1] + "marche_" + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize) + '</td>'
      else
        code_html += '<td>' + check_box_tag("equipe_" + t('equipe.jaune')[0, 1] + "marche_" + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize, :checked, :value => "checked") + '</td>'
      end
      code_html += '<td class="td_espace"></td>'
      # equipe bleu
      if liste_equipe_marche_coche[boucle][0] == 0
        code_html += '<td>' + check_box_tag("equipe_" + t('equipe.bleu')[0, 1] + "marche_" + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize) + '</td>'
      else
        code_html += '<td>' + check_box_tag("equipe_" + t('equipe.bleu')[0, 1] + "marche_" + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize, :checked, :value => "checked") + '</td>'
      end
      code_html += '<td class="td_espace"></td>'
      # equipe noir
      if liste_equipe_marche_coche[boucle][0] == 0
        code_html += '<td>' + check_box_tag("equipe_" + t('equipe.noir')[0, 1] + "marche_" + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize) + '</td>'
      else
        code_html += '<td>' + check_box_tag("equipe_" + t('equipe.noir')[0, 1] + "marche_" + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize, :checked, :value => "checked") + '</td>'
      end
      code_html += "</tr>"
      boucle += 1
    end
    #
    code_html += "</table>"
    #
    return code_html
  end

  # Fonction; permet d'afficher toutes les etudes de marches ayant ete coche a la page index
  def helper_afficher_toutes_etudes_de_marche partie_id, liste_equipe_marche_coche
    code_html = ""
    #
    liste_marche = Marche.where :script_id => partie_id
    # rouge
    boucle = 0
    for marche in liste_marche
      if liste_equipe_marche_coche[boucle][0] == 1
        code_html += helper_afficher_etude_de_marche(partie_id, t('equipe.rouge'), marche)
      end
      boucle += 1
    end
    # jaune
    boucle = 0
    for marche in liste_marche
      if liste_equipe_marche_coche[boucle][1] == 1
        code_html += helper_afficher_etude_de_marche partie_id, t('equipe.jaune'), marche
      end
      boucle += 1
    end
    # bleu
    boucle = 0
    for marche in liste_marche
      if liste_equipe_marche_coche[boucle][2] == 1
        code_html += helper_afficher_etude_de_marche partie_id, t('equipe.bleu'), marche
      end
      boucle += 1
    end
    # noir
    boucle = 0
    for marche in liste_marche
      if liste_equipe_marche_coche[boucle][3] == 1
        code_html += helper_afficher_etude_de_marche partie_id, t('equipe.noir'), marche
      end
      boucle += 1
    end
    #
    return code_html
  end

  # Fonction; Rend le code html affichant une etude de marche
  def helper_afficher_etude_de_marche partie_id, nom_equipe, marche
    partie = Partie.find partie_id
    # si l'annee de la partie est inferieur ou egal au nombre d'annee du scenario, alors ok
    if partie.annee_en_cours <= partie.nombre_annee
      #
      total_marche_annee_en_cours = ""
      total_marche_sur_3_ans = ""
      p1 = 0
      p2 = 0
      p3 = 0

      coeff_marche = partie.coefficient_quantite_marche.to_f / 100.0
      coeff_prix = partie.coefficient_prix.to_f / 100.0

      liste_parametre_marche_total_possible_annuel = Parametre.where :script_id => partie.id, :nom => t('default_scenario.model_parametre_marche_annee.marche_total_possible_annuel'), :marche_id => marche.id
      for parametre in liste_parametre_marche_total_possible_annuel
        if partie.annee_en_cours == parametre.annee
          total_marche_annee_en_cours = parametre.valeur * coeff_marche
          p1 = parametre.valeur * coeff_marche
        elsif (partie.annee_en_cours + 1) == parametre.annee
          p2 = parametre.valeur * coeff_marche
        elsif (partie.annee_en_cours + 2) == parametre.annee
          p3 = parametre.valeur * coeff_marche
        end
      end

      if p3 != 0
        total_marche_sur_3_ans = (p1 + p2 + p3)
      elsif p2 != 0
        total_marche_sur_3_ans = (p1 + p2 + p2)
      else
        total_marche_sur_3_ans = (p1 + p1 + p1)
      end

      
      prix_min = ""
      liste_unique_prix_min = Parametre.where :script_id => partie.id, :nom => t('default_scenario.model_parametre_marche_annee.prix_inferieur'), :marche_id => marche.id, :annee => partie.annee_en_cours

      if liste_unique_prix_min.nil?
        prix_min = 1
      else
        prix_min = liste_unique_prix_min[0].valeur
      end
      prix_min *= coeff_prix

      prix_max = ""
      liste_unique_prix_max = Parametre.where :script_id => partie.id, :nom => t('default_scenario.model_parametre_marche_annee.prix_superieur'), :marche_id => marche.id, :annee => partie.annee_en_cours

      if liste_unique_prix_max.nil?
        prix_max = 10000
      else
        prix_max = liste_unique_prix_max[0].valeur
      end
      prix_max *= coeff_prix
      
      prix_de_vente_moyen = HistoriqueActionCommerciale.rend_prix_de_vente_moyen partie.id, marche.id
      if prix_de_vente_moyen == 0
        prix_de_vente_moyen = t('donnee_programme.aucun_vente_sur_ce_marche')
      else
        prix_de_vente_moyen = helper_ajouter_guillement_millier(prix_de_vente_moyen).to_s + ' ' + t('donnee_programme.au_1000_unites')
      end
      
      liste_unique = Parametre.where :script_id => partie.id, :marche_id => marche.id, :annee => partie.annee_en_cours, :nom => t('default_scenario.model_parametre_marche_annee.pourcent_pub_prosp_moyen')
      effort_commercial_necessaire = liste_unique[0].valeur.to_s
      
      liste_unique = Parametre.where :script_id => partie.id, :marche_id => marche.id, :annee => partie.annee_en_cours, :nom => t('default_scenario.model_parametre_marche_annee.delai_de_paiement_moyen')
      if liste_unique[0].valeur > 1
        delai_paiement_moyen = liste_unique[0].valeur.to_s + ' ' + t('donnee_programme.trimestre_min_plu')
      else
        delai_paiement_moyen = liste_unique[0].valeur.to_s + ' ' + t('donnee_programme.trimestre_min')
      end
      
      liste_unique = Parametre.where :script_id => partie.id, :marche_id => marche.id, :annee => partie.annee_en_cours, :nom => t('default_scenario.model_parametre_marche_annee.delai_de_livraison_moyen')
      if liste_unique[0].valeur > 1
        delai_livraison_demande = liste_unique[0].valeur.to_s + ' ' + t('donnee_programme.trimestre_min_plu')
      else
        delai_livraison_demande = liste_unique[0].valeur.to_s + ' ' + t('donnee_programme.trimestre_min')
      end

      # on charge l'image actuelle de l'entreprise
      image_actuelle_de_lentreprise = partie.rend_image_actuelle_sur_marche marche.id, nom_equipe, partie.annee_en_cours, partie.trimestre_en_cours
      # on regarde ce qu'elle vaut
      if image_actuelle_de_lentreprise <= -4
        image_actuelle_de_lentreprise = t('etude_de_marche_controller.etude_de_marche_views.apercu_view.commentaire_image_moins4')
      elsif image_actuelle_de_lentreprise == -2 or image_actuelle_de_lentreprise == -3
        image_actuelle_de_lentreprise = t('etude_de_marche_controller.etude_de_marche_views.apercu_view.commentaire_image_moins2')
      elsif image_actuelle_de_lentreprise == -1
        image_actuelle_de_lentreprise = t('etude_de_marche_controller.etude_de_marche_views.apercu_view.commentaire_image_moins1')
      elsif image_actuelle_de_lentreprise == 0
        image_actuelle_de_lentreprise = t('etude_de_marche_controller.etude_de_marche_views.apercu_view.commentaire_image_neutre0')
      elsif image_actuelle_de_lentreprise == 1
        image_actuelle_de_lentreprise = t('etude_de_marche_controller.etude_de_marche_views.apercu_view.commentaire_image_plus1')
      elsif image_actuelle_de_lentreprise == 2 or image_actuelle_de_lentreprise == 3
        image_actuelle_de_lentreprise = t('etude_de_marche_controller.etude_de_marche_views.apercu_view.commentaire_image_plus2')
      else
        image_actuelle_de_lentreprise = t('etude_de_marche_controller.etude_de_marche_views.apercu_view.commentaire_image_plus4')
      end

      #code_html += '<div class="div_etude_de_marche">'
      #code_html += '<h2>' + t('etude_de_marche_controller.etude_de_marche_views.index_view.index') + '</h2>'
      if nom_equipe == t('equipe.rouge')
        css_tag = "p_rouge"
      end
      if nom_equipe == t('equipe.jaune')
        css_tag = "p_jaune"
      end
      if nom_equipe == t('equipe.bleu')
        css_tag = "p_bleu"
      end
      if nom_equipe == t('equipe.noir')
        css_tag = "p_noir"
      end
      # debut du code HTML ---------------------------------------------
      code_html = ""
      #
      code_html += '<div class="div_apercu_pdf">'
      #
      code_html += '<br />'
      #
      code_html += '<table width="600">'
      code_html += '<tr>'
      code_html += '<td>'
      code_html += '<h1>' + nom_equipe.upcase + '</h1>'
      code_html += '</td>'
      code_html += '<td>'
      code_html += '<p class="element_tout_a_droite">'
      code_html += t('donnee_programme.an') + ' ' + partie.annee_en_cours.to_s + ' - ' +
      t('donnee_programme.trimestre') + ' ' + partie.trimestre_en_cours.to_s
      code_html += "</p>"
      code_html += '</td>'
      code_html += '</tr>'
      code_html += '</table>'
      #
      code_html += '<br />'
      #
      code_html += '<h2>' + t('etude_de_marche_controller.etude_de_marche_views.apercu_view.etude_de_marche', :annee => partie.annee_en_cours.to_s) + '</h2>'
      #
      code_html += '<p class="titre"><b>' + t('donnee_programme.marche') + ' : ' +
      marche.marche_zone.capitalize + ' ' + marche.marche_clientele.capitalize + '</b></p>'
      #
      code_html += '<br />'
      code_html += '<hr />'
      code_html += '<br />'
      code_html += '<br />'
      #
      code_html += '<b>' + t('etude_de_marche_controller.etude_de_marche_views.apercu_view.quantites') + '</b>'
      code_html += '<table>'
      code_html += '<tr>'
      
      total_marche_annee_en_cours = ((total_marche_annee_en_cours / 10000.0 + 0.5).to_i * 10000)
      total_marche_sur_3_ans = ((total_marche_sur_3_ans / 10000.0 + 0.5).to_i * 10000)

      code_html += '<td>' + t('etude_de_marche_controller.etude_de_marche_views.apercu_view.marche_potentiel_une_annee', :annee => partie.annee_en_cours.to_s) +
      ' :' + '</td><td>' + helper_ajouter_guillement_millier(total_marche_annee_en_cours.to_i).to_s + '</td>'
      code_html += '</tr><tr>'
      code_html += '<td>' + t('etude_de_marche_controller.etude_de_marche_views.apercu_view.marche_potentiel_trois_an') +
      ' :' + '</td><td>' + helper_ajouter_guillement_millier(total_marche_sur_3_ans.to_i).to_s + '</td>'
      code_html += '</tr>'
      code_html += '</table>'
      #
      code_html += '<br />'
      code_html += '<br />'
      #
      code_html += '<b>' + t('etude_de_marche_controller.etude_de_marche_views.apercu_view.prix') + '</b>'
      code_html += '<table>'
      code_html += '<tr>'
  
      prix_min = (prix_min / 10.0 + 0.5).to_i * 10
      prix_max = (prix_max / 10.0 + 0.5).to_i * 10

      code_html += '<td>' + t('etude_de_marche_controller.etude_de_marche_views.apercu_view.fourchette_de_prix') + ' :' +
      '</td><td>' + t('etude_de_marche_controller.etude_de_marche_views.apercu_view.fourchette_de_prix_details', :prixmin => helper_ajouter_guillement_millier(prix_min), :prixmax => helper_ajouter_guillement_millier(prix_max)) + '</td>'
      code_html += '</tr><tr>'
      code_html += '<td>' + t('etude_de_marche_controller.etude_de_marche_views.apercu_view.prix_de_vente_moyen') + ' :' +
      '</td><td>' + prix_de_vente_moyen + '</td>'
      code_html += '</tr>'
      code_html += '</table>'
      #
      code_html += '<br />'
      code_html += '<br />'
      #
      code_html += '<b>' + t('etude_de_marche_controller.etude_de_marche_views.apercu_view.habitude_du_marche') + '</b>'
      code_html += '<br />'
      code_html += '<table>'
      code_html += '<tr>' + '<td>' + t('etude_de_marche_controller.etude_de_marche_views.apercu_view.effort_commercial_necessaire') + ' :' + '</td>'
      code_html += '<td>' + effort_commercial_necessaire + ' %' + '</td>' + '</tr>'
      code_html += '<tr>' + '<td>' + t('etude_de_marche_controller.etude_de_marche_views.apercu_view.delai_livraison_demande') + ' :' + '</td>'
      code_html += '<td>' + delai_livraison_demande + '</td>' + '</tr>'
      code_html += '<tr>' + '<td>' + t('etude_de_marche_controller.etude_de_marche_views.apercu_view.delai_paiement_moyen') + ' :' + '</td>'
      code_html += '<td>' + delai_paiement_moyen + '</td>' + '</tr>'
      code_html += '</table>'
      #
      code_html += '<br />'
      code_html += '<br />'
      #
      liste_par_trimestre_parametre_taux_de_saisonnalite = ParametreMarcheAnneeTrimestre.where :script_id => partie.id, :marche_id => marche.id, :annee => partie.annee_en_cours, :nom => t('default_scenario.model_parametre_marche_annee_trimestre.taux_de_saisonnalite')
      code_html += '<b>' + t('etude_de_marche_controller.etude_de_marche_views.apercu_view.saisonnalite') + '</b>'
      code_html += '<br />'
      code_html += t('etude_de_marche_controller.etude_de_marche_views.apercu_view.trimestre_T') + '1 : '
      code_html += ((liste_par_trimestre_parametre_taux_de_saisonnalite[0].valeur).to_i).to_s + '% / '
      code_html += t('etude_de_marche_controller.etude_de_marche_views.apercu_view.trimestre_T') + '2 : '
      code_html += ((liste_par_trimestre_parametre_taux_de_saisonnalite[1].valeur).to_i).to_s + '% / '
      code_html += t('etude_de_marche_controller.etude_de_marche_views.apercu_view.trimestre_T') + '3 : '
      code_html += ((liste_par_trimestre_parametre_taux_de_saisonnalite[2].valeur).to_i).to_s + '% / '
      code_html += t('etude_de_marche_controller.etude_de_marche_views.apercu_view.trimestre_T') + '4 : '
      code_html += ((liste_par_trimestre_parametre_taux_de_saisonnalite[3].valeur).to_i).to_s + '%'
      #
      code_html += '<br />'
      code_html += '<br />'
      code_html += '<br />'
      #
      code_html += '<b>' + t('etude_de_marche_controller.etude_de_marche_views.apercu_view.image_actuelle') + '</b>'
      code_html += '<br />'
      code_html += t('etude_de_marche_controller.etude_de_marche_views.apercu_view.image_actuelle_de_entreprise') + ' : ' +
      image_actuelle_de_lentreprise

      code_html += '</div>'
      code_html += '<div class="pagebreak"></div>'
    #
    #code_html += '</div>'
    else
      code_html = t('etude_de_marche_controller.etude_de_marche_views.apercu_view.erreur_nombre_annee')
    end
    #
    return code_html
  end
  
end # fin de l'Helper
