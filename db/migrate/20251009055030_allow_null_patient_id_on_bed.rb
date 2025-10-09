class AllowNullPatientIdOnBed < ActiveRecord::Migration[8.0]
  def change
    change_column_null :beds, :patient_id, true
  end
end
