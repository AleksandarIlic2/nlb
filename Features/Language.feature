Feature: Language

  @Language_Default_Language_On_Login_Page_[WEB]
  Scenario Outline: Language_Default_Language_On_Login_Page_[WEB]

    Given Open Login page
    And Assert element by contains text "Korisničko ime"
    And Assert element by contains text "Uloguj se"

    When Change language to English
    And Assert element by contains text "Username"

    Then Assert element by contains text "Login to NLB Klik"

    Examples:
      | rowindex |
      |        1 |