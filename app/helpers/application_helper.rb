module ApplicationHelper
  def risk_label(level)
    { "passive" => "Пассивно", "active" => "Активно", "intrusive" => "Вмешательство" }.fetch(level, level)
  end

  def risk_class(level)
    { "passive" => "badge-muted", "active" => "badge-info", "intrusive" => "badge-warning" }.fetch(level, "badge-muted")
  end

  def complexity_label(complexity)
    { "basic" => "Базовая", "advanced" => "Сложная", "expert" => "Экспертная" }.fetch(complexity, complexity)
  end

  def complexity_class(complexity)
    complexity == "expert" ? "badge-warning" : (complexity == "advanced" ? "badge-info" : "badge-muted")
  end

  def privilege_label(privilege)
    privilege == "root" ? "Нужны root/admin" : "Обычный пользователь"
  end

  def safe_external_url(value)
    uri = URI.parse(value.to_s)
    uri.is_a?(URI::HTTPS) && uri.host.present? ? uri.to_s : "#"
  rescue URI::InvalidURIError
    "#"
  end
end
