module Scenarios::EditionActionEvenementHelper
  
  # Fonction; rend le code HTML pour afficher un objet select d'un formulaire contenant la liste des categories donnees et la categories selectionne
  def helper_afficher_choix_categorie script_id, categorie_selectionne
    liste_valeur = Array.new
    liste_valeur = CategorieActionEvenement.where :script_id => script_id, :est_une_action => categorie_selectionne.est_une_action
    liste_valeur_nom = Array.new
    boucle = 0
    for valeur in liste_valeur
      liste_valeur_nom[boucle] = Array.new
      liste_valeur_nom[boucle][0] = helper_limiter_longueur_titre(valeur.nom)
      liste_valeur_nom[boucle][1] = valeur.nom
      boucle += 1
    end
    return select_tag(:categorie, options_for_select(liste_valeur_nom, categorie_selectionne.nom))
  end
  
  # Fonction; rend le code HTML pour un objet textarea
  def helper_text_area nom, contenu, cols, rows
    return '<textarea cols="' + cols.to_s + 
    '" rows="' + rows.to_s + 
    '" id="' + nom + 
    '" name="' + nom + 
    '">' + contenu + '</textarea>'
  end
end
