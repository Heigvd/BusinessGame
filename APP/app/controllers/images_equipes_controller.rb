class ImagesEquipesController < ApplicationController

  #before_filter :charge_partie, :only => [:index, :update, :augmenter_marche, :diminuer_marche]

  # Vue; Affiche la somme de l'image des equipes, ainsi que la valeur image_animateur, qui peut etre modifie
  def show
    @partie = Partie.find(params[:partie_id])
    if params[:equipe].nil? or params[:equipe] == ""
      @equipe = t('equipe.rouge')
    else
      @equipe = params[:equipe]
    end

    render :update do |page| 
      page.replace_html 'div_contenu_gestion_partie', :partial => 'index'
      page << "document.getElementById('div_loading_area').hide()"
    end
  end

  # Fonction; Permet de sauvegarder
  def update
    @partie = Partie.find(params[:partie_id])
    if params[:equipe].nil? or params[:equipe] == ""
      @equipe = t('equipe.rouge')
    else
      @equipe = params[:equipe]
    end


    # on liste les marches
    liste_marche = Marche.where :script_id => @partie.id
    # on verifie s'il y a eu modification, et le cas echeant on sauvegarde
    # on parcourt les annees
    annee = 1
    while annee <= @partie.nombre_annee
      # on parcourt les 4 trimestres
      trimestre = 1
      while trimestre <= 4
        # on parcourt les marches
        for marche in liste_marche
          recu = params["a_" + annee.to_s + "t_" + trimestre.to_s + "m_id_" + marche.id.to_s + "e_" + params[:equipe]]
          # on recupere la valeur
          liste_unique = ImpactAnimateur.where :equipe => params[:equipe], :annee => annee, :trimestre => trimestre, :marche_id => marche.id, :partie_id => @partie.id
          # on verifie s'il y a difference
          if liste_unique[0].valeur != recu.to_i
            # en cas de difference, on modifie puis sauvegarde
            liste_unique[0].valeur = recu.to_i
            liste_unique[0].save
          end
        end
        #
        trimestre += 1
      end
      #
      annee += 1
    end

    render :update do |page| 
      page.replace_html 'div_contenu_gestion_partie', :partial => 'index'
      page << "document.getElementById('div_loading_area').hide()"
    end
  end

  # Fonction; Permet d'augmenter l'image_animateur d'une equipe pour tout un marche (toute annee et trimestre)
  def augmenter_marche
    @partie = Partie.find(params[:partie_id])
    if params[:equipe].nil? or params[:equipe] == ""
      @equipe = t('equipe.rouge')
    else
      @equipe = params[:equipe]
    end



    # pour toutes les annees de la partie
    annee = 1
    while annee <= @partie.nombre_annee
      # pour 4 trimestres
      trimestre = 1
      while trimestre <= 4
        # on modifie la valeur
        liste_unique = ImpactAnimateur.where :annee => annee, :trimestre => trimestre, :partie_id => @partie.id, :marche_id => params[:id_marche], :equipe => params[:equipe]
        impact = liste_unique[0]
        impact.valeur = impact.valeur + 1
        impact.save
        #
        trimestre += 1
      end
      #
      annee += 1
    end
 
    render :update do |page| 
      page.replace_html 'div_contenu_gestion_partie', :partial => 'index'
      page << "document.getElementById('div_loading_area').hide()"
    end

  end

  # Fonction; Permet de diminuer l'image_animateur d'une equipe pour tout un marche (toute annee et trimestre)
  def diminuer_marche
    @partie = Partie.find(params[:partie_id])
    if params[:equipe].nil? or params[:equipe] == ""
      @equipe = t('equipe.rouge')
    else
      @equipe = params[:equipe]
    end


    # pour toutes les annees de la partie
    annee = 1
    while annee <= @partie.nombre_annee
      # pour 4 trimestres
      trimestre = 1
      while trimestre <= 4
        # on modifie la valeur
        liste_unique = ImpactAnimateur.where :annee => annee, :trimestre => trimestre, :partie_id => @partie.id, :marche_id => params[:id_marche], :equipe => params[:equipe]
        impact = liste_unique[0]
        impact.valeur = impact.valeur - 1
        impact.save
        #
        trimestre += 1
      end
      #
      annee += 1
    end

    render :update do |page| 
      page.replace_html 'div_contenu_gestion_partie', :partial => 'index'
      page << "document.getElementById('div_loading_area').hide()"
    end
  end
end
