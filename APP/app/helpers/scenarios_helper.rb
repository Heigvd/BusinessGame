module ScenariosHelper
  
  # Fonction; Renvoie un tableau de parametres par annee
  def helper_liste_parametre_annee script_id
    # on cherche tous les differents parametres existant pour les parametres par annee
    tableau = helper_liste_parametre ParametreAnnee.where :script_id => script_id
    return tableau #retour
  end

  # Fonction; Renvoie un tableau de parametres par marche et annee
  def helper_liste_parametre_marche_annee script_id
    # on cherche tous les differents parametres existant pour les parametres par annee
    tableau = helper_liste_parametre ParametreMarcheAnnee.where :script_id => script_id
    return tableau #retour
  end

  # Fonction; Renvoie un tableau de parametres par marche, annee et trimestre
  def helper_liste_parametre_marche_annee_trimestre script_id
    # on cherche tous les differents parametres existant pour les parametres par marche, annee et trimestre
    tableau = helper_liste_parametre ParametreMarcheAnneeTrimestre.where :script_id => script_id
    return tableau #retour
  end

  # Fonction; Trie un tableau de donnees brut pour en extraire un de chaque nom
  # recoit un tableau de donnees brut de type Parametre (ParametreAnne, ParametreMarcheAnnee, ParametreMarcheAnneeTrimestre)
  # renvoit un tableau contenant un parametre pour chaque nom
  def helper_liste_parametre tableau_donnees
    retour = Array.new
    #
    i = 0
    for donnees in tableau_donnees
      est_dans_retour = false
      for donnees_retour in retour
        if donnees.nom.eql? donnees_retour.nom
        est_dans_retour = true
        end
      end
      if est_dans_retour == false
      retour[i] = donnees
      i += 1
      end
    end
    #
    return retour
  end

  # Fonction; rend le code html necessaire pour afficher le nom d'un parametre et un lien editer, le tout dans des balises DIV
  def helper_afficher_lien_parametre parametre
    if parametre.nom == "taux de renouvellement de commandes"
      link_name = "taux renouvellement commandes"
    else
      link_name = parametre.nom
    end

    return "<span class=\"span_element_liste\">#{link_to link_name, edit_scenario_parametre_path(parametre.script_id, parametre.id), :remote => true}</span>"
  end

  # Fonction; cherche le parametre du meme nom appartenant au script et l'utilise pour la fonction permettant de creer un lien
  def helper_rendre_parametre nom_parametre, script_id
    parametre = Parametre.where :nom => nom_parametre, :script_id => script_id
    return helper_afficher_lien_parametre parametre[0]
  end
 
end
