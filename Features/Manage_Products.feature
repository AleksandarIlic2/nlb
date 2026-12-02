Feature: Manage_Products

  @Manage_Products-Hide/Show_account_on_Product_List_[WEB]_1
  Scenario Outline: Manage_Products-Hide/Show_account_on_Product_List_[WEB]_1

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"

    When Click on tab "My Products" from main sidebar
    And Wait for element by text "Edit list"
    And Assert element by class "button-bold" containing text "Edit list"
    And Click on element by text "Edit list"
    And Wait for element by class "icon-eye"

    Then Hide product with iban from excel "<rowindex>" columnName "current_account_1_iban"
    And Click on tab "My Products" from main sidebar
    And Wait for element by text "Edit list"
    And Assert that products in my products have loaded
    And Assert element from excel "<rowindex>" columnName "current_account_1_iban" is not displayed
    And Click on element by text "Edit list"
    And Wait for element by class "icon-eye"
    And Unhide product with iban from excel "<rowindex>" columnName "current_account_1_iban"
    And Click on tab "My Products" from main sidebar
    And Wait for element by text "Edit list"
    And Assert that products in my products have loaded
    And Scroll to account from excel "<rowindex>" columnName "current_account_1_iban" in my products page
    And Assert element by contains text from excel "<rowindex>" columnName "current_account_1_iban" is displayed

  Examples:
  | rowindex |
  |        1 |

  @Manage_Products-Hide/Show_account_on_Product_List_Invalid[WEB]_1
  Scenario Outline: Manage_Products-Hide/Show_account_on_Product_List_Invalid[WEB]_1

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"

    When Click on tab "My Products" from main sidebar
    And Wait for element by text "Edit list"
    And Assert element by class "button-bold" containing text "Edit list"
    And Click on element by text "Edit list"
    And Wait for element by class "icon-eye"

    Then Hide product with iban from excel "<rowindex>" columnName "current_account_1_iban"
    And Wait for "5" seconds
    Then Assert that account from "<rowindex>" with columnName "current_account_1_iban" is grayed out
    Then Hide product with iban from excel "<rowindex>" columnName "current_account_2_bban"
    And Wait for "5" seconds

    Then Assert that account from "<rowindex>" with columnName "current_account_2_bban" is grayed out
    Then Hide product with iban from excel "<rowindex>" columnName "current_account_2_iban"
    And Wait for "5" seconds
    Then Assert that account from "<rowindex>" with columnName "current_account_2_iban" is grayed out
    Then Hide product with iban from excel "<rowindex>" columnName "current_account_3_iban"

    And Assert element by contains text "At least one current account must be enabled"
    And Wait for "1" seconds
    And Unhide product with iban from excel "<rowindex>" columnName "current_account_1_iban"
    And Wait for "1" seconds
    And Unhide product with iban from excel "<rowindex>" columnName "current_account_2_bban"
    And Wait for "1" seconds
    And Unhide product with iban from excel "<rowindex>" columnName "current_account_2_iban"


    Examples:
      | rowindex |
      |        1 |


  @Manage_Products-Nickname_Product_Returning_To_Default_Name_[WEB]
  Scenario Outline: Manage_Products-Nickname_Product_Returning_To_Default_Name_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"

    When Click on tab "My Products" from main sidebar
    And Wait for element by text "Edit list"
    And Assert element by class "button-bold" containing text "Edit list"
    And Click on element by text "Edit list"
    And Wait for element by class "icon-eye"

     #PROMENA IMENA TEKUCIH RACUNA
    And Change name of product from excel "<rowindex>" columnName "current_account_2_bban" into "First current account"
    And Assert element by text "First current account" index "2" is displayed

    And Change name of product from excel "<rowindex>" columnName "current_account_2_iban" into "First foreign account"
    And Assert element by text "First current account" index "2" is displayed
    #PROMENA IMENA KARTICA
    And Change name of product from excel "<rowindex>" columnName "credit_card_1_number" into "First credit card"
    And Wait for "5" seconds
    And Assert element by text "First credit card" index "2" is displayed
    #PROMENA IMENA STEDNJE
    And Change name of product from excel "<rowindex>" columnName "savings_account_1_number" into "First savings account"
    And Assert element by text "First savings account" index "2" is displayed
    #PROMENA OROCENE STEDNJE
    And Change name of product from excel "<rowindex>" columnName "term_deposits_1_account_number" into "First term deposits"
    And Assert element by text "First term deposits" index "2" is displayed
    #PROMENA KREDITA
    And Change name of product from excel "<rowindex>" columnName "loan_account_2_number" into "First loan"
    And Assert element by text "First loan" index "2" is displayed

    And Click on tab "My Products" from main sidebar
    And Wait for first product to load
    And Assert element by contains text "First current account"
    And Assert element by contains text "First foreign account"
    And Assert element by contains text "First credit card"
    And Assert element by contains text "First savings account"
    And Assert element by contains text "First term deposits"
    And Assert element by contains text "First loan"
    And Click on element by text "Edit list"
    And Wait for element by class "icon-eye"

    And Change name of product from excel "<rowindex>" columnName "current_account_2_bban" to previous one
    And Change name of product from excel "<rowindex>" columnName "current_account_2_iban" to previous one
    And Change name of product from excel "<rowindex>" columnName "credit_card_1_number" to previous one
    And Wait for "5" seconds
    And Change name of product from excel "<rowindex>" columnName "savings_account_1_number" to previous one
    And Change name of product from excel "<rowindex>" columnName "term_deposits_1_account_number" to previous one
    And Change name of product from excel "<rowindex>" columnName "loan_account_2_number" to previous one

    Then Click on tab "My Products" from main sidebar
    And Wait for first product to load
    And Assert element by contains text "First current account" is not displayed
    And Assert element by contains text "First foreign account" is not displayed
    And Assert element by contains text "First credit card" is not displayed
    And Assert element by contains text "First savings account" is not displayed
    And Assert element by contains text "First term deposits" is not displayed
    And Assert element by contains text "First loan" is not displayed

    Examples:
      | rowindex |
      |        1 |

  @Manage_Products-Nickname_Product_[WEB]_Invalid
  Scenario Outline: Manage_Products-Nickname_Product_[WEB]_Invalid

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"

    When Click on tab "My Products" from main sidebar
    And Wait for element by text "Edit list"
    And Assert element by class "button-bold" containing text "Edit list"
    And Click on element by text "Edit list"
    And Wait for element by class "icon-eye"

    And Change name of product from excel "<rowindex>" columnName "current_account_1_iban" into more than fifty characters
    And Assert element by text "You have reached the maximum number of characters. 50/50."
    And Click on element by text " Cancel "

    And Change name of product from excel "<rowindex>" columnName "credit_card_1_number" into more than fifty characters
    And Assert element by text "You have reached the maximum number of characters. 50/50."
    And Click on element by text " Cancel "

    And Change name of product from excel "<rowindex>" columnName "savings_account_1_number" into more than fifty characters
    And Assert element by text "You have reached the maximum number of characters. 50/50."
    And Click on element by text " Cancel "

    And Change name of product from excel "<rowindex>" columnName "term_deposits_1_account_number" into more than fifty characters
    And Assert element by text "You have reached the maximum number of characters. 50/50."
    And Click on element by text " Cancel "

    And Change name of product from excel "<rowindex>" columnName "current_account_1_bban" into " "
    And Wait for "1" seconds
    And Assert acc name for iban from excel "<rowindex>" columnName "current_account_1_bban"

    Then Change name of product from excel "<rowindex>" columnName "credit_card_1_number" into " "
    And Wait for "1" seconds
    And Assert acc name for iban from excel "<rowindex>" columnName "credit_card_1_number"

    And Change name of product from excel "<rowindex>" columnName "savings_account_1_number" into " "
    And Wait for "1" seconds
    And Assert acc name for iban from excel "<rowindex>" columnName "savings_account_1_number"

    And Change name of product from excel "<rowindex>" columnName "term_deposits_1_account_number" into " "
    And Wait for "1" seconds
    And Assert acc name for iban from excel "<rowindex>" columnName "term_deposits_1_account_number"

    Examples:
      | rowindex |
      |        1 |
