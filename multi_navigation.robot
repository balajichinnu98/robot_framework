*** Settings ***
Library    SeleniumLibrary

*** Variables ***

*** Test Cases ***
Open Multiple Websites
    [Documentation]    Open Google, then Amazon, Netflix, BBC News, and Flipkart
    Open Browser    https://www.google.com    chrome
    Maximize Browser Window
    Sleep    2s

    # Navigate to Amazon
    Go To    https://www.amazon.com
    Sleep    2s

    # Navigate to Netflix
    Go To    https://www.netflix.com
    Sleep    2s

    # Navigate to BBC News
    Go To    https://www.bbc.com/news
    Sleep    2s

    # Navigate to Flipkart
    Go To    https://www.flipkart.com
    Sleep    2s

    # Close browser
    Close Browser


Open Multiple Websites
    [Documentation]    Open Google, then Amazon, Netflix, BBC News, and Flipkart
    Open Browser    https://www.google.com    edge
    Maximize Browser Window
    Sleep    2s

    # Navigate to Amazon
    Go To    https://www.amazon.com
    Sleep    2s

    # Navigate to Netflix
    Go To    https://www.netflix.com
    Sleep    2s

    # Navigate to BBC News
    Go To    https://www.bbc.com/news
    Sleep    2s

    # Navigate to Flipkart
    Go To    https://www.flipkart.com
    Sleep    2s

    # Close browser
    Close Browser


Open Multiple Websites
    [Documentation]    Open Google, then Amazon, Netflix, BBC News, and Flipkart
    Open Browser    https://www.google.com    firefox
    Maximize Browser Window
    Sleep    2s

    # Navigate to Amazon
    Go To    https://www.amazon.com
    Sleep    2s

    # Navigate to Netflix
    Go To    https://www.netflix.com
    Sleep    2s

    # Navigate to BBC News
    Go To    https://www.bbc.com/news
    Sleep    2s

    # Navigate to Flipkart
    Go To    https://www.flipkart.com
    Sleep    2s

    # Close browser
    Close Browser
