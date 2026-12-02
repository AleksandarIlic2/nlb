Feature: Current_Domestic_Accounts

  @Current_Domestic_Accounts-Transactions-Download_option_[WEB]
  Scenario Outline: Current_Domestic_Accounts-Transactions-Download_option_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Balance"
    And Assert that products in my products have loaded
    And Assert element by class "button-bold"

    When Click on element by containing text from Excel "<rowindex>" columnName "current_account_1_bban"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert available balance and current balance in header
    And Assert Product IBAN in Product details is from Excel "<rowindex>" columnName "current_account_1_bban"
    And Assert order of tabs in tablist "domestic"
    And Assert element by contains text "Download transaction list"
    And Assert element by contains class "icon-download"
    And Assert element by tag "input" and type "search"
    And Assert element by text "Search "
    And Assert element by text " Filters"
    And Click on element by text " Filters"
    And Assert date picker "domestic"

    #filter by amount
    And Enter "10" to Amount filter "From"
    And Enter "12" to Amount filter "To"
    And Click on NLB button "Confirm"
    And Wait for first transaction in Product details
    And Assert transaction amounts after filter are between 10 and 12

    #filter by type
    And Select transaction type "Outgoing transactions" in Advanced filters
    And Click on NLB button "Confirm"
    And Wait for first transaction in Product details
    And Assert there are only Outgoing transactions in transactions list

#    And Assert there are only "Outgoing transactions" transactions in transactions list
    Then Remember data for transactions "Outgoing transactions"
      # and clicks on the Download in Excel option
    And Click on normalized text "Download transaction list"
#    And Assert Download transactions options are "EXCEL" and "CSV"
    And Assert Download transactions options are "Products_Common_Transactions_Download_Excel_Action" and "Products_Common_Transactions_Download_CSV_Action"
#    And Scroll element by contains text "CSV" into bottom view
    And Scroll element by contains text "Products_Common_Transactions_Download_CSV_Action" into bottom view
#    And Click on element by containing text "EXCEL"
    And Click on element by containing text "Products_Common_Transactions_Download_Excel_Action"
    And Wait for "5" seconds
    And Assert document with name "Transactions.xlsx" is downloaded
    And Assert xlsx values are correct
       # and clicks on the Download in CSV option
    And Click on normalized text "Download transaction list"
#    And Assert Download transactions options are "EXCEL" and "CSV"
    And Assert Download transactions options are "Products_Common_Transactions_Download_Excel_Action" and "Products_Common_Transactions_Download_CSV_Action"
#    And Click on element by containing text "CSV"
    And Click on element by containing text "Products_Common_Transactions_Download_CSV_Action"
    And Wait for "5" seconds
    And Assert document with name "Transactions.csv" is downloaded
    And Assert csv values are correct

    Examples:
      | rowindex |
      |        1 |


  @Current_Domestic_Account-Transactions-Filter_By_Type_[WEB]
  Scenario Outline: Current_Domestic_Account-Transactions-Filter_By_Type_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert that products in my products have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "current_account_2_bban"
    And Wait for element by tag "nlb-product-detail-header"
#    And Assert Product name in Product details is from Excel "<rowindex>" columnName "current_account_2_name"
    And Scroll to element by tag "nlb-selected-product-transactions-filters"
    And Assert there are both incoming and outgoing transactions
    And Click on element by aria label "Open or close filters"

    #Incoming
    And Assert Advanced filters Transaction type title
    And Assert Advanced filters Transaction types are correct
    And Assert Advanced filters Amount range title
    And Assert Advanced filters Amount range fields for Domestic accounts are correct displayed
    And Assert NLB button "Clear filters"
    And Assert NLB button "Confirm"
    And Assert All is selected in Transaction type by default
    And Select transaction type "Incoming transactions" in Advanced filters
    And Assert Incoming transactions is selected in Transaction type
    And Click on NLB button "Confirm"
    And Wait for first transaction in Product details

#    And Assert that tag for filter is "Incoming transactions" and has close icon
    And Assert there are only Incoming transactions in transactions list
    And Click on element by containing text "Clear filters"
    And Wait for first transaction in Product details
    And Assert there are both incoming and outgoing transactions

    #Outgoing
    And Scroll to element by tag "nlb-selected-product-transactions-filters"
    And Click on element by aria label "Open or close filters"
