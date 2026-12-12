class PostsController < ApplicationController
  before_action :require_account
  before_action :set_post, only: [:show, :download]
  before_action :set_own_post, only: [:edit, :update, :destroy]

  def index
    @posts = Post.order(created_at: :desc)
  end

  def show
  end

  def new
    @post = @account.posts.new
  end

  def create
    @post = @account.posts.new(post_params)

    if @post.save
      redirect_to posts_path, notice: "投稿しました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @post.update(post_params)
      redirect_to @post, notice: "更新しました。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    redirect_to posts_path, status: :see_other
  end

  def download
    return head :not_found unless @post.file.attached?

    send_data @post.file.download,
      filename: @post.file.filename.to_s,
      disposition: "attachment"
  end

  private

  def require_account
    @account = Account.find_by(id: session[:account_id])

    unless @account
      redirect_to pages_home_path, alert: "ログインしてください。"
    end
  end

  def set_post
    @post = Post.find(params[:id])
  end

  def set_own_post
    @post = @account.posts.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :description, :file)
  end
end