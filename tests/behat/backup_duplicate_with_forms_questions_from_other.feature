@mod @mod_offlinequiz @core_backup @javascript
Feature: Duplicate an offlinequiz with questions from another course and with created forms
  In order to reuse offline quizzes
  As a teacher
  I need to duplicate an offlinequiz, also when it uses questions from another course and already has forms

  Background:
    Given the following "users" exist:
      | username | firstname | lastname | email                |
      | teacher1 | Teacher   | 1        | teacher1@example.com |
    And the following "courses" exist:
      | fullname | shortname |
      | Course A | C1        |
      | Course B | C2        |
    And the following "course enrolments" exist:
      | user     | course | role           |
      | teacher1 | C1     | editingteacher |
      | teacher1 | C2     | editingteacher |
    And the following "question categories" exist:
      | contextlevel | reference | name           |
      | Course       | C2        | Test questions |
    And the following "questions" exist:
      | questioncategory | qtype       | name             | template    |
      | Test questions   | multichoice | Multi-choice-001 | two_of_four |
    And the following "mod_offlinequiz > offlinequizzes" exist:
      | name            | course | fileformat |
      | testofflinequiz | C1     | DOCX       |
    And the following questions are added to the offlinequiz "testofflinequiz"
      | questioncategory | qtype       | questionname     | group |
      | Test questions   | multichoice | Multi-choice-001 | A     |

  Scenario: Duplicate an offlinequiz with questions from another course
    Given I am on the "C1" course page logged in as teacher1
    And I turn editing mode on
    When I duplicate "testofflinequiz" activity
    Then I should see "testofflinequiz (copy)" in the "region-main" "region"

  Scenario: Duplicate a duplicated offlinequiz which already has forms
    Given I am on the "C1" course page logged in as teacher1
    And I turn editing mode on
    And I duplicate "testofflinequiz" activity
    And I am on the "testofflinequiz (copy)" "offlinequiz activity"
    And I follow "Forms"
    And I press "Create forms"
    And I create the forms for the offlinequiz "testofflinequiz (copy)"
    And I am on the "C1" course page
    When I duplicate "testofflinequiz (copy)" activity
    Then I should see "testofflinequiz (copy) (copy)" in the "region-main" "region"
    And I should not see "Error code"
    And I should not see "Exception - "