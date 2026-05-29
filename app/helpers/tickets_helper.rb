module TicketsHelper

  def status_badge(status)
    case status
    when "Open"
      "<span style='background:#2ecc71; color:white; padding:3px 8px; border-radius:5px;'>#{status}</span>"
    when "In Progress"
      "<span style='background:#3498db; color:white; padding:3px 8px; border-radius:5px;'>#{status}</span>"
    when "Closed"
      "<span style='background:#e74c3c; color:white; padding:3px 8px; border-radius:5px;'>#{status}</span>"
    else
      status
    end
  end

  def priority_badge(priority)
    case priority
    when "Low"
      "<span style='background:#27ae60; color:white; padding:3px 8px; border-radius:5px;'>#{priority}</span>"
    when "Medium"
      "<span style='background:#f39c12; color:white; padding:3px 8px; border-radius:5px;'>#{priority}</span>"
    when "High"
      "<span style='background:#c0392b; color:white; padding:3px 8px; border-radius:5px;'>#{priority}</span>"
    else
      priority
    end
  end

end