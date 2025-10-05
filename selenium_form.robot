*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}          https://www.seleniumeasy.com/test/basic-first-form-demo.html
${SINGLE_MSG}   Hello Robot Framework!
${NUM1}         12
${NUM2}         30

*** Test Cases ***
Simple Form Demo Test
    [Documentation]    Enter message, sum numbers, and validate output
    Open Browser    ${URL}    chrome
    Maximize Browser Window

    # Close popup if it appears
    Run Keyword And Ignore Error    Click Element    id=at-cv-lightbox-close

    # Single Input Field
    Wait Until Element Is Visible    id=user-message    10s
    Input Text    id=user-message    ${SINGLE_MSG}
    Click Button    xpath=//button[text()='Show Message']
    Wait Until Element Is Visible    id=display
    ${OUTPUT}=    Get Text    id=display
    Should Be Equal    ${OUTPUT}    ${SINGLE_MSG}
    Capture Page Screenshot

    # Two Input Fields
    Input Text    id=sum1    ${NUM1}
    Input Text    id=sum2    ${NUM2}
    Click Button    xpath=//button[text()='Get Total']
    ${SUM}=    Get Text    id=displayvalue
    ${EXPECTED}=    Evaluate    ${NUM1} + ${NUM2}
    Should Be Equal As Numbers    ${SUM}    ${EXPECTED}
    Capture Page Screenshot

    Close Browser
