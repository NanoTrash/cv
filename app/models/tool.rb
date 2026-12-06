class Tool < ApplicationRecord
  has_many :commands, -> { ordered }, dependent: :destroy
  has_many :outgoing_relations, class_name: "ToolRelation", foreign_key: :from_tool_id, dependent: :destroy
  has_many :incoming_relations, class_name: "ToolRelation", foreign_key: :to_tool_id, dependent: :destroy

  scope :ordered, -> { order(:position, :name) }

  validates :name, :slug, :category, :description, :documentation_url, presence: true
  validates :documentation_url, format: { with: /\Ahttps:\/\/\S+\z/, message: "должна быть HTTPS-ссылкой" }
  validates :slug, uniqueness: true

  def to_param
    slug
  end
end
