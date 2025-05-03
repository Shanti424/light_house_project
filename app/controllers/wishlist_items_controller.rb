class WishlistItemsController < ApplicationController
    before_action :authenticate_user!
  
    def create
      lighthouse = Lighthouse.find(params[:lighthouse_id])
      current_user.wishlisted_lighthouses << lighthouse unless current_user.wishlisted_lighthouses.include?(lighthouse)
      redirect_back fallback_location: home_path, notice: "Added to Wishlist"
    end
  
    def index
      @wishlisted = current_user.wishlisted_lighthouses
    end
    def destroy
        item = current_user.wishlist_items.find_by(lighthouse_id: params[:id])
        if item
          item.destroy
          redirect_to wishlist_path, notice: "Removed from wishlist."
        else
          redirect_to wishlist_path, alert: "Item not found in wishlist."
        end
      end
      
  end
  