class ParametresController < ApplicationController

  def edit
    @script = Script.find(params[:scenario_id])
    parametre = Parametre.find(params[:id])
    @liste_parametre = Parametre.where :script_id => @script.id, :nom => parametre.nom

    render :update do |page|
      page.replace_html 'div_contenu_gestion_scenario', :partial => 'show'
      page << "document.getElementById('div_loading_area').hide()"
    end
  end

  def update
    @script = Script.find(params[:scenario_id])
    parametre = Parametre.find(params[:id])

    @liste_parametre = Parametre.where :script_id => @script.id, :nom => parametre.nom

    ok = false

    # en cas de ParametreAnnee...
    logger.info ' '
    logger.info 'parametre.class.name.eql?'

    if parametre.class.name.eql? "ParametreAnnee" then
      logger.info 'ParametreAnnee'
      ok = self.decode_parametre_annee parametre.nom, @script

    elsif parametre.class.name.eql? "ParametreMarcheAnnee" then
      logger.info 'ParametreMarcheAnnee'
      ok = self.decode_parametre_marche_annee parametre.nom, @script
    elsif parametre.class.name.eql? "ParametreMarcheAnneeTrimestre" then
      logger.info 'ParametreMarcheAnneeTrimestre'

      ok = self.decode_parametre_marche_annee_trimestre parametre.nom, [0, 1, 2, 3], @script
    end

    render :update do |page|
      page.replace_html 'div_contenu_gestion_scenario', :partial => 'show'
      page << "document.getElementById('div_loading_area').hide()"
      #page.visual_effect 'fade', "#{if ok then "valid_overlay" else "error_overlay" end}", :duration => 3
      feedback_overlay(page, ok)
    end
  end

  def decode_parametre_annee nom_parametre, script
    # on boucle sur le nombre d'annee
    ok = true
    annee = 1
    nb_annee = @script.nombre_annee

    while annee <= nb_annee do
      # on charge le parametre
      liste_p = ParametreAnnee.where :script_id => script.id, :nom => nom_parametre, :annee => annee
      for p in liste_p do 
        if p.valeur != params["annee_" + annee.to_s] then
          p.valeur = params["annee_" + annee.to_s]
          unless p.save then
	    ok = false
	  end
        end
      end
      annee += 1
    end

    return ok
  end

  def decode_parametre_marche_annee nom_parametre, script
    # on boucle sur le nombre d'annee
    ok = true
    annee = 1
    nb_annee = @script.nombre_annee
    liste_marche = @script.marches

    while annee <= nb_annee do
      # on boucle sur les marches
      for marche in liste_marche
      # on charge le parametre
        liste_p = ParametreMarcheAnnee.where :script_id => script.id, :nom => nom_parametre, :annee => annee, :marche_id => marche.id
        for p in liste_p
        # on verifie si sa valeur change
          n_val = params["annee_" + annee.to_s + "marche_" + marche.marche_zone + "_" + marche.marche_clientele]
          if p.valeur != n_val then
            # alors, on change sa valeur, et on le sauve
            p.valeur = n_val
            unless p.save then
	      ok = false
	    end
          end
        end
      end
      annee += 1
    end

    return ok
  end

  def decode_parametre_marche_annee_trimestre nom_parametre, tableau_trimestre, script
    # on boucle sur le nombre d'annee
    ok = true
    annee = 1

    nb_annee = @script.nombre_annee
    liste_marche = @script.marches

    while annee <= nb_annee do
      # on boucle sur les marches
      for marche in liste_marche do
        for trimestre in tableau_trimestre do
        # on charge le parametre
          liste_p = ParametreMarcheAnneeTrimestre.where :script_id => script.id, :nom => nom_parametre, :annee => annee, :marche_id => marche.id, :trimestre => trimestre
          for p in liste_p do
	    n_val = params["annee_" + annee.to_s + "marche_" + marche.marche_zone + "_" + marche.marche_clientele + "trimestre_" + (trimestre + 1).to_s]
            if p.valeur != n_val then
	      p.valeur = n_val

              unless p.save then
	        ok = false
	      end
            end
          end
        end
      end
      annee += 1
    end

    return ok
  end
end
