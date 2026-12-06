class AllowNullLegacySessionTokens < ActiveRecord::Migration[8.1]
  def change
    change_column_null :saved_commands, :session_token, true
    change_column_null :workflows, :session_token, true
  end
end
