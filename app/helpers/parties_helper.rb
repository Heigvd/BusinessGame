module PartiesHelper
  
  # Fonction; rend un objet Select contenant les noms des scenarios et leur id
  def helper_rend_select_scenario liste_scenario
    retour = Array.new
    #
    boucle = 0
    for scenario in liste_scenario
      retour[boucle] = Array.new
      retour[boucle][0] = helper_limiter_longueur_lien(scenario.nom)
      retour[boucle][1] = scenario.id
      #
      boucle += 1
    end
    #
    code_html = select_tag(:scenario, options_for_select(retour))
    return code_html
  end

  # Fonction; permet d'afficher "Annee : 1 Trimestre : 1" avec des liens pour avancer-reculer
  def helper_afficher_an_trimestre partie
    code_html = link_to(image_tag("icone/previous.gif", :border => 0), reculer_trimestre_partie_path(@partie.id)) + ' ' +
    t('parties_controller.menu.annee') + ' ' + partie.annee_en_cours.to_s +
    ' - ' + t('parties_controller.menu.trimestre') + '' +
    partie.trimestre_en_cours.to_s + ' ' + link_to(image_tag("icone/next.gif", :border => 0), avancer_trimestre_partie_path(@partie.id))
    #
    return code_html
  end

  # Fonction; permet d'afficher "Annee : 1 Trimestre : 1" sans liens
  def helper_afficher_an_trimestre_sans_liens partie
    code_html = t('parties_controller.menu.annee') + ' ' + partie.annee_en_cours.to_s +
    ' - ' + t('parties_controller.menu.trimestre') + '' + partie.trimestre_en_cours.to_s
    #
    return code_html
  end

end # fin de l'Helper
