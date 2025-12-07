require 'faraday'
require 'json'

class HttpClient
    BASE_URL = 'https://api.stagingeb.com/v1/'.freeze

    def initialize(api_key:)
        @api_key = api_key
        @connection = Faraday.new(
            url: BASE_URL,
            headers: {
                'Accept' => 'application/json',
                'X-Authorization' => @api_key
            }
        )
    end

    def get(path, params = {})
        response = @connection.get(path, params)

        unless response.success?
            raise "Request failed with status #{response.status} - Response body: #{response.body}"
        end

        JSON.parse(response.body)
    end
end
