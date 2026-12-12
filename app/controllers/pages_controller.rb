class PagesController < ApplicationController
  def home
    @account = Account.find_by(id: session[:account_id])
    @posts = @account&.posts
  end
end