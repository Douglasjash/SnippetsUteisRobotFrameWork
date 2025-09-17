# CRIANDO PROJETO WEBTEST SIMPLES - ESTRUTURA MÍNIMA BDD
Write-Host 'Criando projeto WebTest simples - estrutura mínima para BDD...' -ForegroundColor Green
Write-Host 'Estrutura: Robot Framework + BDD + Selenium' -ForegroundColor Cyan

# 1. CRIANDO ESTRUTURA DE PASTAS ESSENCIAL
Write-Host 'Criando estrutura de pastas essencial...' -ForegroundColor Yellow
New-Item -ItemType Directory -Path 'GeneretedWebTest' -Force | Out-Null
New-Item -ItemType Directory -Path 'GeneretedWebTest\features' -Force | Out-Null
New-Item -ItemType Directory -Path 'GeneretedWebTest\step_definitions' -Force | Out-Null
New-Item -ItemType Directory -Path 'GeneretedWebTest\resources' -Force | Out-Null
New-Item -ItemType Directory -Path 'GeneretedWebTest\keywords' -Force | Out-Null
New-Item -ItemType Directory -Path 'GeneretedWebTest\tests' -Force | Out-Null
New-Item -ItemType Directory -Path 'GeneretedWebTest\results' -Force | Out-Null

# 2. CRIANDO REQUIREMENTS.TXT
Write-Host 'Criando requirements.txt...' -ForegroundColor Cyan
@'
robotframework==6.1.1
robotframework-seleniumlibrary==6.2.0
webdriver-manager==4.0.1
'@ | Out-File -FilePath 'GeneretedWebTest\requirements.txt' -Encoding UTF8

# 3. CRIANDO .GITIGNORE
Write-Host 'Criando .gitignore...' -ForegroundColor Cyan
@'
# Robot Framework Results
results/
*.log
*.html
*.xml
*.png
*.jpg

# Python
__pycache__/
*.pyc

# IDE
.vscode/
.idea/
'@ | Out-File -FilePath 'GeneretedWebTest\.gitignore' -Encoding UTF8

# 4. CRIANDO FEATURE SIMPLES - LOGIN.FEATURE
Write-Host 'Criando feature de login...' -ForegroundColor Cyan
@'
Feature: Login
  Como um usuário
  Eu quero fazer login
  Para acessar o sistema

  @smoke
  Scenario: Login com sucesso
    Given que estou na página de login
    When eu faço login com credenciais válidas
    Then devo ser redirecionado para a página principal

  @negative
  Scenario: Login com credenciais inválidas
    Given que estou na página de login
    When eu faço login com credenciais inválidas
    Then devo ver uma mensagem de erro
'@ | Out-File -FilePath 'GeneretedWebTest\features\login.feature' -Encoding UTF8

# 5. CRIANDO STEP DEFINITIONS - LOGIN_STEPS.ROBOT
Write-Host 'Criando step definitions...' -ForegroundColor Cyan
@'
*** Settings ***
Documentation    Step definitions para login
Resource         ../resources/common.resource

*** Keywords ***
que estou na página de login
    [Documentation]    Navegar para página de login
    Open Browser    ${LOGIN_URL}    ${BROWSER}
    Maximize Browser Window

eu faço login com credenciais válidas
    [Documentation]    Fazer login com usuário válido
    Input Text    ${USERNAME_FIELD}    ${VALID_USERNAME}
    Input Text    ${PASSWORD_FIELD}    ${VALID_PASSWORD}
    Click Button    ${LOGIN_BUTTON}

devo ser redirecionado para a página principal
    [Documentation]    Verificar redirecionamento
    Wait Until Location Is    ${HOME_URL}
    Page Should Contain    ${SUCCESS_TEXT}

eu faço login com credenciais inválidas
    [Documentation]    Fazer login com credenciais inválidas
    Input Text    ${USERNAME_FIELD}    invalid_user
    Input Text    ${PASSWORD_FIELD}    invalid_pass
    Click Button    ${LOGIN_BUTTON}

