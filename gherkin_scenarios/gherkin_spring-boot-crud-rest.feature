Feature: Business-driven integration tests for AppController API

  Background:
    Given the API base URL 'http://localhost:8080/api/v1/apps'
    And the necessary headers are set

  Scenario: Successfully retrieving an existing app by ID
    Given an app with ID '1' exists
    When I send a GET request to '/1'
    Then the response status should be 200
    And the response body should contain the app details for ID '1'

  Scenario: Retrieving an app by non-existing ID
    Given the app with ID '999' does not exist
    When I send a GET request to '/999'
    Then the response status should be 404
    And the response body should contain 'App not found'

  Scenario: Successfully retrieving all apps
    When I send a GET request to the API
    Then the response status should be 200
    And the response body should contain a list of apps

  Scenario: Successful creation of a new app
    Given a valid AppDTO payload
      | name        | version | description        |
      | MyApp       | 1.0     | A test application |
    When I send a POST request to the API
    Then the response status should be 201
    And the response headers should contain 'Location'
    And the 'Location' header should end with '/{generatedId}'

  Scenario: Attempt to create an app with invalid input
    Given an invalid AppDTO payload
      | name | version | description |
      |      |         |             |
    When I send a POST request to the API
    Then the response status should be 400
    And the response body should contain validation errors

  Scenario: Attempt to create an app with an existing name
    Given an AppDTO payload with an existing name
      | name        | version | description           |
      | ExistingApp | 1.0     | Duplicate application |
    When I send a POST request to the API
    Then the response status should be 409
    And the response body should indicate name conflict

  Scenario: Create a new app without a version
    Given an AppDTO payload without a version
      | name        | version | description         |
      | NewApp      |         | No version provided |
    When I send a POST request to the API
    Then the response status should be 400
    And the response body should contain 'Version is required'

  Scenario: Validate location header contains generated app ID
    Given a valid AppDTO payload
      | name        | version | description        |
      | AnotherApp  | 2.0     | Another test app   |
    When I send a POST request to the API
    Then the response status should be 201
    And the response headers should contain 'Location'
    And the 'Location' header should match regex '/[0-9]+'

  Scenario: Successfully updating an existing app
    Given an existing app with ID '1'
    And a valid AppDTO payload for update
      | name        | version | description         |
      | UpdatedApp  | 1.1     | Updated description |
    When I send a PUT request to '/1'
    Then the response status should be 204

  Scenario: Attempt to update a non-existing app
    Given a valid AppDTO payload for update
      | name        | version | description         |
      | UpdatedApp  | 1.1     | Updated description |
    When I send a PUT request to '/999'
    Then the response status should be 404
    And the response body should contain 'App not found'

  Scenario: Successfully deleting an existing app
    Given an app with ID '1' exists
    When I send a DELETE request to '/1'
    Then the response status should be 200
    And the response body should confirm the app was deleted

  Scenario: Attempt to delete a non-existing app
    Given the app with ID '999' does not exist
    When I send a DELETE request to '/999'
    Then the response status should be 404
    And the response body should contain 'App not found'

