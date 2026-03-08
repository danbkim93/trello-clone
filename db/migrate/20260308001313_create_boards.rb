class CreateBoards < ActiveRecord::Migration[7.2]
  def change
    create_table :boards do |t|
      t.string :title, null: false
      t.string :background_color, default: "#0052cc"
      t.references :owner, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
