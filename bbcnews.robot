*** Settings ***
Library           SeleniumLibrary
Suite Setup       Open BBC News
Suite Teardown    Close Browser

*** Variables ***
${BROWSER}        Chrome
${URL}            https://www.bbc.com/news
${SEARCH_TERM}    climate change

*** Test Cases ***
Search And Explore Articles On BBC News
    [Documentation]    Search a topic on BBC and keep exploring related articles.
    
    Search For Topic    ${SEARCH_TERM}
    Click First Result
    Capture Page Screenshot
    Navigate Deeper
    Capture Page Screenshot
    Navigate Deeper
    Capture Page Screenshot

*** Keywords ***
Open BBC News
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element    css:input[placeholder="Search"]

Search For Topic
    Click Element    css:button[data-testid="search-button"]
    Wait Until Page Contains Element    css:input[data-testid="search-input"]   timeout=6s
    Input Text    css:input[data-testid="search-input"]    ${SEARCH_TERM}
    Press Keys    css:input[data-testid="search-input"]    RETURN
    Wait Until Page Contains    ${SEARCH_TERM}    timeout=10s

Click First Result
    Wait Until Element Is Visible    css:a[data-testid="search-result"]
    Click Element    css:a[data-testid="search-result"]
    Wait Until Page Contains Element    css:h1

Navigate Deeper
    ${links}=    Get WebElements    css:article a
    : FOR    ${link}    IN    @{links}
    \    ${href}=    Get Element Attribute    ${link}    hr
