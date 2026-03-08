class CreateCards < ActiveRecord::Migration[7.2]
  def change
    create_table :cards do |t|
      t.string :title, null: false
      t.text :description
      t.integer :position
      t.date :due_date
      t.boolean :completed, default: false
      t.references :list, null: false, foreign_key: true
      t.references :assignee, null: true, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
