*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}          https://blazedemo.com/
${FROM}         Paris
${TO}           Buenos Aires
${NAME}         John Doe
${ADDRESS}      123 Main St
${CITY}         Anytown
${STATE}        CA
${ZIP}          12345
${CARD_TYPE}    Visa
${CARD_NUMBER}  12345
${EXP_MONTH}    12
${EXP_YEAR}     2025
${CARD_NAME}    John


*** Test Cases ***
Book Flight Successfully
    Open Browser    ${URL}    chrome
    Maximize Browser Window
    Select From List By Value    name=fromPort    ${FROM}
    Select From List By Value    name=toPort      ${TO}
    Click Button    xpath=//input[@value='Find Flights']
    Wait Until Element Is Visible    xpath=//input[@value='Choose This Flight']
    Click Button    xpath=//input[@value='Choose This Flight']
    Wait Until Element Is Visible    id=inputName   5s
    Input Text    id=inputName    ${NAME}
    Input Text    id=address    ${ADDRESS}
    Input Text    id=city    ${CITY}
    Input Text    id=state    ${STATE}
    Execute JavaScript    window.scrollBy(0, 1000)
    Input Text    id=zipCode    ${ZIP}
    Wait Until Element Is Visible    id=cardType    5s
    Select From List By Label    id=cardType    ${CARD_TYPE}
    Input Text    id=creditCardNumber    ${CARD_NUMBER}
    Input Text    id=creditCardMonth    ${EXP_MONTH}
    Input Text    id=creditCardYear    ${EXP_YEAR}
    Input Text    id=nameOnCard    ${CARD_NAME}
    Click Button    xpath=//input[@value='Purchase Flight']
    Wait Until Element Is Visible    xpath=//h1[contains(text(),'Thank you for your purchase today!')]
    Capture Page Screenshot
    Close Browser


Book Flight Successfully - Edge
    Open Browser    ${URL}    edge
    Maximize Browser Window
    Select From List By Value    name=fromPort    ${FROM}
    Select From List By Value    name=toPort      ${TO}
    Click Button    xpath=//input[@value='Find Flights']
    Wait Until Element Is Visible    xpath=//input[@value='Choose This Flight']
    Click Button    xpath=//input[@value='Choose This Flight']
    Wait Until Element Is Visible    id=inputName   5s
    Input Text    id=inputName    ${NAME}
    Input Text    id=address    ${ADDRESS}
    Input Text    id=city    ${CITY}
    Input Text    id=state    ${STATE}
    Execute JavaScript    window.scrollBy(0, 1000)
    Input Text    id=zipCode    ${ZIP}
    Wait Until Element Is Visible    id=cardType    5s
    Select From List By Label    id=cardType    ${CARD_TYPE}
    Input Text    id=creditCardNumber    ${CARD_NUMBER}
    Input Text    id=creditCardMonth    ${EXP_MONTH}
    Input Text    id=creditCardYear    ${EXP_YEAR}
    Input Text    id=nameOnCard    ${CARD_NAME}
    Click Button    xpath=//input[@value='Purchase Flight']
    Wait Until Element Is Visible    xpath=//h1[contains(text(),'Thank you for your purchase today!')]
    Capture Page Screenshot
    Close Browser


Book Flight Successfully - Firefox
    Open Browser    ${URL}    firefox
    Maximize Browser Window
    Select From List By Value    name=fromPort    ${FROM}
    Select From List By Value    name=toPort      ${TO}
    Click Button    xpath=//input[@value='Find Flights']
    Wait Until Element Is Visible    xpath=//input[@value='Choose This Flight']
    Click Button    xpath=//input[@value='Choose This Flight']
    Wait Until Element Is Visible    id=inputName   5s
    Input Text    id=inputName    ${NAME}
    Input Text    id=address    ${ADDRESS}
    Input Text    id=city    ${CITY}
    Input Text    id=state    ${STATE}
    Execute JavaScript    window.scrollBy(0, 1000)
    Input Text    id=zipCode    ${ZIP}
    Wait Until Element Is Visible    id=cardType    5s
    Select From List By Label    id=cardType    ${CARD_TYPE}
    Input Text    id=creditCardNumber    ${CARD_NUMBER}
    Input Text    id=creditCardMonth    ${EXP_MONTH}
    Input Text    id=creditCardYear    ${EXP_YEAR}
    Input Text    id=nameOnCard    ${CARD_NAME}
    Click Button    xpath=//input[@value='Purchase Flight']
    Wait Until Element Is Visible    xpath=//h1[contains(text(),'Thank you for your purchase today!')]
    Capture Page Screenshot
    Close Browser