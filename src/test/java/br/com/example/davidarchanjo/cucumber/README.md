# Cucumber BDD Test Setup

This README documents the steps taken to integrate Cucumber for Behavior-Driven Development (BDD) testing in the Spring Boot CRUD REST application.

## Steps Completed

### 1. Added Cucumber Dependencies to `pom.xml`

Added the following dependencies under `<dependencies>`:

- `io.cucumber:cucumber-java:7.11.0` (for Cucumber Java support)
- `io.cucumber:cucumber-junit:7.11.0` (for JUnit integration)
- `io.cucumber:cucumber-spring:7.11.0` (for Spring context integration)
- `io.cucumber:cucumber-junit-platform-engine:7.11.0` (for JUnit 5 platform engine)
- `org.junit.platform:junit-platform-suite:1.8.2` (for JUnit 5 suite support)

### 2. Set Up Feature Files

- Created directory: `src/test/resources/features/`
- Copied `ZBIO-7038.feature` from `functional_tests/ZBIO-7038/` to `src/test/resources/features/ZBIO-7038.feature`
- The feature file contains Gherkin scenarios for API testing, including debug logging, boundary value analysis, data integrity, and alert handling.

### 3. Created Cucumber Package Directory

- Created directory: `src/test/java/br/com/example/davidarchanjo/cucumber/`

### 4. Implemented Step Definitions

- Created `AppSteps.java` in the cucumber package.
- Annotated with `@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)` for integration testing.
- Implemented basic step methods for Given/When/Then using `TestRestTemplate` for API calls.
- Steps include placeholders for application startup, endpoint triggering, log verification, data changes, etc.

### 5. Created Test Runner

- Created `CucumberTest.java` in the cucumber package.
- Used JUnit 5 `@Suite` with:
  - `@IncludeEngines("cucumber")`
  - `@SelectClasspathResource("features")`
  - `@ConfigurationParameter` for glue path: `br.com.example.davidarchanjo.cucumber`

### 6. Updated Build Configuration

- Added `maven-surefire-plugin` to `<build><plugins>` in `pom.xml` to ensure proper test execution.

### 7. Validation

- Project compiles successfully.
- Existing unit and integration tests pass.
- Cucumber tests are set up but encounter JUnit 5 suite discovery issues (may require further debugging for execution).

## How to Run

- Run unit tests: `mvn test`
- Run specific Cucumber tests: `mvn test -Dtest=br.com.example.davidarchanjo.cucumber.CucumberTest` (may need fixes for suite discovery)
- Reports will be generated in `target/cucumber-reports.html` if configured.

## Notes

- Step implementations are basic and may need customization for specific assertions (e.g., log checking, data validation).
- UI scenarios in the feature file are placeholders and may require Selenium for full implementation.
- If suite discovery fails, consider switching to JUnit 4 vintage or adjusting Surefire configuration.

### 8. Fix Suite Discovery & Configuration Issues

Resolved JUnit 5 suite discovery failure and Spring context issues:

- **Upgraded Dependencies**:
    - `junit-platform-suite` to `1.9.2`
    - `maven-surefire-plugin` to `3.0.0`
    - Explicitly managed `junit-jupiter` (5.9.2) and `junit-platform` (1.9.2) versions.
- **Configured Spring Context**:
    - Added `@CucumberContextConfiguration` to `AppSteps.java`.
    - Updated `@SpringBootTest` in `AppSteps.java` to explicitly load `CRUDRestApplication.class` (`classes = CRUDRestApplication.class`).

### 9. Validated Execution

- Confirmed all tests pass with `mvn clean test -Dtest=CucumberTest`.

