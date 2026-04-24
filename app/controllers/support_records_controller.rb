class SupportRecordsController < ApplicationController
  before_action :set_child, if: -> { params[:child_id].present? }
  before_action :set_support_record, only: %i[show edit update destroy]

  def index
    @support_records = if @child
      @child.support_records.order(support_date: :desc)
    else
      SupportRecord.includes(:child).order(support_date: :desc)
    end
  end

  def show
  end

  def new
    @support_record = if @child
      @child.support_records.build
    else
      SupportRecord.new
    end
  end

  def edit
  end

  def create
    @support_record = SupportRecord.new(support_record_params)

    respond_to do |format|
      if @support_record.save
        format.html { redirect_to @support_record, notice: "支援記録を登録しました。" }
        format.json { render :show, status: :created, location: @support_record }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @support_record.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @support_record.update(support_record_params)
        format.html { redirect_to @support_record, notice: "支援記録を更新しました。", status: :see_other }
        format.json { render :show, status: :ok, location: @support_record }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @support_record.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @support_record.destroy!

    respond_to do |format|
      format.html { redirect_to support_records_path, notice: "支援記録を削除しました。", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def set_child
    @child = Child.find(params[:child_id])
  end

  def set_support_record
    @support_record = SupportRecord.find(params[:id])
  end

  def support_record_params
    params.require(:support_record).permit(:child_id, :staff_name, :support_date, :category, :content, :result, :next_action)
  end
end
