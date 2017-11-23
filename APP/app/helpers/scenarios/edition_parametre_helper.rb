module Scenarios::EditionParametreHelper
  
  # Fonction; Recoit un tableau d'objet Parametre, rend le code HTML d'un formulaire contenant un tableau de :
  # soit ParametreAnnee, soit ParametreMarcheAnnee, soit ParametreMarcheAnneeTrimestre
  def helper_afficher_tableau_parametre liste_parametre, script
    retour = '<TABLE class="table_edition_parametre">'
    # si on n'est pas en ParametreAnnee, on charge les marches, ce qui permet d'ordrer les donnees
    liste_ordre_marche = Array.new
    # on va chercher la liste des marches, si on est PAS en ParametreAnnee
    if liste_parametre[0].class.name != "ParametreAnnee"
      liste_ordre_marche = Marche.where :script_id => script.id
      # s'il y a des marches, on les placent dans des TH, Table Header
      retour += "<TR>"
      retour += "<TH></TH>"
      for marche in liste_ordre_marche
        retour += "<TH>" + marche.marche_zone[0, 1].capitalize + "" + marche.marche_clientele[0, 1].capitalize + "</TH>"
      end
      retour += "</TR>"
    end
    # on cherche d'abord le nombre d'annee, depend du script
    # on verifie le type du parametre
    # on boucle sur les annees
    annee = 1
    while annee <= script.nombre_annee do
      # on ajoute l'annee en cours
      retour += "<TR>"
      # si c'est ParametreAnnee, alors...
      if liste_parametre[0].class.name.eql? "ParametreAnnee"
        retour += "<TD>" + t('edition_parametre_controller.edition_parametre_views.show_view.annee') + " " + annee.to_s + "</TD>"
        retour += "<TD>" + text_field_tag("annee_" + annee.to_s, helper_parametre_annee_en_cours(annee, liste_parametre, liste_ordre_marche, 0)[0].to_s, :class => 'input_parametre') + "</TD>"
      end
      # si c'est ParametreMarcheAnnee, alors...
      if liste_parametre[0].class.name.eql? "ParametreMarcheAnnee"
        retour += "<TD>" + t('edition_parametre_controller.edition_parametre_views.show_view.annee') + " " + annee.to_s + "</TD>"
        boucle = 0
        for marche in liste_ordre_marche
          retour += "<TD>" + text_field_tag("annee_" + annee.to_s + "marche_" + marche.marche_zone + "_" + 
          marche.marche_clientele, helper_parametre_annee_en_cours(annee, liste_parametre, liste_ordre_marche, 0)[boucle].to_s, :class => 'input_parametre') + "</TD>"
          boucle += 1
        end
      end
      # si c'est ParametreMarcheAnneeTrimestre, alors...
      if liste_parametre[0].class.name.eql? "ParametreMarcheAnneeTrimestre"
        # on boucle sur les trimestres
        for trimestre in [0, 1, 2, 3]
          retour += "<TR>"
          retour += "<TD>" + t('edition_parametre_controller.edition_parametre_views.show_view.annee') + " " + annee.to_s + " " +
          t('edition_parametre_controller.edition_parametre_views.show_view.trimestre') + " " + (trimestre + 1).to_s + "</TD>"
          boucle = 0
          for marche in liste_ordre_marche
            retour += "<TD>" + text_field_tag("annee_" + annee.to_s + "marche_" + marche.marche_zone + "_" + 
            marche.marche_clientele + "trimestre_" + 
            (trimestre + 1).to_s, helper_parametre_annee_en_cours(annee, liste_parametre, liste_ordre_marche, trimestre)[boucle].to_s, :class => 'input_parametre') + "</TD>"
            boucle += 1
          end
          retour += "</TR>"
        end
      end

      # fermeture de l'annee en cours
      retour += "</TR>"

      annee += 1

      if liste_parametre[0].class.name.eql? "ParametreMarcheAnneeTrimestre" then
        retour += "<tr><td />&nbsp;</tr>"
      end
    end

    # fermeture du tableau
    retour += "</TABLE>"

    return retour
  end

  # Fonction; rend un tableau contenant les valeurs pour l'annee en cours (voir trimestre en cours), trie par marche si marche
  def helper_parametre_annee_en_cours annee, liste_parametre, liste_ordre_marche, eventuel_trimestre
    retour = Array.new
    boucle_tableau = 0
    # on boucle sur liste_parametre
    for parametre in liste_parametre
    # on verifie que l'annee soit la bonne
      if parametre.annee == annee
        # on verifie si on est en ParametreAnnee
        if liste_parametre[0].type.eql? "ParametreAnnee"
        retour[boucle_tableau] = parametre.valeur
        boucle_tableau += 1
        elsif liste_parametre[0].type.eql? "ParametreMarcheAnnee"
          # pour chacun des marches, on place le parametre dans l'ordre
          boucle_marche = 0
          for marche in liste_ordre_marche
          # si l'id du marche provenant de la liste de tous les marches est semblable a marche_id du parametre en cours,
          # alors on place le parametre dans la liste selon le numero de la place du marche
            if marche.id.eql? parametre.marche_id
            retour[boucle_marche] = parametre.valeur
            end
            boucle_marche += 1
          end
        elsif liste_parametre[0].type.eql? "ParametreMarcheAnneeTrimestre"
          # ParametreMarcheAnneeTrimestre
          # on verifie que le trimestre soit le bon
          if parametre.trimestre == eventuel_trimestre
            # pour chacun des marches, on place le parametre dans l'ordre
            boucle_marche = 0
            for marche in liste_ordre_marche
              # si l'id du marche provenant de la liste de tous les marches est semblable a marche_id du parametre en cours,
              # alors on place le parametre dans la liste selon le numero de la place du marche
              if marche.id.eql? parametre.marche_id
                retour[boucle_marche] = parametre.valeur
              end
              boucle_marche += 1
            end
          end #fermeture du test du trimestre
        end #fermeture du test du marche
      end #fermeture du test de l'annee
    end #fermeture de la 1ere boucle
    #
    return retour
  end # fermeture de la fonction
  
end # fermeture du module
