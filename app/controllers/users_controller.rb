class UsersController < ApplicationController
  before_action :authenticate_user!

  def account
    # No additional logic needed unless you want to preload data
  end
end
