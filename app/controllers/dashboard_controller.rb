class DashboardController < ApplicationController
  allow_unauthenticated_access

  def show
    @tools = Tool.ordered
    @themes = Theme.ordered.includes(:commands)
    @recent_commands = Command.includes(:tool, :theme).order(created_at: :desc).limit(6)
    @commands_count = Command.count
    @relations_count = ToolRelation.count + CommandRelation.count
    @advanced_commands = Command.where.not(complexity: "basic").includes(:tool, :theme).ordered.limit(6)
  end
end
