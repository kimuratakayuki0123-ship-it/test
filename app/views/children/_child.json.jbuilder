json.extract! child, :id, :name, :name_kana, :birthdate, :gender, :postal_code, :address, :notes, :status, :created_at, :updated_at
json.url child_url(child, format: :json)
