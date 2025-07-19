module ApplicationHelper
  def bootstrap_flash
    flash_messages = []
    flash.each do |type, message|
      type = 'success' if type == 'notice'
      type = 'danger'  if type == 'alert'
      type = 'danger'  if type == 'error'
      text = content_tag(:div,
                         content_tag(:button, raw("&times;"), :class => "close", "data-dismiss" => "alert") +
                         message, :class => "alert alert-#{type} alert-dismissible")
      flash_messages << text if message
    end
    flash_messages.join("\n").html_safe
  end
end
