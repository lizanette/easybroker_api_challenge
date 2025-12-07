require_relative 'test_helper'

class FakeHttpClient
    def initialize(responses)
        @responses = responses
        @call_index = 0
    end

    def get(_path, _params)
        response = @responses[@call_index]
        @call_index += 1
        response
    end
end

class PropertiesServiceTest < Minitest::Test
    def test_get_properties_titles_fetches_all_pages
        responses = [
            {
                "content" => [
                    { "title" => "Property 1"},
                    { "title" => "Property 2"},
                    { "title" => "Property 3"}
                ],
                "pagination" => {
                    "next_page" => "https://api.stagingeb.com/properties?page=2"
                }
            },
            {
                "content" => [
                    { "title" => "Property 4"},
                    { "title" => "Property 5"},
                ],
                "pagination" => {
                    "next_page" => nil
                }
            },
        ]

        fake_client = FakeHttpClient.new(responses)
        properties_service = PropertiesService.new(http_client: fake_client)

        titles = properties_service.get_properties_titles

        assert_equal ["Property 1", "Property 2", "Property 3", "Property 4", "Property 5"], titles
    end

    def test_fetch_properties_page_raises_custom_error
        failing_client = Class.new do
            def get(_path, _params)
                raise "API ERROR"
            end
        end.new

        properties_service = PropertiesService.new(http_client: failing_client)

        assert_raises(PropertiesService::PropertiesServiceError) do
            properties_service.get_properties_titles
        end
    end
end
