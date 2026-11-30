
class PostsController < ApplicationController
  before_action :set_post, only: %i[show edit update destroy]
  before_action :require_login, only: %i[new edit update destroy create]
  before_action :authorize_user!, only: %i[edit update destroy]

  helper_method :owner?

  def index
    per_page = 10

    total_posts = Post.count
    @total_pages = (total_posts.to_f / per_page).ceil

    @current_page = params[:page].to_i
    @current_page = 1 if @current_page < 1
    @current_page = [@current_page, [@total_pages, 1].max].min

    @posts = Post.order(created_at: :desc).limit(per_page).offset((@current_page - 1) * per_page)
  end
  
  def show
    @comments = @post.comments.order(created_at: :desc)
    @comment = @post.comments.build
  end

  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.build(post_params)

    if @post.save
      redirect_to @post, notice: "Publicação criada com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @post.update(post_params)
      redirect_to @post, notice: "Publicação atualizada."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    redirect_to posts_path, notice: "Publicação excluída."
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def require_login
    unless current_user
      redirect_to login_path, alert: "Faça login primeiro."
    end
  end

  def authorize_user!
    unless owner?
      redirect_to posts_path, alert: "Você não tem permissão."
    end
  end

  def owner?
    current_user&.id == @post.user_id
  end

  def post_params
    params.require(:post).permit(
      :title,
      :description,
      :body,
      images: []
    )
  end
end
