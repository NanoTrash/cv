class SavedCommand < ApplicationRecord
  belongs_to :command
  belongs_to :user, optional: true

  scope :recent, -> { order(created_at: :desc) }

  validates :user, presence: true
  validates :command_id, uniqueness: { scope: :user_id }
end
