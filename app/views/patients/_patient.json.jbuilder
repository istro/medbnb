json.extract! patient, :id, :dob, :first_name, :last_name, :status, :created_at, :updated_at
json.url patient_url(patient, format: :json)
