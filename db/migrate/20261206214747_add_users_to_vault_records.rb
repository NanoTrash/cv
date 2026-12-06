class AddUsersToVaultRecords < ActiveRecord::Migration[8.1]
  def change
    add_reference :saved_commands, :user, foreign_key: true, index: false
    add_reference :workflows, :user, foreign_key: true, index: false
    add_index :saved_commands, [ :user_id, :command_id ], unique: true
    add_index :workflows, :user_id, unique: true
  end
end
