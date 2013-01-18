module Parties::EvenementHelper
  
  # Fonction; Affiche un tableau contenant en en-tete les 4 equipes, ainsi que tous les categories d'evenements possibles
  def helper_creer_tableau_evenement partie_id
    code_html = "<TABLE>"
    code_html += '<TR><TH></TH><TH><span>' + t('equipe.rouge') + 
    '</span></TH><TH><span>' + t('equipe.jaune') + 
    '</span></TH><TH><span>' + t('equipe.bleu') + 
    '</span></TH><TH><span>' + t('equipe.noir') + "</span></TH></TR>"
    liste_categorie = CategorieActionEvenement.where :script_id => partie_id, :est_une_action => false
    for categorie in liste_categorie
      code_html += '<TR>'
      code_html += '<TH class="th_categorie_nom">' + categorie.nom + "</TH>"

      for color in ['rouge', 'jaune', 'bleu', 'noir'] do
        code_html += "<TD>"
        code_html += link_to t('evenement_controller.evenement_views.index_view.tirer'), partie_evenement_tirer_path(:partie_id => partie_id, :evenement_id => categorie.id, :equipe => t("equipe.#{color}")), :remote => true
        code_html += "</TD>"
      end
    end
    #
    code_html += "</TABLE>"
    #
    return code_html
  end
  
end
