Feature: App Management API

  Scenario: Successfully create a new app
    Given the API base URL 'http://localhost:8080/api/v1'
    And the request payload is
      """
      {
        "name": "New App",
        "description": "This is a new app"
      }
      """
    When I send a POST request to '/apps'
    Then the response status should be 201
    And the response header 'Location' should contain '/api/v1/apps/'

  Scenario: Fail to create a new app with invalid data
    Given the API base URL 'http://localhost:8080/api/v1'
    And the request payload is
      """
      {
        "name": "",
        "description": "Invalid app data"
      }
      """
    When I send a POST request to '/apps'
    Then the response status should be 400
    And the response body should contain 'Validation failed'

  Scenario: Retrieve all apps
    Given the API base URL 'http://localhost:8080/api/v1'
    When I send a GET request to '/apps'
    Then the response status should be 200
    And the response should contain a list of apps

  Scenario: Retrieve a specific app by ID
    Given the API base URL 'http://localhost:8080/api/v1'
    And an app with ID 1 exists
    When I send a GET request to '/apps/1'
    Then the response status should be 200
    And the response should contain the app details

  Scenario: Fail to retrieve a non-existent app by ID
    Given the API base URL 'http://localhost:8080/api/v1'
    And no app with ID 999 exists
    When I send a GET request to '/apps/999'
    Then the response status should be 404
    And the response body should contain 'App not found'

  Scenario: Update an existing app
    Given the API base URL 'http://localhost:8080/api/v1'
    And an app with ID 1 exists
    And the request payload is
      """
      {
        "name": "Updated App",
        "description": "Updated description"
      }
      """
    When I send a PUT request to '/apps/1'
    Then the response status should be 204

  Scenario: Fail to update a non-existent app
    Given the API base URL 'http://localhost:8080/api/v1'
    And no app with ID 999 exists
    And the request payload is
      """
      {
        "name": "Non-existent App",
        "description": "This app does not exist"
      }
      """
    When I send a PUT request to '/apps/999'
    Then the response status should be 404
    And the response body should contain 'App not found'

  Scenario: Delete an existing app
    Given the API base URL 'http://localhost:8080/api/v1'
    And an app with ID 1 exists
    When I send a DELETE request to '/apps/1'
    Then the response status should be 200
    And the app with ID 1 should no longer exist

  Scenario: Fail to delete a non-existent app
    Given the API base URL 'http://localhost:8080/api/v1'
    And no app with ID 999 exists
    When I send a DELETE request to '/apps/999'
    Then the response status should be 404
    And the response body should contain 'App not found'
