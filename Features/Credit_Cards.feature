Feature: Credit_Cards

  @Credit_Cards_Details_Card_Details_[WEB]
  Scenario Outline: Credit_Cards_Details_Card_Details_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Balance"

    When Click on tab "My Products" from main sidebar
    And Wait for first product to load
    And Click on element from Excel "<rowindex>" contains text columnName "credit_card_1_number"
    And Wait for element by contains text "Details"
    And Assert tabs in Product details are displayed correctly for Credit Cards
    And Assert element with attribute "src" contains value "CreditCard-Icon" is displayed
    And Assert element by contains text "Available balance"
    And Assert element contains class "flex tw-items-center ng" match regex "^\d{1,3}(\.\d{3})*,\d{2}\s*[A-Z]{3}$"
    And Assert element by text from excel "<rowindex>" columnName "credit_card_1_number" is displayed
    And Assert element by contains text "Transactions" has attribute "class" contains value "callout bold"
    And Assert element with attribute "placeholder" contains value "Search..." is displayed
    And Assert element by contains text "Filters"
    And Assert element by contains class "chevron-down tw-inline" is displayed
    And Assert element by contains text "Download transaction list"

    Then Click on element by containing text "Details"
    And Wait for product details to load
    And Assert element by class "bold heading-3 tw-hidden tw-text-gray-400 xs:tw-block ng-star-inserted" and index "1" has attribute "textContent" with value "Financial details"
    And Assert element by class "bold heading-3 tw-hidden tw-text-gray-400 xs:tw-block ng-star-inserted" and index "2" has attribute "textContent" with value "Account details"
    And Assert element by contains text "Account owner"
    And Assert element by contains text "Account number"
    And Assert element contains text "Account owner" with following tag "dd" index "1" match regex "^[\p{L}\s]+$"
    And Assert element contains text "Account number" with following tag "dd" index "1" match regex "^\d{13}$"

    Examples:
      | rowindex |
      |        7 |

  @Credit_Cards-Header_Display_[WEB]
  Scenario Outline: Credit_Cards-Header_Display_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Balance"
    And Click on tab "My Products" from main sidebar
    And Wait for first product to load

    When Click on element by containing text from Excel "<rowindex>" columnName "credit_card_2_number"
    And Assert Transactions tab is selected by default
#    And Assert tabs in Product details are displayed correctly for Credit Cards
    And Assert element by contains text "Statements"
    And Assert element by contains text "Details"
    And Assert element by contains src "CreditCard-Icon" is displayed
    And Assert element by contains text from excel "<rowindex>" columnName "credit_card_2_name" is displayed
    And Assert element by contains text from excel "<rowindex>" columnName "credit_card_2_number" is displayed
    And Assert amount and currency are displayed correctly in credit card product detail header

    And Click on element by containing text "Details"
    And Wait for product details to load
    And Assert element by contains src "CreditCard-Icon" is displayed
    And Assert element by contains text from excel "<rowindex>" columnName "credit_card_2_number" is displayed
    And Assert element by contains text from excel "<rowindex>" columnName "credit_card_2_name" is displayed
    And Assert amount and currency are displayed correctly in credit card product detail header

    And Click on tab "My Products" from main sidebar
    And Wait for first product to load

    And Click on element by containing text from Excel "<rowindex>" columnName "credit_card_1_number"
    And Assert Transactions tab is selected by default
