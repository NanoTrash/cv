class ToolRelation < ApplicationRecord
  belongs_to :from_tool, class_name: "Tool"
  belongs_to :to_tool, class_name: "Tool"

  validates :description, presence: true
  validates :to_tool_id, uniqueness: { scope: [ :from_tool_id, :relation_type ] }
  validate :tools_are_different

  private

  def tools_are_different
    errors.add(:to_tool, "не может совпадать с исходным инструментом") if from_tool_id == to_tool_id
  end
end
