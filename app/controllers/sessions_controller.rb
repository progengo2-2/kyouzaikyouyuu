class SessionsController < ApplicationController
  def new
  end

  def create
    account = Account.find_by(num: params[:num])

    if account && account.authenticate(params[:password])
      session[:account_id] = account.id
      redirect_to accounts_path, notice: "ログインしました。"
    else
      flash.now[:alert] = "番号またはパスワードが違います。"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:account_id] = nil
    redirect_to login_path, notice: "ログアウトしました。"
  end
end