# == Schema Information
#
# Table name: admissions
#
#  id             :bigint           not null, primary key
#  discharge_time :datetime
#  created_at     :datetime         not null
#  updated_at     :datetime         not null
#  bed_id         :bigint           not null
#  patient_id     :bigint           not null
#
# Indexes
#
#  index_admissions_on_bed_id      (bed_id)
#  index_admissions_on_patient_id  (patient_id)
#
# Foreign Keys
#
#  fk_rails_...  (bed_id => beds.id)
#  fk_rails_...  (patient_id => patients.id)
#
require "test_helper"

class AdmissionTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