#    And Wait for Advanced filters form
    And Assert All is selected in Transaction type by default
    And Select transaction type "Outgoing transactions" in Advanced filters
    And Assert Outgoing transactions is selected in Transaction type
    And Click on NLB button "Confirm"
    And Wait for first transaction in Product details

#    And Assert that tag for filter is "Outgoing transactions" and has close icon
    Then Assert there are only Outgoing transactions in transactions list
    And Click on element by containing text "Clear filters"
    And Wait for first transaction in Product details
    And Assert there are both incoming and outgoing transactions

    Examples:
      | rowindex |
      |        2 |


  @Current_Domestic_Accounts-Transactions-Filter_By_Date-Predefined_Date_Range_[WEB]
  Scenario Outline: Current_Domestic_Accounts-Transactions-Filter_By_Date-Predefined_Date_Range_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert that products in my products have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "current_account_1_bban"
    And Wait for element by tag "nlb-product-detail-header"
    #Then Assert Product name in Product details is from Excel "<rowindex>" columnName "personal_account_name3"
    And Scroll to element by tag "nlb-selected-product-transactions-filters"
    And Assert order of tabs in tablist "domestic"

    And Assert element by text " Download transaction list "
    And Assert element by contains class "icon-download"
    And Assert element by tag "input" and type "search"
    And Assert element by text "Search "
    And Assert element by text " Filters"
    And Click on element by text " Filters"
    And Assert date picker "domestic"

    And Click on button with tag "i" containing class "icon-calendar-today"
    And Assert window behind Date filter popup is blurred
    And Assert Select date title in Date filter
#    And Assert three showed months are correctly displayed
    And Click on element by containing text "Cancel"
    And Assert element by contains text "Last 7 days"
    And Assert element by contains text "This month"
    And Assert element by contains text "Last month"
    And Remember text from element with attribute "class" containing value "w-items-center tw-text-gray-400 xs:subhead" and index "1" under key "keyDateOfFirstTransaction"

    And Click on element by containing text "Last 7 days"
    And Assert from to dates are in last 7 days
    And Click on element by containing text "Confirm"
    And Wait for "1" seconds
    And Wait for first transaction in Product details
    And Assert transactions dates are from last seven days

    And Click on element by containing text "This month"
    And Assert date range in Date filter are in "current month"
    And Click on element by containing text "Confirm"
    And Wait for "1" seconds
    And Wait for first transaction in Product details
    And Assert transactions dates are from current month

    Then Click on element by containing text "Last month"
    And Assert date range in Date filter are in "previous month"
    And Click on element by containing text "Confirm"
    And Wait for "1" seconds
    And Wait for first transaction in Product details
    And Assert transactions dates are from previous month
    
    And Click on element by containing text "Clear filters"
    And Wait for "1" seconds
    And Wait for first transaction in Product details
    And Assert text under key "keyDateOfFirstTransaction" is displayed

    Examples:
      | rowindex |
      |        1 |


  @Current_Domestic_Accounts-Multiple-Filter_Invalid_[WEB]
  Scenario Outline: Current_Domestic_Accounts-Multiple-Filter_Invalid_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert that products in my products have loaded

    When Assert element by class "button-bold" and contains text "Edit list"
    And Click on element by containing text from Excel "<rowindex>" columnName "current_account_2_bban"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "current_account_2_name"
    And Assert element by contains text from excel "<rowindex>" columnName "current_account_2_bban" is displayed

    And Assert Transactions tab is selected by default
    And Click on element by containing text "Filters"

    And Click on calendar icon with index "1"
    And Select date in From label to be "15.09.2026"
    And Click on calendar icon with index "2"
    And Check if date "12.09.2026" is not enabled
    And Check if date "05.09.2026" is not enabled
    And Assert element by aria label "Previous month" is not enabled
    And Click on element by containing text "Cancel"

    Then Enter "10000" to Amount filter "From"
    And Enter "5000" to Amount filter "To"
#    And Assert element by contains text "From amount must be smaller than To amount"
    And Assert element by contains text "ValidationError"

    Examples:
      | rowindex |
      |        1 |


  @Current_Domestic_Accounts-Transactions_List_[WEB]
  Scenario Outline: Current_Domestic_Accounts-Transactions_List_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Assert that products in my products have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "current_account_2_bban"
