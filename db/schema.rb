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

ActiveRecord::Schema[7.0].define(version: 2024_10_02_194958) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "administrators", force: :cascade do |t|
    t.string "name"
    t.string "description"
    t.string "profile_image"
    t.string "phone"
    t.string "email"
    t.string "password"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "alternatives", force: :cascade do |t|
    t.bigint "question_id", null: false
    t.string "body"
    t.boolean "correct", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["question_id"], name: "index_alternatives_on_question_id"
  end

  create_table "course_students", force: :cascade do |t|
    t.bigint "student_id", null: false
    t.bigint "course_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["course_id"], name: "index_course_students_on_course_id"
    t.index ["student_id"], name: "index_course_students_on_student_id"
  end

  create_table "courses", force: :cascade do |t|
    t.bigint "professor_id", null: false
    t.string "description"
    t.string "title"
    t.integer "people_amount"
    t.date "date"
    t.string "class_type"
    t.string "questions_quizz"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["professor_id"], name: "index_courses_on_professor_id"
  end

  create_table "mailboxes", force: :cascade do |t|
    t.bigint "course_id", null: false
    t.integer "message_amount"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["course_id"], name: "index_mailboxes_on_course_id"
  end

  create_table "messages", force: :cascade do |t|
    t.bigint "mailbox_id", null: false
    t.bigint "student_id", null: false
    t.string "body"
    t.date "date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["mailbox_id"], name: "index_messages_on_mailbox_id"
    t.index ["student_id"], name: "index_messages_on_student_id"
  end

  create_table "professors", force: :cascade do |t|
    t.string "name"
    t.string "description"
    t.string "profile_image"
    t.string "phone"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.index ["email"], name: "index_professors_on_email", unique: true
    t.index ["reset_password_token"], name: "index_professors_on_reset_password_token", unique: true
  end

  create_table "questions", force: :cascade do |t|
    t.bigint "test_id", null: false
    t.string "body"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["test_id"], name: "index_questions_on_test_id"
  end

  create_table "requests", force: :cascade do |t|
    t.bigint "student_id", null: false
    t.bigint "requested_course_id"
    t.bigint "professor_id", null: false
    t.string "description"
    t.date "date_course_range"
    t.string "status"
    t.string "request_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["professor_id"], name: "index_requests_on_professor_id"
    t.index ["requested_course_id"], name: "index_requests_on_requested_course_id"
    t.index ["student_id"], name: "index_requests_on_student_id"
  end

  create_table "reviews", force: :cascade do |t|
    t.bigint "course_id", null: false
    t.bigint "student_id", null: false
    t.integer "calification"
    t.string "body"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["course_id"], name: "index_reviews_on_course_id"
    t.index ["student_id"], name: "index_reviews_on_student_id"
  end

  create_table "students", force: :cascade do |t|
    t.string "name"
    t.string "description"
    t.string "profile_image"
    t.string "phone"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.index ["email"], name: "index_students_on_email", unique: true
    t.index ["reset_password_token"], name: "index_students_on_reset_password_token", unique: true
  end

  create_table "tests", force: :cascade do |t|
    t.bigint "course_id", null: false
    t.string "name"
    t.integer "questions_amount"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["course_id"], name: "index_tests_on_course_id"
  end

  add_foreign_key "alternatives", "questions"
  add_foreign_key "course_students", "courses"
  add_foreign_key "course_students", "students"
  add_foreign_key "courses", "professors"
  add_foreign_key "mailboxes", "courses"
  add_foreign_key "messages", "mailboxes"
  add_foreign_key "messages", "students"
  add_foreign_key "questions", "tests"
  add_foreign_key "requests", "courses", column: "requested_course_id"
  add_foreign_key "requests", "professors"
  add_foreign_key "requests", "students"
  add_foreign_key "reviews", "courses"
  add_foreign_key "reviews", "students"
  add_foreign_key "tests", "courses"
end
