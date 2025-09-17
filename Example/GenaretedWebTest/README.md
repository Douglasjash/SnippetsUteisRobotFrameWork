# WebTest Project - Estrutura Simples BDD

Projeto Robot Framework com estrutura mÃ­nima para testes BDD.

## ðŸ“ Estrutura

```
project/
â”œâ”€â”€ features/           # Arquivos .feature (Gherkin)
â”œâ”€â”€ step_definitions/   # Steps em Robot Framework
â”œâ”€â”€ resources/          # Recursos e configuraÃ§Ãµes
â”œâ”€â”€ keywords/           # Keywords customizadas
â”œâ”€â”€ tests/              # Arquivos de teste
â””â”€â”€ results/            # Resultados dos testes
```

## ðŸš€ Como usar

1. Instalar dependÃªncias:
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

## ðŸ”§ ConfiguraÃ§Ãµes

- URL padrÃ£o: https://www.saucedemo.com/
- Browser: Chrome
- Timeout: 10s

## ðŸ“ Features disponÃ­veis

- Login com credenciais vÃ¡lidas/invÃ¡lidas
- Screenshots automÃ¡ticos em falhas
- ConfiguraÃ§Ã£o otimizada do Chrome
