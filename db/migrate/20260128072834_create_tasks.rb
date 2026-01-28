class CreateTasks < ActiveRecord::Migration[8.0]
  def change
    create_table :tasks do |t|
      t.string :title, null: false
      t.integer :task_type, null: false, default: 0
      t.date :date, null: false
      t.boolean :completed, null: false, default: false
      t.references :project, null: true, foreign_key: true

      t.timestamps
    end

    add_index :tasks, :date
    add_index :tasks, :task_type
  end
end
