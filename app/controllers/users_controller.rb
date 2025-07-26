class UsersController < ApplicationController
  def show
    @user = User.find(params[:id])
    if @user&.images.empty?
      redirect_to root_path, alert: "User not found."

    else
    @images = @user.images.includes(:likes, :comments)
    end

  end
end
