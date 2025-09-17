*** Settings ***
Documentation    Testes BDD para login
Resource         ../step_definitions/login_steps.robot
Suite Setup      Setup Test Environment
Suite Teardown   Teardown Test Environment

*** Test Cases ***
Login com sucesso
    [Documentation]    Teste de login com credenciais vÃ¡lidas
    [Tags]    smoke
    Given que estou na pÃ¡gina de login
    When eu faÃ§o login com credenciais vÃ¡lidas
    Then devo ser redirecionado para a pÃ¡gina principal

Login com credenciais invÃ¡lidas
    [Documentation]    Teste de login com credenciais invÃ¡lidas
    [Tags]    negative
    Given que estou na pÃ¡gina de login
    When eu faÃ§o login com credenciais invÃ¡lidas
    Then devo ver uma mensagem de erro
