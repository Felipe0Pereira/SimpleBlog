class CommentsController < ApplicationController
  before_action :require_login

  def create
    @post = Post.find(params[:post_id])
    @comment = @post.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      redirect_to @post, notice: "Comentário publicado!"
    else
      redirect_to @post, alert: "Não foi possível publicar o comentário."
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:content)
  end

  def require_login
    redirect_to login_path unless current_user
  end
end