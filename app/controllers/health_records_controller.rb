class HealthRecordsController < ApplicationController
  before_action :set_child, if: -> { params[:child_id].present? }
  before_action :set_health_record, only: %i[show edit update destroy]

  def index
    @health_records = if @child
      @child.health_records.order(record_date: :desc)
    else
      HealthRecord.includes(:child).order(record_date: :desc)
    end
  end

  def show
  end

  def new
    @health_record = if @child
      @child.health_records.build
    else
      HealthRecord.new
    end
  end

  def edit
  end

  def create
    @health_record = HealthRecord.new(health_record_params)

    respond_to do |format|
      if @health_record.save
        format.html { redirect_to @health_record, notice: "健康記録を登録しました。" }
        format.json { render :show, status: :created, location: @health_record }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @health_record.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @health_record.update(health_record_params)
        format.html { redirect_to @health_record, notice: "健康記録を更新しました。", status: :see_other }
        format.json { render :show, status: :ok, location: @health_record }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @health_record.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @health_record.destroy!

    respond_to do |format|
      format.html { redirect_to health_records_path, notice: "健康記録を削除しました。", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def set_child
    @child = Child.find(params[:child_id])
  end

  def set_health_record
    @health_record = HealthRecord.find(params[:id])
  end

  def health_record_params
    params.require(:health_record).permit(:child_id, :record_date, :height, :weight, :temperature, :condition, :notes)
  end
end