#    And Assert Product name in Product details is from Excel "<rowindex>" columnName "current_account_2_name"
    And Assert Product BBAN in Product details is from Excel "<rowindex>" columnName "current_account_2_bban"
    And Assert element by contains text "Transactions"
    #TO DO: Assertovanje Card Settings-a ili elementa koji treba da bude umesto njega
    And Assert element by contains text "Statements"
    And Assert element by contains text "Details"
    And Assert element by text " Filters"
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
    And Assert element by text " Confirm "
    And Assert element by text " Clear filters "
    And Assert element by text " Download transaction list "

    And Scroll to first transaction in Products details
    And Assert there are 30 transactions loaded in Products details
    And Scroll dynamic page down 1 times
    And Assert there are more than 30 transactions loaded in Products details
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

  @Current_Domestic_Accounts-Details-Financial_Details_[WEB]
  Scenario Outline: Current_Domestic_Accounts-Details-Financial_Details_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert that products in my products have loaded

    When Assert element by class "button-bold" and contains text "Edit list"
    And Click on element by containing text from Excel "<rowindex>" columnName "current_account_2_bban"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert order of tabs in tablist "domestic"
    And Assert element by text " Download transaction list "
    And Assert element by contains class "icon-download"
    And Assert element by tag "input" and type "search"
    And Assert element by text "Search "
    And Assert element by text " Filters"
    And Click on element by text " Filters"
    And Assert date picker "domestic"

    Then Click on tab "Details" from tablist
    And Wait for product details to load
    And Assert order of sections in tabpanel
    And Assert Overdraft is displayed correctly in Financial details for Current account
    And Assert Overdraft expiration date is displayed correctly in Financial details for Current accounts
    And Assert Overdraft interest rate is displayed correctly in Financial details for Current account
    And Assert Unauthorized overdraft Interest rate is displayed correctly in Financial details for Current account

    Examples:
      | rowindex |
      |        1 |


  @Current_Domestic_Accounts-Details-Account_Details_[WEB]
  Scenario Outline: Current_Domestic_Accounts-Details-Account_Details_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert that products in my products have loaded

    When Assert element by class "button-bold" and contains text "Edit list"
    And Click on element by containing text from Excel "<rowindex>" columnName "current_account_1_bban"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert order of tabs in tablist "domestic"
    And Assert element by text " Download transaction list "
    And Assert element by contains class "icon-download"
    And Assert element by tag "input" and type "search"
    And Assert element by text "Search "
    And Assert element by text " Filters"
    And Click on element by text " Filters"
    And Assert date picker "domestic"

    Then Click on tab "Details" from tablist
    And Wait for product details to load
    And Assert Account type is displayed correctly in Account details for Current account
#    And Assert Account owner in Account details is from Excel "<rowindex>" columnName "account_details_owner2"
    And Assert Account number in Account details is from Excel "<rowindex>" columnName "current_account_1_bban"
    And Click on element by tag "i" contains class "icon-copy"
