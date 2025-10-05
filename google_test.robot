
*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}        https://practicetestautomation.com/practice-test-login/    
${USERNAME}   student
${PASSWORD}   Password123

*** Test Cases ***
Valid Login Test
    Open Browser    ${URL}    edge
    Input Text      id:username    ${USERNAME}
    Input Text      id:password    ${PASSWORD}
    Click Button    id:submit
    Wait Until Page Contains    Logged In Successfully
    Capture Page Screenshot
    Close Browser

Invalid Login Test
    Open Browser    ${URL}    firefox
    Input Text      id:username    wronguser
    Input Text      id:password    wrongpass
    Click Button    id:submit
    Wait Until Page Contains    Your username is invalid!
    Capture Page Screenshot
    Close Browser

    