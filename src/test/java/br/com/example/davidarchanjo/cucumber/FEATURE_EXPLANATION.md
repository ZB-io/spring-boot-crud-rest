# How `ZBIO-7038.feature` is Used

The `ZBIO-7038.feature` file is the core definition of acceptance tests, written in Gherkin syntax. It defines **what** to test, while the Java classes define **how** to test it.

## 1. Discovery (`CucumberTest.java`)

The entry point is `CucumberTest.java`, which uses JUnit 5 to discover and run the feature file.

- **`@IncludeEngines("cucumber")`**: Tells JUnit 5 to use the Cucumber engine.
- **`@SelectClasspathResource("features")`**: Tells Cucumber to look for feature files in the `src/test/resources/features` folder. This is how `ZBIO-7038.feature` is found.
- **`@ConfigurationParameter(key = GLUE...`**: Tells Cucumber where to find the Java code that matches the text in the feature file. It points to `br.com.example.davidarchanjo.cucumber` package.

## 2. Execution & Mapping (`AppSteps.java`)

Cucumber reads the feature file line by line and looks for matching annotations in `AppSteps.java` (which resides in the "glue" package mentioned above).

| Gherkin Step in `ZBIO-7038.feature` | Java Method in `AppSteps.java` |
| :--- | :--- |
| `Given the application is running and accessible` | `@Given("the application is running and accessible") public void applicationIsRunning()` |
| `When I trigger the application endpoint...` | `@When("I trigger the application endpoint...") public void triggerEndpoint()` |
| `Then I should see a debug message...` | `@Then("I should see a debug message...") public void verifyDebugMessage(String message)` |

## 3. Application Context

We added `@SpringBootTest(classes = CRUDRestApplication.class, ...)` to `AppSteps.java`. This is critical because:

1.  When Cucumber starts a scenario (like "Verify Debug Message Logging"), it instantiates `AppSteps`.
2.  The annotation forces Spring Boot to start the entire application (`CRUDRestApplication`) on a random port.
3.  This allows you to use `TestRestTemplate` to make real HTTP calls to your running application within the test steps (e.g., `restTemplate.getForEntity(...)`).

## Summary of Scenarios

- **@api Scenarios**: These test backend functionality (e.g., "Functional Test Generation", "Boundary Value Analysis"). They are implemented in `AppSteps.java` using `restTemplate` calls.
- **@ui Scenarios**: These describe frontend behavior (e.g., "Role-Based Access"). In `AppSteps.java`, these are currently placeholders. In a real implementation, you would use a tool like Selenium or Playwright here to drive a browser.
