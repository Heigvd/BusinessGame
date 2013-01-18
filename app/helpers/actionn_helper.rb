module ActionnHelper
  
  # Fonction; rend le nom de l'equipe en majuscule avec un fond de la couleur de l'equipe
  def helper_rendre_nom_equipe_avec_css nom_equipe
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
    return '<p class="' + css_tag + '">' + nom_equipe.upcase + '</p>'
  end
  
  # Fonction; pareil que helper_liens_equipe, mais renvoie un tableau vertical
  def helper_liens_equipe_vertical nom_controller, nom_action, partie_id, equipe_en_cours
    code_html = '<table class="tableau_equipe">'

    for color in ['rouge', 'jaune', 'bleu', 'noir'] do
      code_html += '<tr><td>' #'<td class="span_rouge">'

      if equipe_en_cours == t("equipe.#{color}")
        code_html += '<b>' + t("equipe.#{color}") + '</b>'
      else
        code_html += '<a data-remote="true" href="' + root_url + 'parties/' + partie_id.to_s + '/' + nom_controller + '/' + nom_action +
        '?equipe=' + t("equipe.#{color}") +
        '">' + t("equipe.#{color}") + '</a>'
      end

      code_html += '</td></tr>'

    end

    code_html += '</table>'
    
    return code_html
  end

  # Fonction; Renvoie un petit tableau avec les noms des 4 equipes et un lien vers le controller et l'action note, sous la forme :
  # controller/action/:id/:equipe
  def helper_liens_equipe nom_controller, nom_action, partie_id, equipe_en_cours
    code_html = '<table class="tableau_equipe"><tr>'

    for color in ['rouge', 'jaune', 'bleu', 'noir'] do
      code_html += '<td>' #'<td class="span_rouge">'

      if equipe_en_cours == t("equipe.#{color}")
        code_html += '<b>' + t("equipe.#{color}") + '</b>'
      else
        code_html += '<a data-remote="true" href="' + root_url + 'parties/' + partie_id.to_s + '/' + nom_controller + '/' + nom_action +
        '?equipe=' + t("equipe.#{color}") +
        '">' + t("equipe.#{color}") + '</a>'
      end

      code_html += '</td>'

    end

    code_html += '</tr></table>'
    
    return code_html
  end
  
  # Fonction; Cree des liens pour chaque categorie d'action, sauf pour la categorie en cours, qui sera en gras
  def helper_liens_categorie_action nom_controller, nom_action, partie_id, equipe, liste_categorie_action, nom_categorie
    code_html = ""
    for categorie in liste_categorie_action
      if categorie.nom != nom_categorie

        code_html += link_to categorie.nom, partie_c_action_actionn_index_path(:partie_id => partie_id, :c_action_id => categorie.id, :equipe => equipe), :remote => true
	code_html += '<br />'

      else
        code_html += '<b>' + helper_limiter_longueur_titre(categorie.nom) + '</b><br />'
      end
    end
    #
    return code_html
  end
  
  # Fonction; Cree des liens pour chaque action
  def helper_rendre_liste_action nom_controller, nom_action, partie_id, equipe, liste_action
    code_html = ""
    for action in liste_action
      if action.nom != nom_action
        code_html += link_to helper_limiter_longueur_titre(action.nom), partie_c_action_actionn_path(:partie_id => partie_id, :c_action_id => action.categorie_action_evenement_id.to_s, :id => action.id, :equipe => equipe), :remote => true

        #code_html += '<a href="' + root_url + 'accueil/parties/' + nom_controller + '/' + #nom_action +
        #'?equipe=' + equipe + '&id=' + partie_id.to_s + '&categorie=' + action.categorie_action_evenement_id.to_s + '&actionn=' + action.id.to_s + '">' +
        #helper_limiter_longueur_titre(action.nom) + '</a>
	code_html += '<br />'
      else
        code_html += '<b>' + helper_limiter_longueur_titre(action.nom) + '</b><br />'
      end
    end
    #
    return code_html
  end

  # Fonction; rend un Array contenant des Array, sert a options_for_select
  # <%= options_for_select([['Lisbon', 1], ['Madrid', 2], ...]) %>
  def helper_rend_liste_categorie liste_categorie_action
    retour = Array.new
    boucle = 0
    for categorie in liste_categorie_action
      retour[boucle] = Array.new
      retour[boucle][0] = categorie.nom
      retour[boucle][1] = boucle + 1
      boucle += 1
    end
    #
    return retour
  end

  # Fonction; rend le code html pour la balise formulaire
  def helper_balise_formulaire nom_controller, nom_action, partie_id, equipe
    code_html = ""
    code_html += '<form action="' + root_url + 'accueil/parties/' + nom_controller + '/' + nom_action +
    '?equipe=' + equipe + '&id=' + partie_id.to_s + '" method="post" name="formulaire_actionn">'
    #
    return code_html
  end

end # fin de l'Helper