#    And Assert tabs in Product details are displayed correctly for Credit Cards
    And Assert element by contains text "Statements"
    And Assert element by contains text "Details"
    And Assert element by contains src "CreditCard-Icon" is displayed
    And Assert element by contains text from excel "<rowindex>" columnName "credit_card_1_name" is displayed
    And Assert element by contains text from excel "<rowindex>" columnName "credit_card_1_number" is displayed
    And Assert amount and currency are displayed correctly in credit card product detail header

    Then Click on element by containing text "Details"
    And Wait for product details to load
    And Assert element by contains src "CreditCard-Icon" is displayed
    And Assert element by contains text from excel "<rowindex>" columnName "credit_card_1_number" is displayed
    And Assert element by contains text from excel "<rowindex>" columnName "credit_card_1_name" is displayed
    And Assert amount and currency are displayed correctly in credit card product detail header

    Examples:
      | rowindex |
      |        1 |


  @Credit_Cards-Transactions_Filter_By_Date-Date_Picker_[WEB]
  Scenario Outline: Credit_Cards-Transactions_Filter_By_Date-Date_Picker_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Assert that products in my products have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "credit_card_2_number"
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "credit_card_2_name"
#    And Assert Credit card BBAN in Product details is from Excel "<rowindex>" columnName "credit_card_2_number"
    And Assert Transactions tab is selected by default
    And Assert element by contains text "Transactions"
    And Assert element by contains text "Statements"
    And Assert element by contains text "Details"
    And Assert element by contains text "Filters"
    And Click on element by containing text "Filters"
    And Scroll element by contains text "Details" into view

    #Assertovanje Date Range (labela datuma od-do)
    Then Assert element by xPath "//label[text()='From']/following-sibling::div"
    And Assert element by xPath "//label[text()='To']/following-sibling::div"
    #Assertovanje Tipa transakcije
    And Assert element by text "All"
    And Assert element by text "Incoming transactions"
    And Assert element by text "Outgoing transactions"
    #Assertovanje Amount filtera (labela iznosa od-do)
    And Assert element by xPath "//label[text()='From ']/following-sibling::div"
    And Assert element by xPath "//label[text()='To ']/following-sibling::div"
    And Assert element by contains text "Confirm"
    And Assert element by contains text "Clear filters"
    And Assert element by contains text "Download transaction list"

    And Assert element by contains text "Last 7 days"
    And Assert element by contains text "This month"
    And Assert element by contains text "Last month"
    #Otvaranje kalendara
    And Click on button with tag "i" containing class "icon-calendar-today"
    And Assert window behind Date filter popup is blurred
    And Assert Select date title in Date filter

    And Select date in From label to be "06.07.2026"
    And Select date in To label to be "20.09.2026"
    And Click on element by containing text "Confirm"
    And Wait for first transaction in Product details
    And Scroll element by contains text "end of the list" into view
    And Assert transaction dates are between "06.07.2026" and "20.09.2026"
    And Scroll element by contains text "Clear filters" into view
    And Click on element by containing text "Clear filters"

