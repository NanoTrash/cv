class WorkflowStepsController < ApplicationController
  before_action :set_step

  def update
    if @step.update(step_params)
      redirect_to workflow_path(anchor: "step_#{@step.id}"), notice: "Шаг обновлён"
    else
      redirect_to workflow_path(anchor: "step_#{@step.id}"), alert: @step.errors.full_messages.to_sentence
    end
  end

  def destroy
    position = @step.position
    @step.destroy
    current_workflow.steps.where("position > ?", position).update_all("position = position - 1")
    redirect_to workflow_path, notice: "Шаг удалён"
  end

  def move_up
    @step.move(:up)
    redirect_to workflow_path
  end

  def move_down
    @step.move(:down)
    redirect_to workflow_path
  end

  private

  def set_step
    @step = current_workflow.steps.find(params[:id])
  end

  def step_params
    params.require(:workflow_step).permit(:custom_command, :notes)
  end
end
