*** Settings ***
Documentation    Recursos comuns para testes
Library          SeleniumLibrary
Library          DateTime
Library          Collections
Library          String

*** Variables ***
# URLs
${LOGIN_URL}         https://www.saucedemo.com/
${HOME_URL}          https://www.saucedemo.com/inventory.html

# Credenciais
${VALID_USERNAME}    standard_user
${VALID_PASSWORD}    secret_sauce

# Seletores
${USERNAME_FIELD}    id=user-name
${PASSWORD_FIELD}    id=password
${LOGIN_BUTTON}      id=login-button
${ERROR_MESSAGE}     css=[data-test="error"]

# Textos
${SUCCESS_TEXT}      Products

# ConfiguraÃ§Ãµes
${BROWSER}           Chrome
${TIMEOUT}           10s

*** Keywords ***
Setup Test Environment
    [Documentation]    Configurar ambiente de teste
    ${chrome_options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${chrome_options}    add_argument    --no-sandbox
    Call Method    ${chrome_options}    add_argument    --disable-dev-shm-usage
    Call Method    ${chrome_options}    add_argument    --disable-web-security
    ${exclude_switches}=    Create List    enable-automation
    Call Method    ${chrome_options}    add_experimental_option    excludeSwitches    ${exclude_switches}
    Call Method    ${chrome_options}    add_experimental_option    useAutomationExtension    ${False}
    Create Webdriver    Chrome    options=${chrome_options}
    Set Window Size    1920    1080
    Set Selenium Timeout    ${TIMEOUT}

Teardown Test Environment
    [Documentation]    Limpar ambiente apÃ³s teste
    Close All Browsers

Take Screenshot On Failure
    [Documentation]    Capturar screenshot em caso de falha
    ${timestamp}=    Get Current Date    result_format=%Y%m%d_%H%M%S
    ${screenshot_name}=    Set Variable    failure_${timestamp}.png
    Capture Page Screenshot    results/${screenshot_name}
    Log    Screenshot salvo: ${screenshot_name}
