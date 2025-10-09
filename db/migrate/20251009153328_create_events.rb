class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.string :title
      t.text :description
      t.string :event_type
      t.string :location
      t.string :contact_info
      t.datetime :start_date
      t.datetime :end_date

      t.timestamps
    end
  end
end
