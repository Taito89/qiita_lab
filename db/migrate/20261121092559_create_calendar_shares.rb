class CreateCalendarShares < ActiveRecord::Migration[8.1]
  def change
    create_table :calendar_shares do |t|
      t.references :owner,
                   null: false,
                   foreign_key: { to_table: :users }

      t.references :shared_with,
                   null: false,
                   foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :calendar_shares,
              [:owner_id, :shared_with_id],
              unique: true
  end
end
