class PatientsController < ApplicationController
  before_action :set_patient, only: %i[ show edit update destroy ]

  # GET /patients or /patients.json
  def index
    if params[:q].present?
      @patients = Patient.where("first_name ILIKE ?", "%#{params[:q]}%").or(Patient.where("last_name ILIKE ?", "%#{params[:q]}%"))
    else
      @patients = Patient.order(:id)
    end
  end

  # GET /patients/new
  def new
    @patient = Patient.new
  end

  # GET /patients/1 or /patients/1.json
  def show
  end

  def search
  end

  # GET /patients/1/edit
  def edit
  end

  # POST /patients or /patients.json
  def create
    @patient = Patient.new(patient_params)

    respond_to do |format|
      if @patient.save
        format.html { redirect_to @patient, notice: "Patient was successfully created." }
        format.json { render :show, status: :created, location: @patient }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @patient.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /patients/1 or /patients/1.json
  def update
    respond_to do |format|
      if @patient.update(patient_params)
        format.html { redirect_to @patient, notice: "Patient was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @patient }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @patient.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /patients/1 or /patients/1.json
  def destroy
    # If patient has been or is currently admitted, we should not allow deleting the record
    if Admission.where(patient: @patient).any?
      notice = "We have admission records for this patient, so we can not delete them."
    else
      @patient.destroy!
      notice = "Patient was successfully destroyed."
    end

    respond_to do |format|
      format.html { redirect_to patients_path, notice: notice, status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_patient
      @patient = Patient.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def patient_params
      params.expect(patient: [ :dob, :first_name, :last_name, :status, :q ])
    end
end
