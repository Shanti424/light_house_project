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
  
  

  private

  def set_user
    @user = current_user
  end

  def profile_params
    params.require(:user).permit(:firstname, :lastname, :email, :date_of_birth, :address, :profile_picture)
  end
end
