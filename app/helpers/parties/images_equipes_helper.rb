module Parties::ImagesEquipesHelper
  
  # Fonction; renvoie le code HTML permettant d'afficher le tableau d'images des equipes
  def helper_afficher_tableau_images_equipes partie, nom_equipe
    # chargement de la liste des marches
    liste_marche = partie.marches
    # ---------------------------------------------
    code_html = ''
    #
    code_html += '<table>'
    # __________ debut de ligne de tableau
    code_html += '<tr>'
    #
    code_html += '<td>' + '</td>'
    # on rajoute une colonne par marche
    for marche in liste_marche
      code_html += '<td><b>' + helper_rend_acronyme_marche(marche) + '</b></td>'
      code_html += '<td></td>'
      # on rajoute un espace blanc a la fin sauf pour le dernier marche
      if liste_marche.last != marche
        code_html += '<td class="td_espace"></td>'
      end
    end
    #
    code_html += '</tr>'
    # __________fin de ligne de tableau
    # on parcourt chaque annee
    annee = 1
    while annee <= partie.nombre_annee
      # on parcourt les 4 trimestres
      trimestre = 1
      while trimestre <= 4
        # __________ debut de ligne de tableau
        code_html += '<tr>'
        #
        code_html += '<td class="td_annee_trimestre">'
        code_html += t('donnee_programme.an') + '. ' + annee.to_s + ' ' +
        t('donnee_programme.trimestre_T') + '. ' + trimestre.to_s
        code_html += '</td>'
        # pour chaque marche...
        for marche in liste_marche
          image_equipe = partie.rend_image_actuelle_sur_marche marche.id, nom_equipe, annee, trimestre
          valeur = ImpactAnimateur.where :equipe => nom_equipe, :annee => annee, :trimestre => trimestre, :marche_id => marche.id, :partie_id => partie.id
          valeur = valeur[0].valeur.to_s
          # ----------------------
          code_html += '<td>'
          # on ajoute le total image de l'equipe
          code_html += image_equipe.to_s + ' '
          code_html += '</td>'
          # on rajoute le champ permettant d'editer l'image animateur
          code_html += '<td>'
          code_html += text_field_tag("a_" + annee.to_s + "t_" + trimestre.to_s + "m_id_" + marche.id.to_s + "e_" + nom_equipe, valeur, :class => 'textfield_images_equipes')
          #
          code_html += '</td>'
          # on rajoute un td_espace, sauf pour le dernier marche
          if liste_marche.last != marche
            code_html += '<td class="td_espace"></td>'
          end
        end
        #
        code_html += '</tr>'
        # __________fin de ligne de tableau
        #
        trimestre += 1
      end
      # si on est au trimestre 5, alors on rajoute un espace
      code_html += '<tr class="tr_espace"></tr>'
      #
      annee += 1
    end
    # on rajoute les liens permettant d'upper une colonne entiere
    # __________ debut de ligne de tableau
    code_html += '<tr>'
    #
    code_html += '<td>' + '</td>'
    # on rajoute une colonne par marche
    for marche in liste_marche
      code_html += '<td></td>'
      code_html += '<td>' + link_to(t('commun.plus'), augmenter_marche_partie_images_equipes_path(:partie_id => partie.id, :id_marche => marche.id, :equipe => nom_equipe), :remote => true) +
      ' ' + link_to(t('commun.moins'), diminuer_marche_partie_images_equipes_path(:partie_id => partie.id, :id_marche => marche.id, :equipe => nom_equipe), :remote => true) + '</td>'
      # on rajoute un espace a la fin de chaque marche sauf pour le dernier
      if liste_marche.last != marche
        code_html += '<td class="td_espace"></td>'
      end
    end
    #
    code_html += '</tr>'
    # __________fin de ligne de tableau
    #
    code_html += '</table>'
    # fin de la fonction, on renvoit le resultat
    return code_html
  end
  
end # fin de l'Helper
