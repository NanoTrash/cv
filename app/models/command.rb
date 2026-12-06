class Command < ApplicationRecord
  belongs_to :tool
  belongs_to :theme
  has_many :saved_commands, dependent: :destroy
  has_many :workflow_steps, dependent: :destroy
  has_many :outgoing_command_relations, class_name: "CommandRelation", foreign_key: :from_command_id, dependent: :destroy
  has_many :incoming_command_relations, class_name: "CommandRelation", foreign_key: :to_command_id, dependent: :destroy

  scope :ordered, -> { order(:position, :title) }

  validates :title, :body, :description, :source_url, presence: true
  validates :title, uniqueness: { scope: :tool_id }
  validates :source_url, format: { with: /\Ahttps:\/\/\S+\z/, message: "должна быть HTTPS-ссылкой" }
  validates :privilege, inclusion: { in: %w[user root] }
  validates :risk_level, inclusion: { in: %w[passive active intrusive] }
  validates :complexity, inclusion: { in: %w[basic advanced expert] }

  def variables
    body.scan(/\{\{\s*([a-zA-Z0-9_]+)\s*\}\}/).flatten.uniq
  end
end
