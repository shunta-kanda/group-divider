Rails.application.routes.draw do
  # ルートパスを設定
  root 'groups#index'
  
  # groupsコントローラーのルーティング
  resources :groups, only: [:index, :new, :create]
end