#    And Assert content in clipboard is equal to showed Account type, owner and number

    Examples:
      | rowindex |
      |        1 |


  @Current_Domestic_Accounts-Header-Display_[WEB]
  Scenario Outline: Current_Domestic_Accounts-Header-Display_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert that products in my products have loaded

    When Wait for element by class "button-bold"
    And Assert element by class "button-bold"
    And Click on element by containing text from Excel "<rowindex>" columnName "current_account_2_bban"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert tabs in Product details are displayed correctly for Current Domestic Accounts
    And Assert Product IBAN in Product details is from Excel "<rowindex>" columnName "current_account_2_bban"
    And Assert Product icon in Product details is displayed and has icon contains src "CurrentAccount-Icon"
    And Assert available balance and current balance in header

    Then Click on tab "Details" from tablist
    And Wait for product details to load
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "current_account_2_name"
    And Assert Product IBAN in Product details is from Excel "<rowindex>" columnName "current_account_2_bban"
    And Assert Product icon in Product details is displayed and has icon contains src "CurrentAccount-Icon"
    And Assert available balance and current balance in header

    Examples:
      | rowindex |
      |        1 |


  @Current_Domestic_Accounts-Transactions_List_No_Transactions_[WEB]
  Scenario Outline: Current_Domestic_Accounts-Transactions_List_No_Transactions_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Assert that products in my products have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "current_account_1_bban"
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "current_account_1_name"
    And Assert Product BBAN in Product details is from Excel "<rowindex>" columnName "current_account_1_bban"
    #TODO: Izbaciti korak ispod kada ne bude pop upa koji iskace sa greskom (desava se kada se klikne na racun bez transakcije)
    And Click on element by text " OK " if exists

    Then Assert element by contains text "No transactions found"

    Examples:
      | rowindex |
      |        3 |


  @Current_Domestic_Accounts-Transactions_Filter_By_Date-Date_Picker_[WEB]
  Scenario Outline: Current_Domestic_Accounts-Transactions_Filter_By_Date-Date_Picker_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Assert that products in my products have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "current_account_2_bban"
    And Assert Product BBAN in Product details is from Excel "<rowindex>" columnName "current_account_2_bban"
    And Assert element by contains text "Transactions"
    #TO DO: Assertovanje Card Settings-a ili elementa koji treba da bude umesto njega
    And Assert element by contains text "Statements"
    And Assert element by contains text "Details"
    And Assert element by text " Filters"
    And Click on element by containing text "Filters"
    And Scroll element by contains text "Details" into view

    #Assertovanje Tipa transakcije
    And Assert element by contains text "All"
    And Assert element by contains text "Incoming transactions"
    And Assert element by contains text "Outgoing transactions"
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

    And Select date in From label to be "06.08.2026"
    And Select date in To label to be "23.10.2026"
    And Click on element by containing text "Confirm"
#    And Scroll element by contains text "end of the list" into view
    And Assert transaction dates are between "06.08.2026" and "23.10.2026"
    And Scroll element by contains text "Clear filters" into view
    And Click on element by containing text "Clear filters"

    Examples:
      | rowindex |
      |        1 |


  @Current_Domestic_Accounts-Transactions-Filter_By_Amount_[WEB]
  Scenario Outline: Current_Domestic_Accounts-Transactions-Filter_By_Amount_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert that products in my products have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "current_account_2_bban"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "current_account_2_name"
    And Scroll to element by tag "nlb-selected-product-transactions-filters"
    And Assert there are both incoming and outgoing transactions
    And Click on element by aria label "Open or close filters"

    Then Assert Advanced filters Transaction type title
    And Assert Advanced filters Transaction types are correct
    And Assert Advanced filters Amount range title
    And Assert Advanced filters Amount range fields for Domestic accounts are correct displayed
    And Assert NLB button "Clear filters"
    And Assert NLB button "Confirm"
    And Assert Amount input fields have "RSD" currency
    And Assert All is selected in Transaction type by default
    And Enter "15,00" to Amount filter "From"
    And Enter "550,00" to Amount filter "To"
    And Assert Amount filter field "From" has value "15,00"
    And Assert Amount filter field "To" has value "550,00"
    And Click on NLB button "Confirm"
    And Wait for first transaction in Product details
    And Assert transaction amounts after filter are between 15 and 550
    And Click on NLB button "Clear filters"
    And Wait for first transaction in Product details
    And Assert that transaction amounts after filter disabling are not only between 15 and 550

    Examples:
      | rowindex |
      |        2 |


  @Current_Domestic_Accounts-Transactions-Filter_By_Amount_Invalid_[WEB]
  Scenario Outline: Current_Domestic_Accounts-Transactions-Filter_By_Amount_Invalid_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Assert that products in my products have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "current_account_2_bban"
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "current_account_2_name"
    And Assert Product BBAN in Product details is from Excel "<rowindex>" columnName "current_account_2_bban"
    And Click on element by containing text "Filters"
    And Enter "100" to Amount filter "From"
    And Enter "50" to Amount filter "To"
    And Click on NLB button "Confirm"

