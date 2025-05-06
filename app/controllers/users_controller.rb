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
      # If the user profile is updated successfully, show a success message and redirect
      flash[:notice] = "Profile updated successfully!"
      redirect_to account_path
    else
      # If the user profile update fails (due to validation errors, for example), 
      # render the edit form again to show validation errors
      flash.now[:alert] = "Error updating profile. Please check the fields and try again."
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
