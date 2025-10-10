Feature: App Management API
  As a client application
  I want to manage applications
  So that I can create, retrieve, update and delete them in the system

  Background:
    Given the API base URL is "http://localhost:8080/api/v1"

  # Delete endpoint scenarios
  Scenario: Successfully delete an existing application
    Given an application exists in the system with ID 1
    When I send a DELETE request to "/apps/1"
    Then the response status should be 200
    And the application should be removed from the system

  Scenario: Attempt to delete non-existent application
    Given no application exists with ID 999
    When I send a DELETE request to "/apps/999"
    Then the response status should be 404
    And the response should contain an error message "Application not found"

  Scenario: Handle server error during application deletion
    Given the database service is unavailable
    When I send a DELETE request to "/apps/1"
    Then the response status should be 500
    And the response should contain an error message "Internal Server Error"

  Scenario: Delete multiple applications sequentially
    Given the following applications exist in the system:
      | id | name      |
      | 1  | App One   |
      | 2  | App Two   |
      | 3  | App Three |
    When I send DELETE requests to the following endpoints:
      | /apps/1 |
      | /apps/2 |
      | /apps/3 |
    Then all response statuses should be 200
    And none of the applications should exist in the system

  # Update endpoint scenarios
  Scenario: Successfully update an existing application
    Given an application exists in the system with ID 1
    And I have valid update data:
      | name           | description           | version |
      | Updated App   | Updated Description   | 2.0.0   |
    When I send a PUT request to "/apps/1" with the update data
    Then the response status should be 204
    And the application should be updated in the system

  Scenario: Attempt to update non-existent application
    Given no application exists with ID 999
    When I send a PUT request to "/apps/999" with valid update data:
      | name           | description           | version |
      | Updated App   | Updated Description   | 2.0.0   |
    Then the response status should be 404
    And the response should contain an error message "Application not found"

  Scenario: Attempt to update application with invalid data
    Given an application exists in the system with ID 1
    When I send a PUT request to "/apps/1" with invalid update data:
      | name | description | version |
      |      |            |         |
    Then the response status should be 400
    And the response should contain validation error messages

  Scenario: Handle server error during application update
    Given the database service is unavailable
    And I have valid update data:
      | name           | description           | version |
      | Updated App   | Updated Description   | 2.0.0   |
    When I send a PUT request to "/apps/1" with the update data
    Then the response status should be 500
    And the response should contain an error message
