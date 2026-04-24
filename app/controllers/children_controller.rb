class ChildrenController < ApplicationController
  before_action :set_child, only: %i[show edit update destroy]

  def index
    @children = Child.all
    if params[:search].present?
      @children = @children.where("name LIKE ? OR name_kana LIKE ?", "%#{params[:search]}%", "%#{params[:search]}%")
    end
    if params[:status].present?
      @children = @children.where(status: params[:status])
    end
    @children = @children.order(:name_kana)
  end

  def show
    @guardians = @child.guardians
    @support_records = @child.support_records.order(support_date: :desc).limit(5)
    @health_records = @child.health_records.order(record_date: :desc).limit(5)
  end

  def new
    @child = Child.new
  end

  def edit
  end

  def create
    @child = Child.new(child_params)

    respond_to do |format|
      if @child.save
        format.html { redirect_to @child, notice: "子どもの情報を登録しました。" }
        format.json { render :show, status: :created, location: @child }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @child.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @child.update(child_params)
        format.html { redirect_to @child, notice: "子どもの情報を更新しました。", status: :see_other }
        format.json { render :show, status: :ok, location: @child }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @child.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @child.destroy!

    respond_to do |format|
      format.html { redirect_to children_path, notice: "子どもの情報を削除しました。", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def set_child
    @child = Child.find(params[:id])
  end

  def child_params
    params.require(:child).permit(:name, :name_kana, :birthdate, :gender, :postal_code, :address, :notes, :status)
  end
end
