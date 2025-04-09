module ApplicationHelper
  def is_current_or_true_user_admin?
    user_signed_in? && (current_user.admin? || true_user.admin?)
  end
end
