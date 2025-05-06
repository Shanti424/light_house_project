class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user, only: [:account_edit, :account_update]

  def account
    render :account
  end

  def account_edit
  end
  def account_update
    if @user.update(profile_params)
      redirect_to account_path, notice: 'Profile updated successfully!'
    else
      if profile_params.values.all?(&:blank?)  
        flash.now[:alert] = "No changes were made. Please update at least one field."
      end
      render :account_edit  
    end
  end
  def destroy
    user = current_user
  
    # Optional: delete associated objects explicitly if needed
    user.cart.destroy if user.cart
    user.wishlist_items.destroy_all
    user.orders.destroy_all
    user.lighthouses.destroy_all # Make sure lighthouse doesn't have hard foreign key in orders!
  
    user.destroy
    sign_out user
    redirect_to root_path, notice: 'Your account has been deleted.'
  end
  
  
  

  private

  def set_user
    @user = current_user
  end

  def profile_params
    params.require(:user).permit(:firstname, :lastname, :email, :date_of_birth, :address, :profile_picture)
  end
end
