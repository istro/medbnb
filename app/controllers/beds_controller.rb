class BedsController < ApplicationController
  before_action :set_bed, only: %i[ show edit update destroy ]

  # GET /beds or /beds.json
  def index
    @beds = Bed.order(:id)
  end

  # GET /beds/1 or /beds/1.json
  def show
  end

  # GET /beds/new - just create a new bed and redirect back
  def new
    @bed = Bed.create!
    redirect_to beds_path
  end

  # GET /beds/1/edit
  def edit
  end

  # POST /beds or /beds.json
  def create
    @bed = Bed.new(bed_params)

    respond_to do |format|
      if @bed.save
        format.html { redirect_to @bed, notice: "Bed was successfully created." }
        format.json { render :show, status: :created, location: @bed }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @bed.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /beds/1 or /beds/1.json
  def update
    respond_to do |format|
      if @bed.update(bed_params)
        format.html { redirect_to @bed, notice: "Bed was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @bed }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @bed.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    # if a bed is occupied, we don't allow deleting it
    if @bed.patient_id.present?
      notice = "Can't throw out a bed with the patient still in it, silly!"
    else
      @bed.destroy!
      notice = "Bed was successfully destroyed."
    end

    respond_to do |format|
      format.html { redirect_to beds_path, notice: notice, status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_bed
      @bed = Bed.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def bed_params
      params.expect(bed: [ :patient_id ])
    end
end
