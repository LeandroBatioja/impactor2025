class CreateNeoObjects < ActiveRecord::Migration[8.0]
  def change
    create_table :neo_objects do |t|
      t.string :name
      t.string :designation
      t.float :diameter_m
      t.float :velocity_km_s
      t.date :approach_date
      t.jsonb :orbit_params

      t.timestamps
    end
  end
end
