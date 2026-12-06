class WorkflowStep < ApplicationRecord
  belongs_to :workflow
  belongs_to :command

  validates :custom_command, :position, presence: true
  validates :custom_command, :notes, length: { maximum: 20_000 }

  def move(direction)
    candidates = workflow.steps.where.not(id: id)
    sibling = if direction == :up
      candidates.where("position < ?", position).order(position: :desc).first
    else
      candidates.where("position > ?", position).order(:position).first
    end
    return false unless sibling

    transaction do
      old_position = position
      update!(position: sibling.position)
      sibling.update!(position: old_position)
    end
    true
  end
end
