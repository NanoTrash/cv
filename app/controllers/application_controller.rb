class ApplicationController < ActionController::Base
  include Authentication
  allow_browser versions: :modern

  helper_method :current_user, :current_workflow, :saved_command_ids

  private

  def current_user
    Current.user
  end

  def current_workflow
    return unless authenticated?

    @current_workflow ||= Workflow.find_or_create_by!(user: current_user) do |workflow|
      workflow.title = "Мой план"
    end
  end

  def saved_command_ids
    return [] unless authenticated?

    @saved_command_ids ||= current_user.saved_commands.pluck(:command_id)
  end
end
