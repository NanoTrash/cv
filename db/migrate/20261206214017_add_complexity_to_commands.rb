class AddComplexityToCommands < ActiveRecord::Migration[8.1]
  def change
    add_column :commands, :complexity, :string, null: false, default: "basic"
    add_index :commands, :complexity
  end
end
