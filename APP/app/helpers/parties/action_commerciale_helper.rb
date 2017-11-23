module Parties::ActionCommercialeHelper
  
  # Fonction; permet d'afficher "An1 - T1"
  def helper_afficher_an_trimestre_ac partie, trimestre_supplementaire
    # si l'addition des trimestres sup et de ceux de la partie font plus que 4, alors on augmente d'un an
    annee_final = partie.annee_en_cours
    trimestre_final = partie.trimestre_en_cours + trimestre_supplementaire
    while trimestre_final > 4
      trimestre_final -= 4
      annee_final += 1
    end
    #
    semaine = (trimestre_final - 1)*12
    #code_html = t('donnee_programme.an') + '' + annee_final.to_s + ' - ' + t('donnee_programme.trimestre_T') + '' + trimestre_final.to_s
    code_html = t('donnee_programme.an') + '' + annee_final.to_s + ' - ' + t('donnee_programme.semaine_S') + '' + semaine.to_s
    #
    return code_html
  end
  
  # Fonction; renvoie le nombre, avec les milliers separes par des guillemets
  def helper_ajouter_guillement_millier nombre
    nombre = nombre.to_i.to_s
    if nombre.size > 6
      #millions
      nombre = nombre[0, nombre.size - 3] + "'" + nombre[nombre.size - 3, nombre.size - 1] + "'" + nombre[nombre.size - 3, nombre.size - 1]
    else
      if nombre.size > 3
        # milliers
        nombre = nombre[0, nombre.size - 3] + "'" + nombre[nombre.size - 3, nombre.size - 1]
      end
    end
    #
    return nombre
  end
  
  # Fonction; si une equipe existe, affiche son nom
  def helper_afficher_eventuel_equipe_ac equipe
    code_html = ""
    #
    if equipe
      code_html += t('equipe.equipe') + ' ' + equipe
      # on rajoute un div de la couleur de l'equipe
      if equipe == t('equipe.rouge')
        code_html += '<div class="div_eventuel_equipe_rouge"></div>'
      elsif equipe == t('equipe.jaune')
        code_html += '<div class="div_eventuel_equipe_jaune"></div>'
      elsif equipe == t('equipe.bleu')
        code_html += '<div class="div_eventuel_equipe_bleu"></div>'
      elsif equipe == t('equipe.noir')
        code_html += '<div class="div_eventuel_equipe_noir"></div>'
      end
    end
    #
    return code_html
  end
  
  # Fonction; affiche une liste de checkbox permettant de selectionner le marche voulu
  def helper_afficher_lien_marche_ac partie, equipe
    code_html = ""
    #
    code_html += '<table>'
    liste_marche = Marche.where :script_id => partie.id
    for marche in liste_marche
      code_html += '<tr>'
      code_html += '<td>'
      code_html += marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize
      code_html += '</td>'
      code_html += '<td>'
      # on selectionne le premier marche par defaut
      if liste_marche[0] == marche
        code_html += '<input id="marche" name="marche" type="radio" value="' + marche.id.to_s + '" checked="true" />'
        #code_html += radio_button_tag("marche", "marche_" + marche.marche_zone[0, 1] + "_" + marche.marche_clientele[0, 1], :checked => true)
      else
        code_html += '<input id="marche" name="marche" type="radio" value="' + marche.id.to_s + '" />'
        #code_html += radio_button_tag("marche", "marche_" + marche.marche_zone[0, 1] + "_" + marche.marche_clientele[0, 1])
      end
      code_html += '</td>'
      code_html += '</tr>'
    end
    code_html += '</table>'
    #
    return code_html
  end
  
  # Fonction; affiche deux input area permettant de choisir son budget pub/prosp
  def helper_afficher_choix_pubprosp_ac partie, equipe
    code_html = ""
    #
    code_html += '<table>'
    code_html += '<tr>'
    code_html += '<td class="td_ac_pub_prosp">'
    code_html += t('action_commerciale_controller.action_commerciale_views.proposition_1_ac.publicite') + ' :'
    code_html += '</td>'
    code_html += '<td>'
    code_html += text_field_tag("pub", "0", :class => 'input_parametre')
    code_html += '</td>'
    code_html += '</tr>'
    code_html += '<tr>'
    code_html += '<td>'
    code_html += t('action_commerciale_controller.action_commerciale_views.proposition_1_ac.prospection') + ' :'
    code_html += '</td>'
    code_html += '<td>'
    code_html += text_field_tag("prosp", "0", :class => 'input_parametre')
    code_html += '</td>'
    code_html += '</tr>'
    code_html += '</table>'
    #
    return code_html
  end
  
  # Fonction; affiche deux input area permettant de choisir le prix 1'000 et le delai de paiement
  def helper_afficher_choix_prix_ac partie, equipe, prix, delai
    code_html = ""
    #
    code_html += '<table>'
    code_html += '<tr>'
    code_html += '<td>'
    code_html += t('action_commerciale_controller.action_commerciale_views.proposition_1_ac.prix_au_1000') + ' :'
    code_html += '</td>'
    code_html += '<td>'
    code_html += text_field_tag("prix", prix, :class => 'input_parametre')
    code_html += '</td>'
    code_html += '</tr>'
    code_html += '<tr>'
    code_html += '<td>'
    code_html += t('action_commerciale_controller.action_commerciale_views.proposition_1_ac.delai_paiement') + ' :'
    code_html += '</td>'
    code_html += '<td>'
    code_html += text_field_tag("delai", delai, :class => 'input_parametre')
    code_html += '</td>'
    code_html += '</tr>'
    code_html += '</table>'
    #
    return code_html
  end

end # fin de l'Helper
