module ApplicationHelper
  def user_admin?(current_user, true_user)
    user_signed_in? && (current_user.admin? || current_user != true_user)
  end
end