#    And Assert three showed months are correctly displayed

    Examples:
      | rowindex |
      |        1 |


  @Credit_Cards-Transactions_Filter_By_Date-Date_Picker-invalid_[WEB]
  Scenario Outline: Credit_Cards-Transactions_Filter_By_Date-Date_Picker-invalid_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Assert that products in my products have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "credit_card_1_number"
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "credit_card_1_name"
    And Assert Credit card BBAN in Product details is from Excel "<rowindex>" columnName "credit_card_1_number"
    And Click on element by containing text "Filters"
    And Scroll element by contains text "Details" into view

    Then Click on button with tag "i" containing class "icon-calendar-today"
    And Assert window behind Date filter popup is blurred
    And Assert Select date title in Date filter
    And Select date in From label to be "15.10.2026"
    And Click on calendar icon with index "2"
    And Wait for "1" seconds
    And Check if date "14.10.2026" is not enabled
    And Check if date "02.10.2026" is not enabled

    Examples:
      | rowindex |
      |        1 |


  @Credit_Cards-Transactions_List_No_Transactions_[WEB]
  Scenario Outline: Credit_Cards-Transactions_List_No_Transactions_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Assert that products in my products have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "credit_card_2_number"
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "credit_card_2_name"
    And Assert Credit card BBAN in Product details is from Excel "<rowindex>" columnName "credit_card_2_number"
    And Assert Transactions tab is selected by default

    Then Assert element by contains text "No transactions found"

    Examples:
      | rowindex |
      |        7 |

  @Credit_Cards-Transactions-Download_Option_[WEB]
  Scenario Outline: Credit_Cards-Transactions-Download_Option_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Balance"
    And Assert that products in my products have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "credit_card_2_number"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "credit_card_2_name"
    And Wait for first transaction in Product details
    And Scroll to element by tag "nlb-selected-product-transactions-filters"
    And Click on normalized text "Download transaction list"

    And Assert Download transactions options are "Products_Common_Transactions_Download_Excel_Action" and "Products_Common_Transactions_Download_CSV_Action"
    And Scroll element by contains text "Products_Common_Transactions_Download_CSV_Action" into bottom view
    And Click on element by containing text "Products_Common_Transactions_Download_Excel_Action"
    And Assert document with name "Transactions.xlsx" is downloaded

    Then Click on normalized text "Download transaction list"
    And Assert Download transactions options are "Products_Common_Transactions_Download_Excel_Action" and "Products_Common_Transactions_Download_CSV_Action"
    And Click on element by containing text "Products_Common_Transactions_Download_CSV_Action"
    And Assert document with name "Transactions.csv" is downloaded

    Examples:
      | rowindex |
      |        1 |


  @Credit_Cards-Transactions_Filter_By_Type_[WEB]
  Scenario Outline: Credit_Cards-Transactions_Filter_By_Type_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert that products in my products have loaded

    When Wait for element by text "Edit list"
    And Assert element by class "button-bold" and contains text "Edit list"
    And Click on element by containing text from Excel "<rowindex>" columnName "credit_card_2_number"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "credit_card_2_name"
    And Assert element by text from excel "<rowindex>" columnName "credit_card_2_number" is displayed
    And Assert Transactions tab is selected by default
    And Click on element by containing text "Filters"

     #filter by type - incoming
    And Scroll screen down
    And Select radio button by text "Incoming transactions"
    And Click on element by text " Confirm "
    And Wait for "1" seconds
    And Wait for first transaction in Product details
    And Assert there are only Incoming transactions in transactions list
    And Assert transaction dates are ordered correctly

    And Click on element by containing text "Clear filters"
    And Click on element by containing text "Filters"
    And Scroll screen down
    And Select radio button by text "Outgoing transactions"
    And Click on element by containing text "Confirm"
    And Wait for "1" seconds
    And Wait for first transaction in Product details
    And Assert there are only Outgoing transactions in transactions list
    And Assert transaction dates are ordered correctly

    Examples:
      | rowindex |
      |        1 |


  @Credit_Cards-Transactions_Filter_By_Amount_[WEB]
  Scenario Outline: Credit_Cards-Transactions_Filter_By_Amount_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert that products in my products have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "credit_card_2_number"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "credit_card_2_name"
    And Assert element by text from excel "<rowindex>" columnName "credit_card_2_number" is displayed
    And Scroll to element by tag "nlb-selected-product-transactions-filters"
    And Click on element by aria label "Open or close filters"
    And Assert Advanced filters Amount range title
    And Assert Advanced filters Amount range fields for Domestic accounts are correct displayed
    And Assert All is selected in Transaction type by default

    Then Enter "4" to Amount filter "From"
    And Enter "10" to Amount filter "To"
    And Assert Amount filter field "From" has value "4,00"
    And Assert Amount filter field "To" has value "10,00"
    And Click on NLB button "Confirm"
    And Wait for first transaction in Product details
    And Assert transaction amounts after filter are between 4 and 10
    And Click on NLB button "Clear filters"
    And Wait for "1" seconds
    And Wait for first transaction in Product details
    And Assert that transaction amounts after filter disabling are not only between 4 and 10

    Examples:
      | rowindex |
      |        1 |

  @Credit_Cards-Transactions_Filter_By_Amount_invalid_[WEB]
  Scenario Outline: Credit_Cards-Transactions_Filter_By_Amount_invalid_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert that products in my products have loaded

    When Assert element by class "button-bold" and contains text "Edit list"
    And Click on element by containing text from Excel "<rowindex>" columnName "credit_card_2_name"
    And Wait for element by tag "nlb-product-detail-header"
    And Click on element by containing text "Filters"
    And Assert Amount input fields have "RSD" currency

    Then Enter "1000" to Amount filter "From"
    And Enter "800" to Amount filter "To"
    And Assert element by contains text "ValidationError"

    Examples:
      | rowindex |
      |        1 |



  @Credit_Cards-Transactions_Details_[WEB]
  Scenario Outline: Credit_Cards-Transactions_Details_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    #And Check if cash credit offer appears upon login and if it is dismiss it
    And Wait for element by text "Balance"
    And Click on tab "My Products" from main sidebar
    And Assert that products in my products have loaded

    When Assert element by class "button-bold" and contains text "Edit list"
    And Click on element by containing text from Excel "<rowindex>" columnName "credit_card_1_number"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "credit_card_1_name"

    Then Assert Transactions tab is selected by default
    And Wait for first transaction in Product details
    And Click on down arrow on first transaction do display details
    And Assert element by text "Amount" has following sibling "dd" with regex "^\d{1,3}(\.\d{3})*,\d{2}\s*RSD$"
    And Assert element by text "Amount in local currency" has following sibling "dd" with regex "^\d{1,3}(\.\d{3})*,\d{2}\s*RSD$"
    And Assert element by text "Description" has following sibling "dd" with regex "^.+$"
    And Assert element by text "Book date" has following sibling "dd" with regex "^\d{2}\.\d{2}\.\d{4}$"
    And Assert element by text "Value date" has following sibling "dd" with regex "^\d{2}\.\d{2}\.\d{4}$"
    And Assert element by text "Authorization date" has following sibling "dd" with regex "^\d{2}\.\d{2}\.\d{4}$"
    And Assert element by text "Transaction ID" has following sibling "dd" with regex "^[A-Za-z0-9]{14}$"
    And Assert element by tag "div" containing text "Confirmation" is not displayed

    Then Click on down arrow on first transaction do display details
    And Assert element by contains text "Value date" is not displayed
    And Assert element by class "tw-text-incomingColor" and index "1"

    Examples:
      | rowindex |
      |        1 |


  @Credit_Cards-Transactions-Filter-Filter_By_Status_[WEB]
  Scenario Outline: Credit_Cards-Transactions-Filter-Filter_By_Status_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert that products in my products have loaded

    When Assert element by class "button-bold" and contains text "Edit list"
    And Click on element by containing text from Excel "<rowindex>" columnName "credit_card_2_number"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "credit_card_2_name"
    And Assert Credit card BBAN in Product details is from Excel "<rowindex>" columnName "credit_card_2_number"

    And Assert Transactions tab is selected by default
    And Assert element by contains text "Transactions"
    And Assert element by contains text "Filters"
    And Click on element by containing text "Filters"

    #executed
    Then Click on element by containing text "Executed"
    And Click on NLB button "Confirm"
    And Wait for first transaction in Product details
    And Assert there are both incoming and outgoing transactions

    #panding
    And Click on element by containing text "Pending"
    And Click on NLB button "Confirm"
    And Wait for element by contains text "No transactions found"
    And Assert element by contains text "No transactions found"

    #all
    And Click on tag "nlb-radio-button" with index "4"
    #And Click on element by text "Products_CurrentAccount_ChequeDetails_EditChequeData_Status_All"
    And Click on NLB button "Confirm"
    And Wait for first transaction in Product details
    And Assert there are both incoming and outgoing transactions

    Examples:
      | rowindex |
      |        1 |


  @Credit_Cards-Transactions-Filter_Multiple_Filter_Invalid_[WEB]
  Scenario Outline: Credit_Cards-Transactions-Filter_Multiple_Filter_Invalid_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert that products in my products have loaded

    When Assert element by class "button-bold" and contains text "Edit list"
    And Click on element by containing text from Excel "<rowindex>" columnName "credit_card_2_number"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "credit_card_2_name"
    And Assert element by text from excel "<rowindex>" columnName "credit_card_2_number" is displayed

    And Assert Transactions tab is selected by default
    And Click on element by containing text "Filters"

    And Click on calendar icon with index "1"
    And Select date in From label to be "15.08.2026"
    And Click on calendar icon with index "2"
    And Check if date "12.08.2026" is not enabled
    And Check if date "05.08.2026" is not enabled
    And Assert element by aria label "Previous month" is not enabled
    And Click on element by containing text "Cancel"

    Then Enter "10000" to Amount filter "From"
    And Enter "5000" to Amount filter "To"
    And Assert element by contains text "ValidationError"

    Examples:
      | rowindex |
      |        1 |


  @Credit_Cards_Details_Financial_Details_[WEB]
  Scenario Outline: Credit_Cards_Details_Financial_Details_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert that products in my products have loaded

    When Assert element by class "button-bold" and contains text "Edit list"
    And Click on element by containing text from Excel "<rowindex>" columnName "credit_card_2_number"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert element by text from excel "<rowindex>" columnName "credit_card_2_number" is displayed

    And Assert Transactions tab is selected by default
    And Click on element by containing text "Details"
    And Wait for product details to load

    Then Assert element by contains text "Approved limit"
    And Assert element by contains text "Daily limit ATM"
    And Assert element by contains text "Daily limit ATM - Foreign"
    And Assert element by contains text "Reserved funds in RSD"
    And Assert element by contains text "Monthly ATM withdrawal limit"
    And Assert element by contains text "Monthly pay percentage"
    And Assert element by contains text "Limit expiration"
