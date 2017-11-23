module AccueilHelper
  
  # Fonction; coupe un titre et rajoute "..." s'il depasse x + 1 caracteres
  def helper_limiter_longueur titre, valeur
    if titre.length > valeur + 1
      titre = titre[0, valeur] + "..."
    end
    return titre
  end
  
  # Fonction; coupe un titre et rajoute "..." s'il depasse x caracteres
  def helper_limiter_longueur_titre_menu titre
    max_length_string = 40
    if titre.length > max_length_string + 1
      titre = titre[0, max_length_string] + "..."
    end
    return titre
  end
  
  # Fonction; coupe un titre et rajoute "..." s'il depasse x caracteres
  def helper_limiter_longueur_titre titre
    max_length_string = 26
    if titre.length > max_length_string + 1
      titre = titre[0, max_length_string] + "..."
    end
    return titre
  end
  
  # Fonction; coupe un lien et rajoute "..." s'il depasse x caracteres
  def helper_limiter_longueur_lien titre
    max_length_string = 20
    if titre.length > max_length_string + 1
      titre = titre[0, max_length_string] + "..."
    end
    return titre
  end
  
  # Fonction; rend une liste de String contenant les 4 domaines du programme
  def helper_rendre_liste_domaine
    liste_domaine = Array.new
    liste_domaine[0] = t('donnees_partie.degre_d_innovation')
    liste_domaine[1] = t('donnees_partie.image_logicielle')
    liste_domaine[2] = t('donnees_partie.qualite_produit')
    #liste_domaine[3] = t('donnees_partie.image_animateur')
    return liste_domaine
  end
  
  # Fonction; recoit un objet marche et renvoit "NP"
  def helper_rend_acronyme_marche marche
    return marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize
  end
end # fin de l'Helper
