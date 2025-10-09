# == Schema Information
#
# Table name: beds
#
#  id         :bigint           not null, primary key
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  patient_id :bigint
#
# Indexes
#
#  index_beds_on_patient_id  (patient_id)
#
class Bed < ApplicationRecord
  scope :available, -> { where(patient_id: nil) }
end
