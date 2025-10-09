class ChangePatientStateToStatus < ActiveRecord::Migration[8.0]
  def change
    rename_column :patients, :state, :status
  end
end
