class LikesController < ApplicationController
    before_action :authenticate_user!

    def create
      @image = Image.find(params[:image_id])
      @image.likes.create(user: current_user)
      redirect_to @image
    end

    def destroy
      @image = Image.find(params[:image_id])
      @like = @image.likes.find_by(user: current_user)
      @like.destroy if @like
      redirect_to @image
    end
end
  