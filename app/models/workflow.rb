class Workflow < ApplicationRecord
  belongs_to :user, optional: true
  has_many :steps, -> { order(:position) }, class_name: "WorkflowStep", dependent: :destroy

  validates :user, presence: true
  validates :title, presence: true, length: { maximum: 120 }
  validates :user_id, uniqueness: true

  def add_command(command)
    steps.create!(command: command, custom_command: command.body, position: (steps.maximum(:position) || 0) + 1)
  end
end
