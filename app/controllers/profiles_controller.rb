class ProfilesController < ApplicationController
  before_action :set_profile, only: [:show]
  before_action :set_current_profile, only: [:edit, :update]
  before_action :verify_profile, only: [:edit, :update]

  helper_method :verify_profile

  def show
    per_page = 10

    total_posts = @user.posts.count
    @total_pages = (total_posts.to_f / per_page).ceil

    @current_page = params[:page].to_i
    @current_page = 1 if @current_page < 1
    @current_page = [@current_page, [@total_pages, 1].max].min

    @posts = @user.posts.order(created_at: :desc).limit(per_page).offset((@current_page - 1) * per_page)
  end

  def edit
  end

  def update
    if @user.update(profile_params)
      redirect_to profile_path(username: @user.username), notice: "Perfil atualizado!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_profile
    @user = User.find_by!(username: params[:username])
  end

  def set_current_profile
    @user = current_user
  end

  def verify_profile
    unless current_user&.id == @user&.id
      redirect_to root_path, alert: "Você não tem permissão."
    end
  end

  def profile_params
    params.require(:user).permit(:name)
  end
end