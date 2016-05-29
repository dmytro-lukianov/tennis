json.array!(@resources) do |resource|
  json.extract! resource, :id, :title, :eventcolor, :text
  json.url resource_url(resource, format: :json)
end
