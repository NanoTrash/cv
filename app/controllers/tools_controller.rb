class ToolsController < ApplicationController
  allow_unauthenticated_access

  def index
    @categories = Tool.distinct.order(:category).pluck(:category)
    @tools = Tool.ordered.includes(:commands)
    @tools = @tools.where(category: params[:category]) if params[:category].present?
  end

  def show
    @tool = Tool.find_by!(slug: params[:id])
    @commands = @tool.commands.includes(:theme)
    @outgoing_relations = @tool.outgoing_relations.includes(:to_tool)
    @incoming_relations = @tool.incoming_relations.includes(:from_tool)
  end
end
