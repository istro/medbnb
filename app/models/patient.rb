# == Schema Information
#
# Table name: patients
#
#  id         :bigint           not null, primary key
#  dob        :date
#  first_name :string
#  last_name  :string
#  status     :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
class Patient < ApplicationRecord
  include AASM

  aasm column: :status do
    state :registered, initial: true
    state :admitted, :discharged

    event :admit do
      transitions from: [:registered, :discharged], to: :admitted
    end

    event :discharge do
      transitions from: :admitted, to: :discharged
    end
  end
end
