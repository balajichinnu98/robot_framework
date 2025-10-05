*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}          http://automationpractice.com/index.php
${EMAIL}        testuser@example.com
${PASSWORD}     Password123
${FIRST_NAME}   John
${LAST_NAME}    Doe
${ADDRESS}      123 Main St
${CITY}         Anytown
${STATE}        California
${ZIP}          12345
${COUNTRY}      United States
${MOBILE}       9876543210

*** Test Cases ***
Complete Purchase Flow
    [Documentation]    Automate the entire purchase process
    Open Browser    ${URL}    chrome
    Maximize Browser Window
    Wait Until Element Is Visible    class=login    10s
    Click Element    class=login

    # Login
    Wait Until Element Is Visible    id=email    10s
    Input Text    id=email    ${EMAIL}
    Input Text    id=passwd   ${PASSWORD}
    Click Button    id=SubmitLogin
    Wait Until Page Contains    MY ACCOUNT
    Capture Page Screenshot

    # Browse Products
    Click Element    link=Women
    Wait Until Element Is Visible    xpath=//a[@title='T-shirts']    10s
    Click Element    xpath=//a[@title='T-shirts']
    Wait Until Element Is Visible    xpath=//a[@title='Faded Short Sleeve T-shirts']    10s
    Click Element    xpath=//a[@title='Faded Short Sleeve T-shirts']
    Capture Page Screenshot

    # Add to Cart
    Wait Until Element Is Visible    id=add_to_cart    10s
    Click Button    id=add_to_cart
    Wait Until Element Is Visible    xpath=//a[@title='Proceed to checkout']    10s
    Click Element    xpath=//a[@title='Proceed to checkout']
    Capture Page Screenshot

    # Proceed to Checkout
    Wait Until Element Is Visible    name=processAddress    10s
    Click Button    name=processAddress
    Wait Until Element Is Visible    id=cgv    10s
    Click Element    id=cgv
    Click Button    name=processCarrier
    Wait Until Element Is Visible    class=bankwire    10s
    Click Element    class=bankwire
    Wait Until Element Is Visible    xpath=//button[@type='submit']    10s
    Click Button    xpath=//button[@type='submit']

    # Confirm Order
    Wait Until Page Contains    Your order on My Store is complete.
    Capture Page Screenshot

    Close Browser
