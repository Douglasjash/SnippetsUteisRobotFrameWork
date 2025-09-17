*** Settings ***
Documentation    Keywords web para testes
Resource         ../resources/common.resource
Library          DateTime
Library          Collections
Library          String

*** Keywords ***
Setup Web Test
    [Documentation]    Setup para testes web
    Setup Test Environment

Teardown Web Test
    [Documentation]    Teardown para testes web
    Teardown Test Environment

Login With Valid User
    [Documentation]    Fazer login com usuÃ¡rio vÃ¡lido
    Open Browser    ${LOGIN_URL}    ${BROWSER}
    Maximize Browser Window
    Input Text    ${USERNAME_FIELD}    ${VALID_USERNAME}
    Input Text    ${PASSWORD_FIELD}    ${VALID_PASSWORD}
    Click Button    ${LOGIN_BUTTON}
    Wait Until Location Is    ${HOME_URL}

Verify Login Success
    [Documentation]    Verificar se login foi bem-sucedido
    Location Should Be    ${HOME_URL}
    Page Should Contain    ${SUCCESS_TEXT}

Verify Login Error
    [Arguments]    ${expected_error}
    [Documentation]    Verificar mensagem de erro no login
    Wait Until Element Is Visible    ${ERROR_MESSAGE}
    Element Text Should Be    ${ERROR_MESSAGE}    ${expected_error}