#    And Assert element by contains text "Settlement day"

    Examples:
      | rowindex |
      |        1 |


  @Credit_Cards_Transactions_List_[WEB]
  Scenario Outline: Credit_Cards_Transactions_List_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Assert that products in my products have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "credit_card_2_number"
    And Wait for first transaction in Product details
    And Scroll to first transaction in Products details
#    And Assert there are 30 transactions loaded in Products details
#    And Scroll dynamic page down 1 times
#    And Assert there are more than 30 transactions loaded in Products details
    And Assert there are month categories in transactions list in Products details
    And Assert transaction dates are ordered correctly
    And Scroll element by contains text "Transactions" up
    And Assert element by xPath "//h3[contains(@class, 'heading-5')]" is displayed
#    And Assert element by contains class "heading-5 ng-star-inserted" is displayed
    And Assert list of elements containing class "category-icon" are displayed
    And Assert list of elements containing class "medium tw-flex" are displayed
    And Assert list of elements containing class "caption medium tw-text" are displayed
    And Assert list of elements containing class "5 tw-flex tw-justify" are displayed

    Examples:
      | rowindex |
      |        1 |


  @Credit_Cards_Transactions_Search_Option_[WEB]
  Scenario Outline: Credit_Cards_Transactions_Search_Option_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by contains text "Balance"
    And Click on tab "My Products" from main sidebar
    And Wait for first product to load

    When Click on element by containing text from Excel "<rowindex>" columnName "credit_card_2_number"
    And Wait for first transaction in Product details
    And Remember number of transactions in product details under key "keyAmountOfTransaction"

    # unos jednog slova
    And Enter text "Q" into input field
    And Wait for "1" seconds
    And Wait for first transaction in Product details
    And Assert number of transaction in product details is equal to amount from key "keyAmountOfTransaction"
    And Click on element by containing class "icon-close"
    And Wait for "1" seconds

    # unos nasumicnog teksta
    And Enter text "QZQWETYUIXZX" into input field
    And Wait for element by contains text "No transactions found"
    And Click on element by containing class "icon-close"
    And Wait for "1" seconds

     # unos validne vrednost
    Then Enter text "INTERNAL" into input field
    And Wait for "1" seconds
    And Wait for first transaction in Product details
    And Assert transactions in Product details have Purpose "INTERNAL TRANSFER"

    Examples:
      | rowindex |
      |        1 |


  @Credit_Cards_Transactions_Filter_By_Date_Predefined_Date_Range_[WEB]
  Scenario Outline: Credit_Cards_Transactions_Filter_By_Date_Predefined_Date_Range_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by contains text "Balance"
    And Click on tab "My Products" from main sidebar
    And Wait for first product to load

    When Click on element by containing text from Excel "<rowindex>" columnName "credit_card_2_number"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert Transactions tab is selected by default
    And Assert element by contains text "Statements"
    And Assert element by contains text "Details"
    And Assert element by contains text "Download transaction list"
    And Assert element by contains class "icon-download"
    And Assert element by tag "input" and type "search"
    And Click on element by containing text "Filters"
    And Wait for element by contains text "Last 7"
    And Click on button with tag "i" containing class "icon-calendar-today"
    And Assert window behind Date filter popup is blurred
    And Assert Select date title in Date filter
