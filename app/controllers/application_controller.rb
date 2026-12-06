class ApplicationController < ActionController::Base
  allow_browser versions: :modern

  helper_method :current_workflow, :saved_command_ids, :vault_token

  private

  def vault_token
    session[:vault_token] ||= SecureRandom.urlsafe_base64(32)
  end

  def current_workflow
    @current_workflow ||= Workflow.find_or_create_by!(session_token: vault_token) do |workflow|
      workflow.title = "Мой план"
    end
  end

  def saved_command_ids
    @saved_command_ids ||= SavedCommand.where(session_token: vault_token).pluck(:command_id)
  end
end
