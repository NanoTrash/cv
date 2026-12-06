class SavedCommandsController < ApplicationController
  def index
    @saved_commands = current_user.saved_commands.recent.includes(command: [ :tool, :theme ])
  end
end
