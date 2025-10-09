class CreateAlerts < ActiveRecord::Migration[8.0]
  def change
    create_table :alerts do |t|
      t.string :title
      t.text :description
      t.string :alert_type
      t.string :region
      t.string :source
      t.datetime :issued_at

      t.timestamps
    end
  end
end