#    Then Assert NLB Validation error "From amount must be smaller than To amount."
    And Assert element by tag "div" has text "No transactions found"
    Then Assert element by contains text "ValidationError"

    Examples:
      | rowindex |
      |        1 |


  @Current_Domestic_Accounts-Transactions_Filter-Invalid_[WEB]
  Scenario Outline: Current_Domestic_Accounts-Transactions_Filter-Invalid_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert that products in my products have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "current_account_2_bban"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "current_account_2_name"
    And Scroll to element by tag "nlb-selected-product-transactions-filters"
    And Assert there are both incoming and outgoing transactions
    And Click on element by aria label "Open or close filters"

    Then Assert Advanced filters Transaction type title
    And Assert Advanced filters Transaction types are correct
    And Assert Advanced filters Amount range title
    And Assert Advanced filters Amount range fields for Domestic accounts are correct displayed
    And Assert NLB button "Clear filters"
    And Assert NLB button "Confirm"
    #Otvaranje kalendara
    And Click on calendar icon with index "1"
    And Assert window behind Date filter popup is blurred
    And Assert Select date title in Date filter

    And Select date in From label to be "27.08.2026"
    And Click on calendar icon with index "2"
    And Assert contains aria label button "Previous month" is not clickable
    And Assert date "11.08.2026" is not clickable

    Examples:
      | rowindex |
      |        2 |

  @Current_Domestic_Accounts-Transactions-Search_[WEB]
  Scenario Outline: Current_Domestic_Accounts-Transactions-Search_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by contains text "Balance"
    And Click on tab "My Products" from main sidebar
    And Wait for first product to load

    When Click on element by containing text from Excel "<rowindex>" columnName "current_account_2_bban"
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
    Then Enter text "trans" into input field
    And Wait for "1" seconds
    And Wait for first transaction in Product details
    And Assert transactions in Product details have Purpose "trans"

    Examples:
      | rowindex |
      |        1 |


  @Current_Accounts_RSD-Statements-Download_[WEB]
  Scenario Outline: Current_Accounts_RSD-Statements-Download_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert that products in my products have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "current_account_2_bban"
    And Wait for element by tag "nlb-product-detail-header"
