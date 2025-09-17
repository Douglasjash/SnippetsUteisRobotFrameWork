*** Settings ***
Documentation    Step definitions para login
Resource         ../resources/common.resource

*** Keywords ***
que estou na pÃ¡gina de login
    [Documentation]    Navegar para pÃ¡gina de login
    Open Browser    ${LOGIN_URL}    ${BROWSER}
    Maximize Browser Window

eu faÃ§o login com credenciais vÃ¡lidas
    [Documentation]    Fazer login com usuÃ¡rio vÃ¡lido
    Input Text    ${USERNAME_FIELD}    ${VALID_USERNAME}
    Input Text    ${PASSWORD_FIELD}    ${VALID_PASSWORD}
    Click Button    ${LOGIN_BUTTON}

devo ser redirecionado para a pÃ¡gina principal
    [Documentation]    Verificar redirecionamento
    Wait Until Location Is    ${HOME_URL}
    Page Should Contain    ${SUCCESS_TEXT}

eu faÃ§o login com credenciais invÃ¡lidas
    [Documentation]    Fazer login com credenciais invÃ¡lidas
    Input Text    ${USERNAME_FIELD}    invalid_user
    Input Text    ${PASSWORD_FIELD}    invalid_pass
    Click Button    ${LOGIN_BUTTON}

devo ver uma mensagem de erro
    [Documentation]    Verificar mensagem de erro
    Wait Until Element Is Visible    ${ERROR_MESSAGE}
    Element Should Be Visible    ${ERROR_MESSAGE}
