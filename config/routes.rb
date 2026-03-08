Rails.application.routes.draw do
  devise_for :users

  resources :boards do
    resources :board_memberships, only: [:new, :create, :destroy]
    resources :lists, only: [:create, :update, :destroy] do
      collection { patch :reorder }
    end
    resources :labels, only: [:create, :update, :destroy]
  end

  resources :cards, only: [:show, :update, :destroy] do
    member { patch :move }
    resources :comments, only: [:create, :destroy]
    resources :checklists, only: [:create, :destroy] do
      resources :checklist_items, only: [:create, :update, :destroy]
    end
    resources :card_labels, only: [:create, :destroy]
  end

  resources :lists, only: [] do
    resources :cards, only: [:create] do
      collection { patch :reorder }
    end
  end

  root "boards#index"
end
