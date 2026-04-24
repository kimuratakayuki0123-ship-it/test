class GuardiansController < ApplicationController
  before_action :set_child, if: -> { params[:child_id].present? }
  before_action :set_guardian, only: %i[show edit update destroy]

  def index
    @guardians = if @child
      @child.guardians
    else
      Guardian.includes(:child).all
    end
  end

  def show
  end

  def new
    @guardian = if @child
      @child.guardians.build
    else
      Guardian.new
    end
  end

  def edit
  end

  def create
    @guardian = Guardian.new(guardian_params)

    respond_to do |format|
      if @guardian.save
        format.html { redirect_to @guardian, notice: "保護者情報を登録しました。" }
        format.json { render :show, status: :created, location: @guardian }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @guardian.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @guardian.update(guardian_params)
        format.html { redirect_to @guardian, notice: "保護者情報を更新しました。", status: :see_other }
        format.json { render :show, status: :ok, location: @guardian }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @guardian.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @guardian.destroy!

    respond_to do |format|
      format.html { redirect_to guardians_path, notice: "保護者情報を削除しました。", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def set_child
    @child = Child.find(params[:child_id])
  end

  def set_guardian
    @guardian = Guardian.find(params[:id])
  end

  def guardian_params
    params.require(:guardian).permit(:child_id, :name, :name_kana, :relationship, :phone, :email, :address)
  end
end
