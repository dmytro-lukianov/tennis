# encoding: UTF-8
# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 20170402191811) do

  create_table "events", force: :cascade do |t|
    t.integer  "resource_id",  limit: 4,                 null: false
    t.integer  "user_id",      limit: 4,                 null: false
    t.datetime "start",                                  null: false
    t.datetime "end",                                    null: false
    t.boolean  "need_partner",           default: false
    t.datetime "created_at",                             null: false
    t.datetime "updated_at",                             null: false
    t.integer  "partner_id",   limit: 4
  end

  add_index "events", ["end"], name: "index_events_on_end", using: :btree
  add_index "events", ["partner_id"], name: "index_events_on_partner_id", using: :btree
  add_index "events", ["resource_id"], name: "index_events_on_resource_id", using: :btree
  add_index "events", ["start"], name: "index_events_on_start", using: :btree
  add_index "events", ["user_id"], name: "index_events_on_user_id", using: :btree

  create_table "resources", force: :cascade do |t|
    t.text     "title",      limit: 65535, null: false
    t.string   "eventcolor", limit: 255,   null: false
    t.datetime "created_at",               null: false
    t.datetime "updated_at",               null: false
  end

  create_table "users", force: :cascade do |t|
    t.string   "surname",               limit: 255,                   null: false
    t.string   "name",                  limit: 255,                   null: false
    t.string   "email",                 limit: 255,                   null: false
    t.string   "phone",                 limit: 255
    t.boolean  "confirmed",                           default: false
    t.string   "password_digest",       limit: 255,                   null: false
    t.datetime "created_at",                                          null: false
    t.datetime "updated_at",                                          null: false
    t.string   "image_file_name",       limit: 255
    t.string   "image_content_type",    limit: 255
    t.integer  "image_file_size",       limit: 4
    t.datetime "image_updated_at"
    t.text     "about",                 limit: 65535
    t.boolean  "isadmin",                             default: false
    t.boolean  "istrainer",                           default: false
    t.string   "document_file_name",    limit: 255
    t.string   "document_content_type", limit: 255
    t.integer  "document_file_size",    limit: 4
    t.datetime "document_updated_at"
  end

end
