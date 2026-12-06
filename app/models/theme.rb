class Theme < ApplicationRecord
  has_many :commands, dependent: :destroy

  scope :ordered, -> { order(:position, :name) }

  validates :name, :slug, :description, presence: true
  validates :slug, uniqueness: true

  def to_param
    slug
  end
end
