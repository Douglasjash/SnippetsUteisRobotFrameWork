# 🚀 Guia Rápido - Configuração de Snippets personalizados do Robot Framework no VS Code

## 📋 Índice
1. [Instalação dos Snippets](#instalação-dos-snippets)
2. [Configuração do VS Code](#configuração-do-vs-code)
3. [Extensões Recomendadas](#extensões-recomendadas)
4. [Como Usar os Snippets](#como-usar-os-snippets)
5. [Snippets Disponíveis](#snippets-disponíveis)
6. [Solução de Problemas](#solução-de-problemas)

---

## 🔧 Instalação dos Snippets

### Método 1: Instalação Manual (Recomendado)

1. **Abra o VS Code**
2. **Acesse as configurações de snippets:**
   - Pressione `Ctrl + Shift + P` (Windows/Linux) ou `Cmd + Shift + P` (Mac)
   - Digite: `Preferences: Configure User Snippets`
   - Selecione a opção

3. **Escolha o tipo de snippet:**
   - Selecione `New Global Snippets file...`
   - Ou escolha uma linguagem específica (ex: `robotframework`)

4. **Copie o conteúdo:**
   - Abra o arquivo `robotframework-snippets-new.code-snippets`
   - Copie todo o conteúdo
   - Cole no arquivo de snippets do VS Code

5. **Salve o arquivo:**
   - Salve com o nome: `robotframework-snippets.code-snippets`

### Método 2: Cópia Direta

1. **Localize a pasta de snippets do VS Code:**
   ```
   Windows: %APPDATA%\Code\User\snippets\
   macOS: ~/Library/Application Support/Code/User/snippets/
   Linux: ~/.config/Code/User/snippets/
   ```

2. **Copie o arquivo:**
   - Copie `arquivos.code-snippets` para a pasta de snippets

3. **Reinicie o VS Code**

---

## ⚙️ Configuração do VS Code

## 🔌 Extensões Recomendadas

1. **Robot Framework Language Server**
   - ID: `robocorp.robotframework-lsp`
   - Fornece syntax highlighting e IntelliSense

2. **Robot Framework Intellisense**
   - ID: `tomiturtiainen.rf-intellisense`
   - Melhor autocomplete para Robot Framework

3. **Robot Framework Formatter**
   - ID: `esbenp.prettier-vscode`
   - Para formatação automática

4. **Robot Framework Test Explorer**
   - ID: `kondratyev-nv.vscode-python-test-adapter`
   - Para executar testes diretamente no VS Code

### Como Instalar:

1. Pressione `Ctrl + Shift + X`
2. Pesquise pelo nome ou ID da extensão
3. Clique em "Install"

---

## 🎯 Como Usar os Snippets

### 1. Ativação dos Snippets

1. **Abra um arquivo `.robot` ou `.resource`**
2. **Digite o prefixo do snippet** (ex: `rf-robot-folders`)
3. **Pressione `Tab` ou `Enter`** para expandir
4. **Use `Tab`** para navegar entre os campos editáveis

### 2. Navegação nos Snippets

- **`Tab`**: Próximo campo editável
- **`Shift + Tab`**: Campo anterior
- **`Esc`**: Sair do modo snippet

### 3. Campos Editáveis

Os snippets possuem campos marcados como `${1:ProjectName}`:
- `${1}`: Primeiro campo (nome do projeto)
- `${2}`: Segundo campo (URL da aplicação)
- E assim por diante...

---

## 📚 Snippets Disponíveis

### 1. `rf-robot-folders`.
**Descrição:** Cria estrutura básica de pastas
**Uso:** Digite `rf-robot-folders` + Tab
**Cria:**
- Pastas: tests/, resources/, keywords/, results/

### 2. `rf-robot-folders-basic`.
**Descrição:** Estrutura + arquivos básicos
**Uso:** Digite `robot-folders-basic` + Tab
**Cria:**
- Estrutura de pastas completa
- requirements.txt
- README.md
- .gitignore
- Arquivos .resource básicos

### 3. `rf-robot-project-advanced`.
**Descrição:** Projeto completo com exemplos UI/BDD
**Uso:** Digite `robot-project-advanced` + Tab
**Cria:**
- Projeto completo funcional
- Exemplos de testes UI
- Exemplos de testes BDD
- Configurações avançadas

### 4. `rf-robot-project-advanced-api`.
**Descrição:** Projeto completo para testes de API
**Uso:** Digite `rf-robot-project-advanced-api` + Tab
**Cria:**
- Estrutura para testes de API
- Exemplos de CRUD
- Schemas JSON
- Testes de autenticação

### 5. `rf-ci`.
**Descrição:** Configuração completa de CI/CD
**Uso:** Digite `rf-ci` + Tab
**Cria:**
- GitHub Actions workflow
- Dockerfile
- docker-compose.yml
- Scripts de execução
- Makefile

### 6. `rf-create-webtest-project`.
**Descrição:** cria a estrutura completa de um projeto de automação
**Uso:** Digite `rf-create-webtest-project` + Tab
**Cria:**
- Projeto completo funcional
- Exemplos de testes web + BDD
- Exemplos de testes gherkin
- Configurações avançadas

### 6. `rf-create-webtest-half`.
**Descrição:** estrutura de um projeto básico de automação web
**Uso:** Digite `rf-create-webtest-half` + Tab
**Cria:**
- Projeto completo funcional
- Exemplos de testes web + BDD
- Exemplos de testes gherkin
- Configurações básicas

---

## 🛠️ Solução de Problemas

### Problema: Snippets não aparecem

**Soluções:**
1. Verifique se o arquivo está na pasta correta
2. Reinicie o VS Code
3. Verifique se a extensão Robot Framework está instalada
4. Confirme que o arquivo tem extensão `.robot` ou `.resource`

### Problema: Snippets não expandem

**Soluções:**
1. Verifique as configurações do `settings.json`
2. Certifique-se que `editor.tabCompletion` está como `"on"`
3. Tente pressionar `Ctrl + Space` para forçar sugestões

### Problema: Syntax highlighting não funciona

**Soluções:**
1. Instale a extensão "Robot Framework Language Server"
2. Verifique as associações de arquivo no `settings.json`
3. Reinicie o VS Code

### Problema: PowerShell não executa scripts

**Soluções:**
1. Execute como Administrador:
   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```
2. Ou execute diretamente:
   ```powershell
   powershell -ExecutionPolicy Bypass -File script.ps1
   ```

---

## 🎨 Personalização

### Modificar Snippets Existentes

1. **Abra o arquivo de snippets:**
   - `Ctrl + Shift + P` → `Preferences: Configure User Snippets`
   - Selecione `robotframework.code-snippets`

2. **Edite o snippet desejado:**
   - Modifique o `"prefix"` para mudar o comando
   - Altere o `"body"` para modificar o conteúdo
   - Atualize a `"description"`

3. **Salve e teste**

### Criar Novos Snippets

```json
"Meu Snippet Personalizado": {
  "prefix": "meu-snippet",
  "body": [
    "*** Test Cases ***",
    "${1:Nome do Teste}",
    "    [Documentation]    ${2:Descrição do teste}",
    "    [Tags]    ${3:tag}",
    "    Log    Executando teste: ${1:Nome do Teste}"
  ],
  "description": "Meu snippet personalizado"
}
```

---

## 📞 Suporte

### Recursos Úteis:
- **Documentação Robot Framework:** https://robotframework.org/
- **VS Code Snippets Guide:** https://code.visualstudio.com/docs/editor/userdefinedsnippets
- **Robot Framework Community:** https://forum.robotframework.org/

### Comandos Úteis:
```bash
# Verificar instalação do Robot Framework
robot --version

# Executar testes
robot tests/

# Instalar dependências
pip install -r requirements.txt
```

---

## ✅ Checklist de Configuração

- [ ] VS Code instalado
- [ ] Extensão Robot Framework Language Server instalada
- [ ] Snippets copiados para a pasta correta
- [ ] Configurações adicionadas ao settings.json
- [ ] Teste de snippet realizado com sucesso
- [ ] PowerShell configurado (se necessário)

---

**🎉 Pronto! Agora você pode usar todos os snippets Robot Framework no VS Code!**

*Última atualização: Setembro 2025* *by: @douglasjash*