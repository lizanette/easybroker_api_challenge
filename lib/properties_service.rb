require 'uri'

class PropertiesService
    class PropertiesServiceError < StandardError; end

    def initialize(http_client:)
        @http_client = http_client
    end

    def get_properties_titles
        titles = []
        page = 1

        next_page_url = true

        while next_page_url
            data = fetch_properties_page(page)

            titles += extract_titles(data)
            next_page_url = data.dig('pagination', 'next_page')

            page = extract_page_from_url(next_page_url) if next_page_url
        end

        titles
    end

    def print_properties_titles
        get_properties_titles.each { |title| puts title }
    end

    private

    def fetch_properties_page(page)
        params = { page: page }

        @http_client.get('properties', params)
    rescue StandardError => e
        raise PropertiesServiceError, "Failed to retrieve properties: #{e.message}"
    end

    def extract_titles(data)
        data.fetch('content', []).map { |property| property['title'] }
    end

    def extract_page_from_url(url)
        uri = URI.parse(url)
        query_params = URI.decode_www_form(uri.query).to_h
        query_params['page'].to_i
    end
end
