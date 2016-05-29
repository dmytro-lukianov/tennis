json.array!(@events) do |event|
  json.extract! event, :id, :resource_id, :user_id, :start, :end, :need_partner
  json.url event_url(event, format: :json)
end