#    And Assert three showed months are correctly displayed
    And Click on element by containing text "Cancel"
    And Assert element by contains text "Last 7 days"
    And Assert element by contains text "This month"
    And Assert element by contains text "Last month"

    Then Click on element by containing text "Last 7 days"
    And Assert from to dates are in last 7 days
    And Click on element by containing text "Confirm"
    And Wait for "1" seconds
    And Wait for first transaction in Product details or No transactions found message
    And Assert transactions dates are from last seven days if exist

    And Click on element by containing text "This month"
    And Assert date range in Date filter are in "current month"
    And Click on element by containing text "Confirm"
    And Wait for "1" seconds
    And Wait for first transaction in Product details or No transactions found message
    And Assert transactions dates are from current month if exist

    And Click on element by containing text "Last month"
    And Assert date range in Date filter are in "previous month"
    And Click on element by containing text "Confirm"
    And Wait for "1" seconds
    And Wait for first transaction in Product details or No transactions found message
    And Assert transactions dates are from previous month if exist

    Examples:
      | rowindex |
      |        1 |


  @Installments_Cards_List_No_Installments_[WEB]
  Scenario Outline: Installments_Cards_List_No_Installments_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by contains text "Balance"
    And Click on tab "My Products" from main sidebar
    And Wait for first product to load

    When Click on element by containing text from Excel "<rowindex>" columnName "installment_card_number"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "installment_card_name"
    And Assert tabs in Product details are displayed correctly for Installments Cards
    And Assert Transactions tab is selected by default
    And Click on element by containing text "Installments"
    And Wait for element by tag "nlb-selected-product-installments-filters"

    Then Assert element by contains text "There are no installments to show"
    And Click on element by containing text "Filter by"
    And Assert Calendar filter is shown
    And Assert element by contains text "Status"
    And Assert element by contains text "Pending"
    And Assert element by contains text "Booked"
    And Assert element by contains text "Canceled"

    Examples:
      | rowindex |
      |        1 |