class CreateAdmissions < ActiveRecord::Migration[8.0]
  def change
    create_table :admissions do |t|
      t.timestamp :discharge_time
      t.references :patient, null: false, foreign_key: true
      t.references :bed, null: false, foreign_key: true

      t.timestamps
    end
  end
end
