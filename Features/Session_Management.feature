Feature: Session_Management

  @Session_Management_Session_Expiration_[WEB]
  Scenario Outline: Session_Management_Session_Expiration_[WEB]

    Given Open Login page
    And Change language to English

    When Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Balance"
    And Wait for "240" seconds
    And Wait for element by contains text "Resume"

    Then Wait for "60" seconds
    And Wait for element by contains text "Login to NLB Klik"
    And Assert element by tag "div" contains text "NLB" and descendant tag "span" contains text "Klik"

    Examples:
      | rowindex |
      |        1 |


  @Session_Management_Session_Resume_[WEB]
  Scenario Outline: Session_Management_Session_Resume_[WEB]

    Given Open Login page
    And Change language to English

    When Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Balance"
    And Wait for "240" seconds
    And Wait for element by contains text "Resume"

    Then Click on element by containing text "Resume" and index "2"
    And Wait for element by text "Balance"
    And Assert element by tag "h3" containing text "Balance"

    Examples:
      | rowindex |
      |        1 |