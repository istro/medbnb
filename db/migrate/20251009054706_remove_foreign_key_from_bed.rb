class RemoveForeignKeyFromBed < ActiveRecord::Migration[8.0]
  def change
    remove_foreign_key :beds, :patients
  end
end
