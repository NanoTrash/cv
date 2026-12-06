class CreateVaultSchema < ActiveRecord::Migration[8.1]
  def change
    create_table :tools do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.string :category, null: false
      t.text :description, null: false
      t.string :documentation_url, null: false
      t.integer :position, null: false, default: 0
      t.timestamps
    end
    add_index :tools, :slug, unique: true
    add_index :tools, :category

    create_table :themes do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description, null: false
      t.integer :position, null: false, default: 0
      t.timestamps
    end
    add_index :themes, :slug, unique: true

    create_table :commands do |t|
      t.references :tool, null: false, foreign_key: true
      t.references :theme, null: false, foreign_key: true
      t.string :title, null: false
      t.text :body, null: false
      t.text :description, null: false
      t.text :context
      t.string :source_url, null: false
      t.string :privilege, null: false, default: "user"
      t.string :risk_level, null: false, default: "active"
      t.integer :position, null: false, default: 0
      t.timestamps
    end
    add_index :commands, [ :tool_id, :title ], unique: true

    create_table :tool_relations do |t|
      t.references :from_tool, null: false, foreign_key: { to_table: :tools }
      t.references :to_tool, null: false, foreign_key: { to_table: :tools }
      t.string :relation_type, null: false, default: "next"
      t.text :description, null: false
      t.timestamps
    end
    add_index :tool_relations, [ :from_tool_id, :to_tool_id, :relation_type ], unique: true, name: "index_tool_relations_unique"

    create_table :saved_commands do |t|
      t.references :command, null: false, foreign_key: true
      t.string :session_token, null: false
      t.text :note
      t.timestamps
    end
    add_index :saved_commands, [ :session_token, :command_id ], unique: true

    create_table :workflows do |t|
      t.string :session_token, null: false
      t.string :title, null: false, default: "Мой план"
      t.timestamps
    end
    add_index :workflows, :session_token, unique: true

    create_table :workflow_steps do |t|
      t.references :workflow, null: false, foreign_key: true
      t.references :command, null: false, foreign_key: true
      t.integer :position, null: false
      t.text :custom_command, null: false
      t.text :notes
      t.timestamps
    end
    add_index :workflow_steps, [ :workflow_id, :position ]
  end
end
