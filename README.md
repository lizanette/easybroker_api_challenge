# EasyBroker API Challenge

This is my solution to the EasyBroker API challenge.

## What it does
- Fetches **all pages** of properties from the EasyBroker API.
- Prints each property title.
- Written using **clean OOP** and **simple, composable classes**.
- Includes a **unit test** for pagination logic using Minitest.

## ✔ Why I believe this is a good example of clean code
- Clear separation of responsibilities:  
  - `HttpClient` handles HTTP communication  
  - `PropertiesService` includes a method to get all properties which handles pagination and domain logic  
- Dependency injection makes classes testable and flexible.  
- The code is small, readable, and follows Ruby conventions.  
- The unit test mocks the API using a fake client, without making real API calls.

## How to run

1. Install dependencies running `bundle install`.
2. Set the EasyBroker API key as an environment variable:
```bash
export EASYBROKER_API_KEY=your_api_key_here
```
3. Run the script to fetch and print all property titles with `ruby runner.rb`

### Testing
Run all tests using
```bash
ruby -Itest test/properties_service_test.rb
```
