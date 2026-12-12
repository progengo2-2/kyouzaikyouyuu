class ApplicationController < ActionController::Base
  helper_method :current_account

  private

  def current_account
    @current_account ||= Account.find_by(id: session[:account_id])
  end

  def require_login
    unless current_account
      redirect_to login_path, alert: "ログインしてください。"
    end
  end
end