json.extract! health_record, :id, :child_id, :record_date, :height, :weight, :temperature, :condition, :notes, :created_at, :updated_at
json.url health_record_url(health_record, format: :json)
