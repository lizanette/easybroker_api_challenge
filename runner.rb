require_relative 'lib/http_client'
require_relative 'lib/properties_service'

api_key = ENV['EASYBROKER_API_KEY']
raise 'Missing EASYBROKER_API_KEY environment variable. Please run export EASYBROKER_API_KEY="your_api_key_here"' unless api_key

http_client = HttpClient.new(api_key: api_key)
properties_service = PropertiesService.new(http_client: http_client)

begin
    properties_service.print_properties_titles
rescue StandardError => e
    puts "Error: #{e.message}"
end
