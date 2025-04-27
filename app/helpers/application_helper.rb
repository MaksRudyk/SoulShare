module ApplicationHelper
  def is_current_or_true_user_admin?
    return false if !user_signed_in? || current_user.user?

    true if current_user.admin? || true_user.nil?
  end

  def notification_color(type)
    case type
    when "notice"
      "border-green-700 text-green-700"
    when "alert"
      "border-red-700 text-red-700"
    when "error"
      "border-red-800 text-red-800"
    else
      "border-gray-700 text-gray-700"
    end
  end

  def notification_icon_color(type)
    case type
    when "notice"
      "hover:bg-green-700 hover:text-background"
    when "alert"
      "hover:bg-red-700 hover:text-background"
    when "error"
      "hover:bg-red-800 hover:text-background"
    else
      "hover:bg-gray-700 hover:text-background"
    end
  end
end
