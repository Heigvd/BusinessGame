module Parties::RecapitulatifActionCommercialeHelper
  
  # Fonction; renvoie le code HTML permettant d'afficher toutes les actions commerciales, et de les supprimer
  def helper_afficher_recapitulatif_action_commerciale partie
    code_html = ''
    #
    for nom_equipe in [t('equipe.rouge'), t('equipe.jaune'), t('equipe.bleu'), t('equipe.noir')]
      # on s'occupe de l'affichage des equipes
      code_html += '<div class="div_equipe_r_ac">'
      code_html += '<h3>' + nom_equipe + '</h3>'
      # on boucle sur le nombre d'annee
      annee = 1
      while annee <= partie.annee_en_cours
        #
        code_html += '<div class="div_equipe_r_ac_liens">'
        code_html += '<table>'
        # on verifie s'il y a des actions commerciales
        liste_ac = HistoriqueActionCommerciale.rendre_action_commerciale_annee_en_cours partie, annee, nom_equipe
        # pour chaque renouvellement...
        for ac in liste_ac
          code_html += '<tr>'
          # on charge le marche
          marche = Marche.find ac.marche_id
          nom_marche = helper_rend_acronyme_marche marche
          # on verifie si il est de l'annee en cours
          code_html += '<td>'
          if ac.annee == partie.annee_en_cours and ac.trimestre == partie.trimestre_en_cours
            # si oui on le met en gras
            code_html += '<b>' + t('recapitulatif_action_commerciale_controller.recapitulatif_action_commerciale_views.index_view.ac', :annee => ac.annee.to_s, :trimestre => ac.trimestre.to_s, :delai_trimestre => ac.delai_de_paiement, :marche => nom_marche, :unites => helper_ajouter_guillement_millier(ac.quantite).to_s, :prix_au_mille => (ac.prix_unitaire * 1000).to_i.to_s, :prix_total => helper_ajouter_guillement_millier((ac.quantite * ac.prix_unitaire).to_i).to_s, :pub => ac.publicite.to_s, :prosp => ac.prospection.to_s) + '</b>'
            # on ajoute un bouton accepter, qui permet d'enregistrer le r. de c. comme action commerciale
            # ou pas => en ne gerant pas ca, on rajoute des quantites supplementaires hors-marche, mais on gagne en simplicite au niveau du programme
          else
            # sinon on l'affiche normalement
            code_html += t('recapitulatif_action_commerciale_controller.recapitulatif_action_commerciale_views.index_view.ac', :annee => ac.annee.to_s, :trimestre => ac.trimestre.to_s, :delai_trimestre => ac.delai_de_paiement, :marche => nom_marche, :unites => helper_ajouter_guillement_millier(ac.quantite).to_s, :prix_au_mille => (ac.prix_unitaire * 1000).to_i.to_s, :prix_total => helper_ajouter_guillement_millier((ac.quantite * ac.prix_unitaire).to_i).to_s, :pub => ac.publicite.to_s, :prosp => ac.prospection.to_s)
          end
          code_html += '</td>'
          code_html += '<td>'
          # on ajoute un bouton pour supprimer l'action commerciale
          code_html += form_tag({:controller => "recapitulatif_action_commerciale", :action => "destroy", :id => partie.id}, :method => "delete")
          code_html += hidden_field_tag :ac_id, ac.id
          code_html += image_submit_tag("icone/delete.gif", :border => 0)
          code_html += "</form>"
          code_html += '</td>'
          code_html += '</tr>'
        end
        code_html += '</table>'
        # on ferme la div div_equipe_r_ac_liens
        code_html += '</div>'
        #
        annee += 1
      end
      code_html += '<br />' # on rajoute un espace a la fin du div
      code_html += '</div>' # on ferme la div div_equipe_rcmd
    end
    #
    return code_html
  end
  
end # fin de l'Helper
