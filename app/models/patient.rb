# == Schema Information
#
# Table name: patients
#
#  id         :bigint           not null, primary key
#  dob        :date
#  first_name :string
#  last_name  :string
#  state      :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
class Patient < ApplicationRecord
end
