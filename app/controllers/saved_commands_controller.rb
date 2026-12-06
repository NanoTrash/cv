class SavedCommandsController < ApplicationController
  def index
    @saved_commands = SavedCommand.where(session_token: vault_token).recent.includes(command: [ :tool, :theme ])
  end
end
