*** Settings ***
Library    SeleniumLibrary
Variables    variables.py

*** Keywords ***

Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Login To Application
    Input Text        id:username    ${USERNAME}
    Input Password    id:password    ${PASSWORD}
    Click Button      xpath=//button[@type='submit']

Verify Successful Login
    Wait Until Element Is Visible    xpath=//button[contains(text(),'Log out')]    10s
    Element Should Be Visible        xpath=//button[contains(text(),'Log out')]

Logout From Application
    Click Button    xpath=//button[contains(text(),'Log out')]

Close Browser Session
    Close Browser