class UsersController < ApplicationController
  before_action :authenticate_user!

  def account
  end

  def account_edit
    @user = current_user
  end

  def account_update
    @user = current_user      
    if @user.update(profile_params)
      redirect_to account_path, notice: 'Profile updated successfully!'
    else
      puts @user.errors.full_messages  # Log validation errors
      flash.now[:alert] = 'There was an error updating your profile.'
      render :account_edit
    end
  end
  
  def profile_params
    params.require(:user).permit( :firstname, :lastname)
  end
end
