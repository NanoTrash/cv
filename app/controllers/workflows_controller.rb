class WorkflowsController < ApplicationController
  def show
    @steps = current_workflow.steps.includes(command: [ :tool, :theme ])
    last_command = @steps.last&.command
    existing_ids = @steps.map(&:command_id)
    related_command_ids = CommandRelation.where(from_command_id: last_command&.id).pluck(:to_command_id)
    related_tool_ids = ToolRelation.where(from_tool_id: last_command&.tool_id).pluck(:to_tool_id)
    command_recommendations = Command.where(id: related_command_ids).where.not(id: existing_ids).includes(:tool, :theme).ordered.to_a
    tool_recommendations = Command.where(tool_id: related_tool_ids).where.not(id: existing_ids).includes(:tool, :theme).ordered.to_a
    @recommended_commands = (command_recommendations + tool_recommendations).uniq.first(4)
    if @recommended_commands.empty?
      @recommended_commands = Command.where.not(id: existing_ids).includes(:tool, :theme).ordered.limit(4)
    end
  end

  def update
    if current_workflow.update(workflow_params)
      redirect_to workflow_path, notice: "Название плана обновлено"
    else
      redirect_to workflow_path, alert: current_workflow.errors.full_messages.to_sentence
    end
  end

  def export
    lines = [ "# #{markdown_text(current_workflow.title)}", "", "Сформировано: #{Time.current.iso8601}", "" ]
    current_workflow.steps.includes(command: :tool).each do |step|
      fence = markdown_fence(step.custom_command)
      lines.concat [
        "## #{step.position}. #{step.command.title}",
        "Инструмент: #{step.command.tool.name}",
        "Источник: #{step.command.source_url}",
        "",
        fence,
        step.custom_command,
        fence,
        "",
        step.notes.present? ? "Примечание: #{markdown_text(step.notes)}" : nil,
        ""
      ].compact
    end
    render plain: lines.join("\n"), content_type: "text/markdown; charset=utf-8"
  end

  private

  def workflow_params
    params.require(:workflow).permit(:title)
  end

  def markdown_text(value)
    ERB::Util.html_escape(value.to_s.gsub(/\s+/, " ").strip)
  end

  def markdown_fence(value)
    longest_run = value.to_s.scan(/`+/).map(&:length).max.to_i
    "`" * [ 3, longest_run + 1 ].max
  end
end
