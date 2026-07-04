*** Settings ***
Resource    keywords.robot

Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser Session

*** Test Cases ***
Verify Login Functionality
    Login To Application
    Verify Successful Login
    Logout From Application