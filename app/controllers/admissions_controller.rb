class AdmissionsController < ApplicationController
  skip_before_action :verify_authenticity_token

  def create
    patient = Patient.find(params[:patient_id])
    bed = Bed.available.first

    ActiveRecord::Base.transaction do
      Admission.create!(patient: patient, bed: bed)
      bed.update!(patient_id: patient.id)
      patient.admit!
    end

    redirect_to patients_path
  end

  def discharge
    patient = Patient.find(params.expect(:id))
    ActiveRecord::Base.transaction do
      Admission.find_by(patient: patient).update!(discharge_time: Time.now)
      Bed.find_by(patient_id: patient.id).update(patient_id: nil)

      patient.discharge!
    end

    redirect_to patients_path
  end
end
