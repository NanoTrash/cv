class CommandRelation < ApplicationRecord
  belongs_to :from_command, class_name: "Command"
  belongs_to :to_command, class_name: "Command"

  validates :description, presence: true
  validates :relation_type, inclusion: { in: %w[next alternative requires] }
  validates :to_command_id, uniqueness: { scope: [ :from_command_id, :relation_type ] }
  validate :commands_are_different

  private

  def commands_are_different
    errors.add(:to_command, "не может совпадать с исходной командой") if from_command_id == to_command_id
  end
end
