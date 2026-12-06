class DashboardController < ApplicationController
  def show
    @tools = Tool.ordered
    @themes = Theme.ordered.includes(:commands)
    @recent_commands = Command.includes(:tool, :theme).order(created_at: :desc).limit(6)
    @commands_count = Command.count
    @relations_count = ToolRelation.count
  end
end
