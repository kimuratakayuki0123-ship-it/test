class DashboardController < ApplicationController
  def index
    @total_children = Child.count
    @active_children = Child.where(status: "在籍").count
    @recent_support_records = SupportRecord.includes(:child).order(support_date: :desc).limit(5)
    @recent_health_records = HealthRecord.includes(:child).order(record_date: :desc).limit(5)
    @children_by_status = Child.group(:status).count
  end
end
