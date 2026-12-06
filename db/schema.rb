# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_06_221641) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "action_text_rich_texts", force: :cascade do |t|
    t.string "name", null: false
    t.text "body"
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["record_type", "record_id", "name"], name: "index_action_text_rich_texts_uniqueness", unique: true
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "command_relations", force: :cascade do |t|
    t.bigint "from_command_id", null: false
    t.bigint "to_command_id", null: false
    t.string "relation_type", default: "next", null: false
    t.text "description", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["from_command_id", "to_command_id", "relation_type"], name: "index_command_relations_unique", unique: true
    t.index ["from_command_id"], name: "index_command_relations_on_from_command_id"
    t.index ["to_command_id"], name: "index_command_relations_on_to_command_id"
  end

  create_table "commands", force: :cascade do |t|
    t.bigint "tool_id", null: false
    t.bigint "theme_id", null: false
    t.string "title", null: false
    t.text "body", null: false
    t.text "description", null: false
    t.text "context"
    t.string "source_url", null: false
    t.string "privilege", default: "user", null: false
    t.string "risk_level", default: "active", null: false
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "complexity", default: "basic", null: false
    t.index ["complexity"], name: "index_commands_on_complexity"
    t.index ["theme_id"], name: "index_commands_on_theme_id"
    t.index ["tool_id", "title"], name: "index_commands_on_tool_id_and_title", unique: true
    t.index ["tool_id"], name: "index_commands_on_tool_id"
  end

  create_table "saved_commands", force: :cascade do |t|
    t.bigint "command_id", null: false
    t.string "session_token"
    t.text "note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id"
    t.index ["command_id"], name: "index_saved_commands_on_command_id"
    t.index ["session_token", "command_id"], name: "index_saved_commands_on_session_token_and_command_id", unique: true
    t.index ["user_id", "command_id"], name: "index_saved_commands_on_user_id_and_command_id", unique: true
  end

  create_table "sessions", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "ip_address"
    t.string "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "themes", force: :cascade do |t|
    t.string "name", null: false
    t.string "slug", null: false
    t.text "description", null: false
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_themes_on_slug", unique: true
  end

  create_table "tool_relations", force: :cascade do |t|
    t.bigint "from_tool_id", null: false
    t.bigint "to_tool_id", null: false
    t.string "relation_type", default: "next", null: false
    t.text "description", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["from_tool_id", "to_tool_id", "relation_type"], name: "index_tool_relations_unique", unique: true
    t.index ["from_tool_id"], name: "index_tool_relations_on_from_tool_id"
    t.index ["to_tool_id"], name: "index_tool_relations_on_to_tool_id"
  end

  create_table "tools", force: :cascade do |t|
    t.string "name", null: false
    t.string "slug", null: false
    t.string "category", null: false
    t.text "description", null: false
    t.string "documentation_url", null: false
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category"], name: "index_tools_on_category"
    t.index ["slug"], name: "index_tools_on_slug", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  create_table "workflow_steps", force: :cascade do |t|
    t.bigint "workflow_id", null: false
    t.bigint "command_id", null: false
    t.integer "position", null: false
    t.text "custom_command", null: false
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["command_id"], name: "index_workflow_steps_on_command_id"
    t.index ["workflow_id", "position"], name: "index_workflow_steps_on_workflow_id_and_position"
    t.index ["workflow_id"], name: "index_workflow_steps_on_workflow_id"
  end

  create_table "workflows", force: :cascade do |t|
    t.string "session_token"
    t.string "title", default: "Мой план", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id"
    t.index ["session_token"], name: "index_workflows_on_session_token", unique: true
    t.index ["user_id"], name: "index_workflows_on_user_id", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "command_relations", "commands", column: "from_command_id"
  add_foreign_key "command_relations", "commands", column: "to_command_id"
  add_foreign_key "commands", "themes"
  add_foreign_key "commands", "tools"
  add_foreign_key "saved_commands", "commands"
  add_foreign_key "saved_commands", "users"
  add_foreign_key "sessions", "users"
  add_foreign_key "tool_relations", "tools", column: "from_tool_id"
  add_foreign_key "tool_relations", "tools", column: "to_tool_id"
  add_foreign_key "workflow_steps", "commands"
  add_foreign_key "workflow_steps", "workflows"
  add_foreign_key "workflows", "users"
end
