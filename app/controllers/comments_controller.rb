class CommentsController < ApplicationController
  before_action :authenticate_user!

  def create
    @image = Image.find(params[:image_id])
    @comment = @image.comments.build(comment_params.merge(user: current_user))
    if @comment.save
      redirect_to @image
    else
      render 'images/show'
    end
  end

  private
  def comment_params
    params.require(:comment).permit(:content)
  end
end
