class Workflow < ApplicationRecord
  has_many :steps, -> { order(:position) }, class_name: "WorkflowStep", dependent: :destroy

  validates :session_token, :title, presence: true
  validates :session_token, uniqueness: true

  def add_command(command)
    steps.create!(command: command, custom_command: command.body, position: (steps.maximum(:position) || 0) + 1)
  end
end
