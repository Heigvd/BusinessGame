SeriousGame::Application.routes.draw do
# The priority is based upon order of creation:
# first created -> highest priority.

# Sample of regular route:
#   match 'products/:id' => 'catalog#view'
# Keep in mind you can assign values other than :controller and :action
#match 'accueil/scenarios/gestion_scenario/:id' => 'gestion_scenario#index';
#match 'accueil/gestion_partie/:id/gestion_scenario/:id' => 'gestion_scenario#index';

# Sample of named route:
#   match 'products/:id/purchase' => 'catalog#purchase', :as => :purchase
# This route can be invoked with purchase_url(:id => product.id)

# Sample resource route (maps HTTP verbs to controller actions automatically):
#   resources :products
# accueil est la racine de l'application
  namespace :accueil do
  end
  resources :parties do
      get 'quitter_la_partie', :on => :member
      get 'avancer_trimestre', :on => :member
      get 'reculer_trimestre', :on => :member
      get 'goto_action_commerciale', :on => :member
      get 'se_deconnecter'

      get 'edit_coeff'
      post 'update_coeff'



      resources :action_commerciale do
        get 'index_ac', :on => :collection
        post 'goto_animateur', :on => :collection
        get 'timeout', :on => :collection
        get 'proposition_1_ac', :on => :collection
        post 'proposition_2_ac', :on => :collection
        post 'proposition_3_ac', :on => :member
        post 'proposition_4_ac', :on => :member

        get 'print', :on => :member
        post 'accepter_ac', :on => :member
        post 'refuser_ac', :on => :member
        get 'refuser_ac', :on => :member
      end

      resources :c_action do
        resources :actionn do
          post 'index', :on => :collection
          #get 'choix_equipe', :on => :collection
          get 'ajouter'
          get 'valider'
          get 'valider_imprimer'
        end
      end

      resources :etude_de_marche do
        post 'apercu', :on => :collection
        post 'imprimer', :on => :collection
      end
      resources :evenement do
        get 'tirer'
        get 'accepter'
        get 'accepter_imprimer'
      end
      resource :images_equipes do
        get 'choix_equipe', :on => :collection
        get 'augmenter_marche', :on => :collection
        get 'diminuer_marche', :on => :collection
      end


      resources :recapitulatif_equipes
      resources :renouvellement_de_commande do
        get 'imprimer_tout_annee_en_cours', :on => :collection
      end
      resources :recapitulatif_action_commerciale do
      end
  end
 
  resources :scenarios do
      get 'copier', :on => :member

      resources :parametres

      # To make a difference bw actions and events
      resources :cat_actions, :controller => :categories_actions_evenements
      resources :cat_events, :controller => :categories_actions_evenements

      resources :actionevents, :path => 'cat/:cat_id' do  # modify path to embed category id
          get 'ajouter_effet', :on => :member
          delete 'destroy_effet', :on => :member
          #post 'update_effet', :on => :collection
      end

      #resources :listes_actions_evenements
      #@resources :edition_action_evenement do
      #end
    end

  # Les routes s'exécutent dans l'ordre de ce fichier, voilà pourquoi il faut mettre accueil en dernier
  resources :accueil do
    get 'index_libre', :on => :collection
    post 'login', :on => :collection
    get 'accueil', :on => :collection
    get 'se_deconnecter', :on => :collection
  end

  root :to => "accueil#index_libre"

# See how all your routes lay out with "rake routes"
end
