class EtudeDeMarcheController < ApplicationController

  # Vue; Affiche la vue permettant de choisir une ou plusieurs etudes de marche
  def index
    @partie = Partie.find(params[:partie_id])

    @liste_equipe_marche_coche = Array.new
    # on boucle sur les marches
    liste_marche = Marche.where :script_id => @partie.id
    boucle = 0
    for marche in liste_marche
      @liste_equipe_marche_coche[boucle] = Array.new
      # rouge
      effet = params["equipe_" + t('equipe.rouge')[0, 1] + "marche_" + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize]
      if effet.nil?
        @liste_equipe_marche_coche[boucle][0] = 0
      else
        @liste_equipe_marche_coche[boucle][0] = 1
      end
      # jaune
      effet = params["equipe_" + t('equipe.jaune')[0, 1] + "marche_" + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize]
      if effet.nil?
        @liste_equipe_marche_coche[boucle][1] = 0
      else
        @liste_equipe_marche_coche[boucle][1] = 1
      end
      # bleu
      effet = params["equipe_" + t('equipe.bleu')[0, 1] + "marche_" + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize]
      if effet.nil?
        @liste_equipe_marche_coche[boucle][2] = 0
      else
        @liste_equipe_marche_coche[boucle][2] = 1
      end
      # noir
      effet = params["equipe_" + t('equipe.noir')[0, 1] + "marche_" + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize]
      if effet.nil?
        @liste_equipe_marche_coche[boucle][3] = 0
      else
        @liste_equipe_marche_coche[boucle][3] = 1
      end
      boucle += 1
    end
  
    render :update do |page| 
      page.replace_html 'div_contenu_gestion_partie', :partial => 'index'
      page << "document.getElementById('div_loading_area').hide()"
    end
  end

  # Vue; Affiche le ou les etudes de marches choisies
  def apercu

    @partie = Partie.find(params[:partie_id])
    liste_marche = @partie.marches

    @liste_equipe_marche_coche = Array.new

    # on boucle sur les marches
    boucle = 0
    for marche in liste_marche
      @liste_equipe_marche_coche[boucle] = Array.new
      # rouge
      effet = params["equipe_" + t('equipe.rouge')[0, 1] + "marche_" + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize]
      if effet.nil?
        @liste_equipe_marche_coche[boucle][0] = 0
      else
        @liste_equipe_marche_coche[boucle][0] = 1
      end
      # jaune
      effet = params["equipe_" + t('equipe.jaune')[0, 1] + "marche_" + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize]
      if effet.nil?
        @liste_equipe_marche_coche[boucle][1] = 0
      else
        @liste_equipe_marche_coche[boucle][1] = 1
      end
      # bleu
      effet = params["equipe_" + t('equipe.bleu')[0, 1] + "marche_" + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize]
      if effet.nil?
        @liste_equipe_marche_coche[boucle][2] = 0
      else
        @liste_equipe_marche_coche[boucle][2] = 1
      end
      # noir
      effet = params["equipe_" + t('equipe.noir')[0, 1] + "marche_" + marche.marche_zone[0, 1].capitalize + marche.marche_clientele[0, 1].capitalize]
      if effet.nil?
        @liste_equipe_marche_coche[boucle][3] = 0
      else
        @liste_equipe_marche_coche[boucle][3] = 1
      end
      boucle += 1
    end

    render :layout => 'layout_pdf' # on utilise le layout pour les pdf
  end
end
