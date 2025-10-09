# == Schema Information
#
# Table name: beds
#
#  id         :bigint           not null, primary key
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  patient_id :bigint           not null
#
# Indexes
#
#  index_beds_on_patient_id  (patient_id)
#
# Foreign Keys
#
#  fk_rails_...  (patient_id => patients.id)
#
require "test_helper"

class BedTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
