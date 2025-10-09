class BedsController < ApplicationController
  before_action :set_bed, only: %i[ show destroy ]

  def index
    @beds = Bed.order(:id)
  end

  def show
  end

  def new
    @bed = Bed.create!
    redirect_to beds_path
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

  def set_bed
    @bed = Bed.find(params.expect(:id))
  end
end
