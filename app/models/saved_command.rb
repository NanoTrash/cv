class SavedCommand < ApplicationRecord
  belongs_to :command

  scope :recent, -> { order(created_at: :desc) }

  validates :session_token, presence: true
  validates :command_id, uniqueness: { scope: :session_token }
end