#
#  @Manage_Products-Nickname_Product_[WEB]
#  Scenario Outline: Manage_Products-Nickname_Product_[WEB]
#
#    Given Open Login page
#    And Change language to English
#    And Login to the page using user from Excel "<rowindex>" columnName "username"
#    And Wait for element by text "Pay or transfer"
#
#    When Click on tab "My Products" from main sidebar
#    And Wait for element by text "Edit list"
#    And Assert element by class "button-bold" containing text "Edit list"
#    And Click on element by text "Edit list"
#    And Wait for element by class "icon-eye"
#
#     #PROMENA IMENA TEKUCIH RACUNA
#    And Change name of product from excel "<rowindex>" columnName "current_account_2_bban" into "First current account"
#    And Change name of product from excel "<rowindex>" columnName "current_account_1_iban" into "Second current account"
#
#    #PROMENA IMENA KARTICA
#    And Change name of product from excel "<rowindex>" columnName "credit_card_1_number" into "First credit card"
#    And Wait for "10" seconds
#    And Change name of product from excel "<rowindex>" columnName "credit_card_2_number" into "Second credit card"
#    And Wait for "10" seconds
#
#    #PROMENA IMENA STEDNJE
#    And Change name of product from excel "<rowindex>" columnName "savings_account_1_number" into "First savings account"
##    And Change name of product from excel "<rowindex>" columnName "savings_account_2_number" into "Second savings account"
#
#    #PROMENA OROCENE STEDNJE
#    And Change name of product from excel "<rowindex>" columnName "term_deposits_1_account_number" into "First term deposits"
#
#    #PROMENA KREDITA
#    And Change name of product from excel "<rowindex>" columnName "loan_account_1_number" into "First loan"
#    #Then Change name of the first product "Foreign currency payment accounts2"
#    And Click on tab "My Products" from main sidebar
#    And Assert element by contains text "First current account"
#    And Assert element by contains text "Second current account"
#    And Assert element by contains text "First credit card"
#    And Assert element by contains text "Second credit card"
#    And Assert element by contains text "First savings account"
##    And Assert element by contains text "Second savings account"
#    And Assert element by contains text "First term deposits"
#    And Assert element by contains text "First loan"
#    And Click on element by text "Edit list"
#    And Wait for element by class "icon-eye"
#
##    Then Change name of the first product "Foreign currency payment accounts"
#    And Change name of product from excel "<rowindex>" columnName "current_account_2_bban" to previous one
#    And Change name of product from excel "<rowindex>" columnName "current_account_1_iban" to previous one
#    And Change name of product from excel "<rowindex>" columnName "credit_card_1_number" to previous one
#    And Wait for "10" seconds
#    And Change name of product from excel "<rowindex>" columnName "credit_card_2_number" to previous one
#    And Wait for "10" seconds
#    And Change name of product from excel "<rowindex>" columnName "savings_account_1_number" to previous one
##    And Change name of product from excel "<rowindex>" columnName "savings_account_2_number" to previous one
#    And Change name of product from excel "<rowindex>" columnName "term_deposits_1_account_number" to previous one
#    And Change name of product from excel "<rowindex>" columnName "loan_account_1_number" to previous one
#
#    Examples:
#      | rowindex |
#      |        1 |

  @Manage_Products-Favorite_account_[WEB]
  Scenario Outline: Manage_Products-Favorite_account_[WEB]
    
    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Balance"

    When Click on tab "My Products" from main sidebar
    And Wait for element by text "Edit list"
    And Click on element by text "Edit list"
    And Wait for element by class "icon-eye"
    And Click on element by text "Set favorite account"
    And Wait for element by contains text "Apply"
    And Click Radio Button with index "favorite_acc" from excel "<rowindex>" column "current_account_1_iban"
    And Click on element by containing text "Apply"
    And Wait for element by text "Success"
    And Assert that first product in edit product view list is from Excel "<rowindex>" columnName "current_account_1_iban"

    And Click on tab "My Products" from main sidebar
    And Assert that products in my products have loaded
    And Assert that first product shown on my products page is from Excel "<rowindex>" columnName "current_account_1_iban"

    Then Wait for element by text "Edit list"
    And Click on element by text "Edit list"
    And Wait for element by class "icon-eye"
    And Click on element by text "Set favorite account"
    And Wait for element by contains text "Apply"
    And Click Radio Button Default
    And Click on element by containing text "Apply"
    And Wait for element by text "Success"
    And Assert that first product in edit product view list is from Excel "<rowindex>" columnName "current_account_1_bban"
    And Click on tab "My Products" from main sidebar
    And Assert that products in my products have loaded
    And Assert that first product shown on my products page is from Excel "<rowindex>" columnName "current_account_1_bban"

    Examples:
      | rowindex |
      | 1        |



  @Manage_Products-Favorite_account-Removal_of_the_favorite_account_[WEB]
  Scenario Outline: Manage_Products-Favorite_account-Removal_of_the_favorite_account_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Balance"

    When Click on tab "My Products" from main sidebar
    And Wait for element by text "Edit list"
    And Assert element by class "button-bold" and contains text "Edit list"
    And Click on element by text "Edit list"
    And Wait for element by class "icon-eye"
    And Click on element by text "Set favorite account"
    #PADA #TODO
    And Click Radio Button with index "favorite_acc" from excel "<rowindex>" column "current_account_1_iban"
    And Click on element by containing text "Apply"
    And Wait for element by text "Success"
    And Assert element by text "Success"
    And Click on tab "My Products" from main sidebar
    And Assert that products in my products have loaded
    And Assert that first product shown on my products page is from Excel "<rowindex>" columnName "current_account_1_iban"

    Then Click on element by text "Edit list"
    And Wait for element by class "icon-eye"
    And Assert that first product in edit product view list is from Excel "<rowindex>" columnName "current_account_1_iban"
    And Click on element by text "Set favorite account"
    And Click Radio Button Default
    And Click on element by containing text "Apply"
    And Wait for element by text "Success"
    And Assert element by text "Success"
    And Assert for first element in product screen default from excel "<rowindex>" column "current_account_1_bban"
    And Click on tab "My Products" from main sidebar
    And Assert that products in my products have loaded
    And Assert that first product shown on my products page is from Excel "<rowindex>" columnName "current_account_1_bban"

    Examples:
      | rowindex |
      | 1        |


  @Manage_Products_Hide/Show_account_on_Product_List_[WEB]-Current_Accounts
  Scenario Outline: Manage_Products_Hide/Show_account_on_Product_List_[WEB]-Current_Accounts

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"

    When Click on tab "My Products" from main sidebar
    And Wait for element by text "Edit list"
    And Assert element by class "button-bold" containing text "Edit list"
    And Click on element by text "Edit list"
    And Wait for element by class "icon-eye"
    And Unhide all products

    And Hide product with iban from excel "<rowindex>" columnName "current_account_3_bban"
    And Wait for "2" seconds
    And Hide product with iban from excel "<rowindex>" columnName "current_account_3_iban"
    And Wait for "2" seconds
    And Hide product with iban from excel "<rowindex>" columnName "auth_current_account_bban2"
    And Wait for "2" seconds
    And Click on tab "My Products" from main sidebar
    And Wait for element by text "Edit list"
    And Wait for first product to load
    And Assert element from excel "<rowindex>" columnName "current_account_3_bban" is not displayed
    And Assert element from excel "<rowindex>" columnName "current_account_3_iban" is not displayed
    And Assert element from excel "<rowindex>" columnName "auth_current_account_bban2" is not displayed

    And Click on tab "Payments" from main sidebar
    And Wait for element by text "Past payments"
    And Click on normalized text "Domestic payment"
    And Wait for element by contains text "Select from list"
    And Click on tag "nlb-account-selector"
    And Wait for "2" seconds
    And Assert element from excel "<rowindex>" columnName "current_account_3_bban" is not displayed
    And Assert element from excel "<rowindex>" columnName "current_account_3_iban" is not displayed
    And Assert element from excel "<rowindex>" columnName "auth_current_account_bban2" is not displayed
    And Click on tab "Payments" from main sidebar
    And Wait for element by text "Past payments"

    And Click on normalized text "Internal transfer"
    And Wait for element by contains text "Debtor"
    And Click on tag "nlb-account-selector" with index "1"
    And Wait for "2" seconds
    And Assert element from excel "<rowindex>" columnName "current_account_3_bban" is not displayed
    And Assert element from excel "<rowindex>" columnName "current_account_3_iban" is not displayed
    And Assert element from excel "<rowindex>" columnName "auth_current_account_bban2" is not displayed
    And Click on tab "Payments" from main sidebar
    And Wait for element by text "Past payments"

    And Click on normalized text "Past payments"
    And Wait for first past payment
    And Wait for "2" seconds
    And Click on tag "nlb-account-selector"
    And Wait for "2" seconds
    And Assert element from excel "<rowindex>" columnName "current_account_3_bban" is not displayed
    And Assert element from excel "<rowindex>" columnName "current_account_3_iban" is not displayed
    And Assert element from excel "<rowindex>" columnName "auth_current_account_bban2" is not displayed

    And Click on normalized text "Upcoming payments"
    And Wait for first past payment
    And Wait for "2" seconds
    And Click on tag "nlb-account-selector"
    And Wait for "2" seconds
    And Assert element from excel "<rowindex>" columnName "current_account_3_bban" is not displayed
    And Assert element from excel "<rowindex>" columnName "current_account_3_iban" is not displayed
    And Assert element from excel "<rowindex>" columnName "auth_current_account_bban2" is not displayed

    And Click on tab "My Products" from main sidebar
    And Wait for element by text "Edit list"
    And Assert element by class "button-bold" containing text "Edit list"
    And Click on element by text "Edit list"
    And Wait for element by class "icon-eye"

    Then Unhide all products
    And Click on tab "My Products" from main sidebar
    And Wait for element by text "Edit list"
    And Scroll to account from excel "<rowindex>" columnName "current_account_1_iban" in my products page
    And Assert element by contains text from excel "<rowindex>" columnName "current_account_1_iban" is displayed
    And Scroll to account from excel "<rowindex>" columnName "current_account_3_iban" in my products page
    And Assert element by contains text from excel "<rowindex>" columnName "current_account_3_iban" is displayed
    And Scroll to account from excel "<rowindex>" columnName "auth_current_account_bban2" in my products page
    And Assert element by contains text from excel "<rowindex>" columnName "auth_current_account_bban2" is displayed

    Examples:
      | rowindex |
      |        1 |