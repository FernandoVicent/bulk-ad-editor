# bulk-ad-editor

Automação em PowerShell para atualização em massa de usuários no Active Directory a partir de um arquivo CSV.  
O script realiza validações, atualiza cargos, departamentos e gestores, e gera logs detalhados da execução.

---

## 📌 Funcionalidades

- Atualização de **usuários em lote** via CSV.
- Validação da **existência do usuário** no Active Directory.
- Verificação do **gestor atual** e atualização para o novo gestor.
- Atualização de **Cargo** e **Departamento** quando necessário.
- **Logs detalhados** com timestamp de cada operação.
- Evita alterações desnecessárias se os dados já estiverem corretos.

---

## 🛠️ Requisitos

- PowerShell 5.1 ou superior
- Módulo ActiveDirectory (`RSAT-AD-PowerShell`)
- Acesso de administrador no Active Directory
- Arquivo CSV formatado corretamente (veja abaixo)

---

## 📄 Formato do CSV

O arquivo deve ter **colunas separadas por ponto e vírgula (`;`)**:
