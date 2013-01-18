module RenouvellementDeCommandeHelper
  
  # Fonction; rend le code HTML permettant d'afficher tous les renouvellements de commande
  def helper_afficher_renouvellement_de_cmd partie
    code_html = ''
    # on boucle sur chaque equipe
    for nom_equipe in [t('equipe.rouge'), t('equipe.jaune'), t('equipe.bleu'), t('equipe.noir')]
      # on s'occupe de l'affichage des equipes
      code_html += '<div class="div_equipe_rcmd">'
      code_html += '<h3>' + nom_equipe + '</h3>'
      # on boucle sur le nombre d'annee
      annee = 1
      while annee <= partie.annee_en_cours
        #
        code_html += '<div class="div_equipe_rcmd_liens">'
        # on verifie s'il y a des renouvellements de commande
        liste_renouvellement = HistoriqueRenouvellement.rendre_renouvellement_cmd_annee_en_cours partie, annee, nom_equipe
        # pour chaque renouvellement...
        for h_renouvellement in liste_renouvellement
          # on verifie si il est de l'annee en cours
          if h_renouvellement.annee == partie.annee_en_cours
            # si oui on le met en gras
            code_html += '<b>' + link_to(t('renouvellement_de_commande_controller.renouvellement_de_commande_views.index_view.renouvellement_cmd', :annee => h_renouvellement.annee.to_s, :unites => h_renouvellement.quantite.to_s), {:controller => "renouvellement_de_commande", :action => "show", :id => partie.id, :id_r => h_renouvellement.id}, :id => "ouvre_autre_page", :target => "_blank") + '</b>'
            # on ajoute un bouton accepter, qui permet d'enregistrer le r. de c. comme action commerciale
            # ou pas => en ne gerant pas ca, on rajoute des quantites supplementaires hors-marche, mais on gagne en simplicite au niveau du programme
          else
            # sinon on l'affiche normalement
            code_html += link_to t('renouvellement_de_commande_controller.renouvellement_de_commande_views.index_view.renouvellement_cmd', :annee => h_renouvellement.annee.to_s, :unites => h_renouvellement.quantite.to_s), {:controller => "renouvellement_de_commande", :action => "show", :id => partie.id, :id_r => h_renouvellement.id}, :id => "ouvre_autre_page", :target => "_blank"
          end
          # si on n'est pas au dernier r. de c., alors on rajoute un espace
          if liste_renouvellement.last != h_renouvellement
            code_html += '<br />'
          end
        end
        # on ferme la div div_equipe_rcmd_liens
        code_html += '</div>'
        #
        annee += 1
      end
      code_html += '<br />' # on rajoute un espace a la fin du div
      code_html += '</div>' # on ferme la div div_equipe_rcmd
      code_html += '<div class="pagebreak"></div>'
    end
    #
    return code_html
  end
  
  # Fonction; rend le code permettant d'afficher un renouvellement de commande
  def helper_afficher_print_renouvellement_de_cmd h_r_d_cmd
    code_html = ''
    # <%= t('renouvellement_de_commande_controller.renouvellement_de_commande_views.index_view.renouvellement_cmd', :annee => h_renouvellement.annee.to_s, :unites => h_renouvellement.quantite.to_s) %>
    #
    marche = Marche.find h_r_d_cmd.marche_id
    #
    code_html += '<table width="600">'
    code_html += '<tr>'
    code_html += '<td>'
    code_html += '<p><h2>' + h_r_d_cmd.nom_equipe.upcase + '</h2></p>'
    code_html += '</td>'
    code_html += '<td>'
    code_html += '<p class="element_tout_a_droite">'
    code_html += t('donnee_programme.an') + ' ' + h_r_d_cmd.annee.to_s
    code_html += "</p>"
    code_html += '</td>'
    code_html += '</tr>'
    code_html += '</table>'
    #
    code_html += '<br />'
    #
    code_html += t('renouvellement_de_commande_controller.renouvellement_de_commande_views.impression.renouvellement_cmd')
    #
    code_html += '<br />'
    code_html += '<br />'
    #
    code_html += '<p class="titre"><b>' + t('donnee_programme.marche') + ' : ' + 
    marche.marche_zone.capitalize + ' ' + marche.marche_clientele.capitalize + '</b></p>'
    #
    code_html += '<br />'
    code_html += '<hr />'
    code_html += '<br />'
    code_html += '<br />'
    #
    code_html += '<table width="400">'
    code_html += '<tr>'
    code_html += '<td>'
    code_html += t('renouvellement_de_commande_controller.renouvellement_de_commande_views.impression.quantite') + ' :'
    code_html += '</td>'
    code_html += '<td>'
    code_html += helper_ajouter_guillement_millier(h_r_d_cmd.quantite).to_s
    code_html += '</td>'
    code_html += '</tr>'
    code_html += '<tr>'
    code_html += '<td>'
    code_html += t('renouvellement_de_commande_controller.renouvellement_de_commande_views.impression.prix_au_mille') + ' :'
    code_html += '</td>'
    code_html += '<td>'
    prix_1000 = ((h_r_d_cmd.prix_unitaire * 100 + 0.5).to_i * 10).to_i
    code_html += helper_ajouter_guillement_millier(prix_1000).to_s
    code_html += '</td>'
    code_html += '</tr>'
    code_html += '<tr>'
    code_html += '<td>'
    code_html += t('renouvellement_de_commande_controller.renouvellement_de_commande_views.impression.prix_total') + ' :'
    code_html += '</td>'
    code_html += '<td>'
    prix_total = (prix_1000 * h_r_d_cmd.quantite).to_i / 1000
    code_html += helper_ajouter_guillement_millier(prix_total).to_s
    code_html += '</td>'
    code_html += '</tr>'

    code_html += '<tr class="vspace">'
    code_html += '<td colspan="2"><hr /></td>'
    code_html += '</tr>'

    code_html += '<tr>'
    code_html += '<td>'
    code_html += I18n.t('action_commerciale_controller.action_commerciale_views.proposition_2_ac.date_livraison') + ' :'
    code_html += '</td>'
    code_html += '<td>'
    code_html += raw helper_afficher_an_trimestre_ac h_r_d_cmd.partie, h_r_d_cmd.delai_de_livraison
    code_html += '&nbsp; &nbsp;('
    code_html += h_r_d_cmd.quantite.to_s
    code_html += ')</td>'
    code_html += '</tr>'

    code_html += '<tr class="vspace" />'
    code_html += '<tr class="vspace" />'
    code_html += '<tr>'
    code_html += '<td>'
    code_html += I18n.t('action_commerciale_controller.action_commerciale_views.proposition_2_ac.date_paiement')
    code_html += ' :</td>'
    code_html += '<td>'
    code_html += raw helper_afficher_an_trimestre_ac h_r_d_cmd.partie, (h_r_d_cmd.delai_de_paiement + h_r_d_cmd.delai_de_livraison)
    code_html += '&nbsp; &nbsp;('
    code_html += prix_total.to_s
    code_html += ')</td>'
    code_html += '</tr>'

 
    code_html += '</table>'
    return code_html
  end
  
end # fin de l'Helper
