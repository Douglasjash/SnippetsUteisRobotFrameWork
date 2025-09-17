Feature: Login
  Como um usuÃ¡rio
  Eu quero fazer login
  Para acessar o sistema

  @smoke
  Scenario: Login com sucesso
    Given que estou na pÃ¡gina de login
    When eu faÃ§o login com credenciais vÃ¡lidas
    Then devo ser redirecionado para a pÃ¡gina principal

  @negative
  Scenario: Login com credenciais invÃ¡lidas
    Given que estou na pÃ¡gina de login
    When eu faÃ§o login com credenciais invÃ¡lidas
    Then devo ver uma mensagem de erro
