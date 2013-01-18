module ApplicationHelper

  def feedback_overlay page, ok 
    page.show "#{if ok then "valid_overlay" else "error_overlay" end}"
    page.visual_effect 'fade', "#{if ok then "valid_overlay" else "error_overlay" end}", :duration => 3
  end

end # fin de l'Helper
