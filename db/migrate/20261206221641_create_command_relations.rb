class CreateCommandRelations < ActiveRecord::Migration[8.1]
  def change
    create_table :command_relations do |t|
      t.references :from_command, null: false, foreign_key: { to_table: :commands }
      t.references :to_command, null: false, foreign_key: { to_table: :commands }
      t.string :relation_type, null: false, default: "next"
      t.text :description, null: false
      t.timestamps
    end
    add_index :command_relations, [ :from_command_id, :to_command_id, :relation_type ], unique: true, name: "index_command_relations_unique"
  end
end
