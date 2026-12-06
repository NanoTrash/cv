class CommandsController < ApplicationController
  allow_unauthenticated_access only: [ :index, :show ]
  before_action :set_command, only: [ :show, :save, :unsave, :add_to_workflow ]

  def index
    @query = params[:q].to_s.strip.first(200)
    @tools = Tool.ordered
    @themes = Theme.ordered
    @categories = Tool.distinct.order(:category).pluck(:category)

    scope = Command.joins(:tool).includes(:tool, :theme)
    @query.split(/\s+/).each do |term|
      pattern = "%#{ActiveRecord::Base.sanitize_sql_like(term)}%"
      scope = scope.where(
        "commands.title ILIKE :pattern OR commands.body ILIKE :pattern OR commands.description ILIKE :pattern OR tools.name ILIKE :pattern OR tools.slug ILIKE :pattern",
        pattern: pattern
      )
    end
    scope = scope.where(tools: { slug: params[:tool] }) if params[:tool].present?
    scope = scope.where(theme_id: params[:theme]) if params[:theme].present?
    scope = scope.where(tools: { category: params[:category] }) if params[:category].present?
    if params[:complexity].present?
      scope = params[:complexity] == "complex" ? scope.where.not(complexity: "basic") : scope.where(complexity: params[:complexity])
    end

    @commands_count = scope.count
    @commands = scope.ordered.limit(100)
  end

  def show
    @other_commands = @command.tool.commands.where.not(id: @command.id).limit(6)
    outgoing = @command.outgoing_command_relations.includes(to_command: [ :tool, :theme ]).map(&:to_command)
    incoming = @command.incoming_command_relations.includes(from_command: [ :tool, :theme ]).map(&:from_command)
    @related_commands = (outgoing + incoming).uniq
    @outgoing_relations = @command.tool.outgoing_relations.includes(:to_tool)
    @incoming_relations = @command.tool.incoming_relations.includes(:from_tool)
  end

  def save
    current_user.saved_commands.find_or_create_by!(command: @command)
    respond_to_save("Команда сохранена")
  end

  def unsave
    current_user.saved_commands.where(command: @command).destroy_all
    respond_to_save("Команда удалена из сохранённого")
  end

  def add_to_workflow
    current_workflow.add_command(@command)
    redirect_to workflow_path, notice: "Команда добавлена в план"
  end

  private

  def set_command
    @command = Command.includes(:tool, :theme).find(params[:id])
  end

  def respond_to_save(notice)
    @saved_command_ids = nil
    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: [
          turbo_stream.replace("save_command_#{@command.id}", partial: "commands/save_button", locals: { command: @command }),
          turbo_stream.update("saved-count", current_user.saved_commands.count.to_s)
        ]
      end
      format.html { redirect_back fallback_location: command_path(@command), notice: notice }
    end
  end
end
