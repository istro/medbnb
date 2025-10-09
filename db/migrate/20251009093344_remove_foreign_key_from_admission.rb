class RemoveForeignKeyFromAdmission < ActiveRecord::Migration[8.0]
  def change
    remove_foreign_key :admissions, :beds
  end
end