#    And Assert Product name in Product details is from Excel "<rowindex>" columnName "current_account_2_name"
    And Assert Product BBAN in Product details is from Excel "<rowindex>" columnName "current_account_2_bban"
    And Assert tabs in Product details are displayed correctly for Current Domestic Accounts
    And Select "Statements" tab in Products details
    And Assert "Statements" tab in Products details is selected
    And Scroll to element by xPath "//a[contains(text(), 'Transactions')]" and scroll 1 more screen
    And Wait for element by contains text "year"
    And Assert either element with xPath "//nlb-selected-product-statements//nlb-empty-list//div[text() = 'There are no statements for the selected year.']/preceding-sibling::div/img[@alt='Empty list']" or element with xpath "(//nlb-statement-item)[1]" is displayed
    And Assert Statements filter label is "Filter by year"
    And Assert Statements filter has year "2026" selected
    And Select year "2023" in Statements filter and assert there are 11 options
    And Assert first statement in Statement list
    And Click download on first statement in Statement list

    Then Assert document with name starting with "Izvod_" and has file type ".pdf" is downloaded
    And Delete last downloaded file

    Examples:
      | rowindex |
      |        5 |


  @Current_Accounts_RSD-Statements-Empty_State_[WEB]
  Scenario Outline: Current_Accounts_RSD-Statements-Empty_State_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert transactions in my product have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "current_account_2_bban"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert Product name in Product details is from Excel "<rowindex>" columnName "current_account_2_name"
    And Assert Product BBAN in Product details is from Excel "<rowindex>" columnName "current_account_2_bban"
    And Assert tabs in Product details are displayed correctly for Current Domestic Accounts
    And Select "Statements" tab in Products details
    And Assert "Statements" tab in Products details is selected
    And Scroll to element by xPath "//a[contains(text(), 'Transactions')]" and scroll 1 more screen
    And Wait for element by contains text "year"
    And Assert either element with xPath "//nlb-selected-product-statements//nlb-empty-list//div[text() = 'There are no statements for the selected year.']/preceding-sibling::div/img[@alt='Empty list']" or element with xpath "(//nlb-statement-item)[1]" is displayed
    And Assert Statements filter label is "Filter by year"
    And Assert Statements filter has year "2026" selected
    And Select year "2017" in Statements filter and assert there are 11 options
    
    Then Assert element by normalized text "There are no statements for the selected year."

    Examples:
      | rowindex |
      |        2 |


  @Current_Accounts_RSD_Statemants_List_[WEB]
  Scenario Outline: Current_Accounts_RSD_Statemants_List_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Pay or transfer"
    And Assert transactions in my product have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "current_account_1_bban"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert Product BBAN in Product details is from Excel "<rowindex>" columnName "current_account_1_bban"
    And Assert tabs in Product details are displayed correctly for Current Domestic Accounts
    And Select "Statements" tab in Products details
    And Assert "Statements" tab in Products details is selected
    And Scroll to element by xPath "//a[contains(text(), 'Transactions')]" and scroll 1 more screen
    And Wait for element by contains text "year"
    And Assert either element with xPath "//nlb-selected-product-statements//nlb-empty-list//div[text() = 'There are no statements for the selected year.']/preceding-sibling::div/img[@alt='Empty list']" or element with xpath "(//nlb-statement-item)[1]" is displayed
    And Assert Statements filter label is "Filter by year"

    And Assert Statements filter has current year selected
    And Select year "2026" in Statements filter and assert there are 11 options
    And Wait for element by contains text "year"
    And Remember number of Statemants in Statemants list under key "keyNumberOfStatements"
    And Assert all dates in statements list is for year "2026" and they are sorted properly
    And Assert elements by attribute "class" contains value "subheadline medium" is displayed in amount from key "keyNumberOfStatements"
    And Assert elements by attribute "class" contains value "nlb-icon icon-statement" is displayed in amount from key "keyNumberOfStatements"
    And Assert elements by attribute "class" contains value "nlb-icon icon-download" is displayed in amount from key "keyNumberOfStatements"

    Then Click download on first statement in Statement list
    And Assert document with name starting with "Izvod_" and has file type ".pdf" is downloaded

    Examples:
      | rowindex |
      |        5 |


  @Current_Domestic_Accounts_Header_Display_[WEB]
  Scenario Outline: Current_Domestic_Accounts_Header_Display_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Balance"
    And Assert transactions in my product have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "current_account_1_bban"
    And Wait for element by tag "nlb-product-detail-header"
    And Assert Product BBAN in Product details is from Excel "<rowindex>" columnName "current_account_1_bban"
    And Assert tabs in Product details are displayed correctly for Current Domestic Accounts
    And Assert available balance and current balance in header
    And Assert element by contains src "CurrentAccount-Icon" is displayed
    
    Then Assert element by contains text "Download transaction list"
    And Assert element by contains text "Filters"
    And Assert element by contains text "Search"
    And Assert tag "input" is displayed
    And Assert transaction is displayed correctly in Products details

    Examples:
      | rowindex |
      |        5 |


  @Current_Domestic_Accounts_Transactions_Details_[WEB]
  Scenario Outline: Current_Domestic_Accounts_Transactions_Details_[WEB]

    Given Open Login page
    And Change language to English
    And Login to the page using user from Excel "<rowindex>" columnName "username"
    And Wait for element by text "Balance"
    And Assert transactions in my product have loaded

    When Click on element by containing text from Excel "<rowindex>" columnName "current_account_1_bban"
    And Wait for first transaction in Product details
    And Wait for "1" seconds
    And Click on down arrow on first transaction do display details

    And Assert element by text "Creditor" has following sibling "dd" with regex "^.+$"
    And Assert element by text "Account number" has following sibling "dd" with regex "^.+$"
    And Assert element by text "Amount" has following sibling "dd" with regex "^\d{1,3}(\.\d{3})*,\d{2}\s*[A-Z]{3}$"
    And Assert element by text "Products_Common_TransactionDetails_BookingDate" has following sibling "dd" with regex "^\d{2}\.\d{2}\.\d{4}$"
    And Assert element by text "Value date" has following sibling "dd" with regex "^\d{2}\.\d{2}\.\d{4}$"
    And Assert element by text "Transaction ID" has following sibling "dd" with regex "^.+$"
#    And Assert element by tag "span" containing text "Send message"
#    And Assert element by tag "div" containing text "Confirmation" is not displayed

#    Then Click on down arrow on first transaction do display details
#    And Assert element by contains text "Value date" is not displayed

    Examples:
      | rowindex |
      |        1 |