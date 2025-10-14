class CreateTyphoons < ActiveRecord::Migration[8.0]
  def change
    create_table :typhoons do |t|
      t.string :name
      t.string :category
      t.float :wind_speed
      t.float :latitude
      t.float :longitude
      t.string :status

      t.timestamps
    end
  end
end
