# 🔗 Encurtador de URLs com Ruby on Rails

Este projeto é um **encurtador de URLs** desenvolvido em **Ruby on Rails 8** com **PostgreSQL** como banco de dados.  
Cada link é único, pertence a um usuário autenticado e redireciona automaticamente para o endereço original.

---

## 🚀 Funcionalidades

- 🔒 **Autenticação de usuários** com `has_secure_password` (`bcrypt`).
- 👤 Cada link pertence a **um usuário específico** (relação 1:N).
- 🔗 **Geração de códigos únicos** para os links encurtados.
- ↪️ **Redirecionamento automático** ao acessar o link encurtado.
- 🚫 **Isolamento de dados**: usuários não podem gerenciar links de outros.
- 🧹 **Logout funcional** e mensagens de feedback (flash messages).
- 💅 Layout simples e funcional em ERB.

---

## 🏗️ Tecnologias

- **Ruby on Rails 8**
- **PostgreSQL**
- **BCrypt** (para autenticação segura)
- **Turbo / Importmap**
- **Puma** (servidor padrão)
- **Propshaft** (gerenciamento de assets moderno)

---

## 📂 Estrutura do Banco de Dados

### Tabelas principais

#### `users`
| Campo        | Tipo      | Descrição                  |
|---------------|-----------|----------------------------|
| id            | bigint    | Identificador do usuário   |
| email         | string    | E-mail único               |
| password_digest | string  | Senha criptografada (`bcrypt`) |
| created_at    | datetime  | Data de criação            |
| updated_at    | datetime  | Data de atualização        |

#### `links`
| Campo        | Tipo      | Descrição                  |
|---------------|-----------|----------------------------|
| id            | bigint    | Identificador do link      |
| original_url  | string    | URL original completa      |
| code          | string    | Código curto único         |
| user_id       | bigint    | Chave estrangeira (usuário) |
| created_at    | datetime  | Data de criação            |
| updated_at    | datetime  | Data de atualização        |

---

## ⚙️ Instalação e Configuração

### 1️⃣ Clonar o repositório:

    git clone https://github.com/seu-usuario/url-shortener-rails.git
    cd url-shortener-rails

### 2️⃣ Instalar as dependências:

    bundle install

### 3️⃣ Crie o banco e rode as migrações:

    rails db:create db:migrate

### 4️⃣ Rodar o servidor: 

    rails server

### Acesse o Projeto em:

    http://localhost:3000

### 🧑‍💻 Resultado:

https://github.com/user-attachments/assets/1ef5980e-0139-4adc-88e3-8ffd1057f182