devo ver uma mensagem de erro
    [Documentation]    Verificar mensagem de erro
    Wait Until Element Is Visible    ${ERROR_MESSAGE}
    Element Should Be Visible    ${ERROR_MESSAGE}
'@ | Out-File -FilePath 'GeneretedWebTest\step_definitions\login_steps.robot' -Encoding UTF8

# 6. CRIANDO RECURSOS - COMMON.RESOURCE
Write-Host 'Criando common.resource...' -ForegroundColor Cyan
@'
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

# Configurações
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
    [Documentation]    Limpar ambiente após teste
    Close All Browsers

Take Screenshot On Failure
    [Documentation]    Capturar screenshot em caso de falha
    ${timestamp}=    Get Current Date    result_format=%Y%m%d_%H%M%S
    ${screenshot_name}=    Set Variable    failure_${timestamp}.png
    Capture Page Screenshot    results/${screenshot_name}
    Log    Screenshot salvo: ${screenshot_name}
'@ | Out-File -FilePath 'GeneretedWebTest\resources\common.resource' -Encoding UTF8

# 7. CRIANDO KEYWORDS - WEB_KEYWORDS.ROBOT
Write-Host 'Criando web_keywords.robot...' -ForegroundColor Cyan
@'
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
    [Documentation]    Fazer login com usuário válido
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
'@ | Out-File -FilePath 'GeneretedWebTest\keywords\web_keywords.robot' -Encoding UTF8

# 8. CRIANDO TESTE BDD - LOGIN_TEST.ROBOT
Write-Host 'Criando teste BDD...' -ForegroundColor Cyan
@'
*** Settings ***
Documentation    Testes BDD para login
Resource         ../step_definitions/login_steps.robot
Suite Setup      Setup Test Environment
Suite Teardown   Teardown Test Environment

*** Test Cases ***
Login com sucesso
    [Documentation]    Teste de login com credenciais válidas
    [Tags]    smoke
    Given que estou na página de login
    When eu faço login com credenciais válidas
    Then devo ser redirecionado para a página principal

Login com credenciais inválidas
    [Documentation]    Teste de login com credenciais inválidas
    [Tags]    negative
    Given que estou na página de login
    When eu faço login com credenciais inválidas
    Then devo ver uma mensagem de erro
'@ | Out-File -FilePath 'GeneretedWebTest\tests\login_test.robot' -Encoding UTF8

# 9. CRIANDO README.MD
Write-Host 'Criando README.md...' -ForegroundColor Cyan
@'
# WebTest Project - Estrutura Simples BDD

Projeto Robot Framework com estrutura mínima para testes BDD.

## 📁 Estrutura

```
project/
├── features/           # Arquivos .feature (Gherkin)
├── step_definitions/   # Steps em Robot Framework
├── resources/          # Recursos e configurações
├── keywords/           # Keywords customizadas
├── tests/              # Arquivos de teste
└── results/            # Resultados dos testes
```

## 🚀 Como usar

1. Instalar dependências:
```bash
pip install -r requirements.txt
```

2. Executar testes:
```bash
robot tests/
```

3. Executar por tags:
```bash
robot --include smoke tests/
```

## 🔧 Configurações

- URL padrão: https://www.saucedemo.com/
- Browser: Chrome
- Timeout: 10s

## 📝 Features disponíveis

- Login com credenciais válidas/inválidas
- Screenshots automáticos em falhas
- Configuração otimizada do Chrome
'@ | Out-File -FilePath 'GeneretedWebTest\README.md' -Encoding UTF8

Write-Host '✅ Projeto WebTest simples criado com sucesso!' -ForegroundColor Green
Write-Host 'Estrutura mínima BDD pronta para uso.' -ForegroundColor Cyan
Write-Host 'Para executar: cd GeneretedWebTest && pip install -r requirements.txt && robot tests/' -ForegroundColor Yellow