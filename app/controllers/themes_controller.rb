class ThemesController < ApplicationController
  allow_unauthenticated_access

  def show
    @theme = Theme.find_by!(slug: params[:id])
    @commands = @theme.commands.includes(:tool).ordered
    @commands = @commands.where(tool_id: params[:tool]) if params[:tool].present?
  end
end
