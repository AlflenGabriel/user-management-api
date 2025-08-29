# API de Gerenciamento de Usuários

Uma API REST completa para gerenciamento de usuários desenvolvida com Spring Boot, incluindo autenticação JWT, autorização baseada em roles e documentação Swagger.

## 🚀 Tecnologias Utilizadas

- **Java 17**
- **Spring Boot 3.1.5**
- **Spring Security** - Autenticação e autorização
- **Spring Data JPA** - Persistência de dados
- **H2 Database** - Banco de dados em memória para desenvolvimento
- **JWT (JSON Web Token)** - Autenticação stateless
- **Swagger/OpenAPI 3** - Documentação da API
- **BCrypt** - Hash de senhas
- **Maven** - Gerenciamento de dependências

## 📋 Funcionalidades

### Autenticação

- ✅ Registro de novos usuários
- ✅ Login com JWT
- ✅ Hash seguro de senhas com BCrypt
- ✅ Tokens JWT com expiração configurável

### Gerenciamento de Usuários

- ✅ CRUD completo de usuários
- ✅ Perfil do usuário autenticado
- ✅ Paginação e ordenação
- ✅ Ativação/desativação de contas

### Autorização

- ✅ Roles: USER e ADMIN
- ✅ Endpoints protegidos por role
- ✅ Acesso baseado em permissões

### Documentação

- ✅ Swagger UI interativo
- ✅ Documentação OpenAPI 3.0
- ✅ Exemplos de requisições e respostas

## 🏗️ Arquitetura

```
src/main/java/com/example/usermanagement/
├── config/          # Configurações (Security, Swagger)
├── controller/      # Controllers REST
├── dto/            # Data Transfer Objects
├── entity/         # Entidades JPA
├── repository/     # Repositórios Spring Data
├── security/       # Componentes de segurança (JWT, UserDetails)
└── service/        # Lógica de negócio
```

## 🔧 Como Executar

### Pré-requisitos

- Java 17 ou superior
- Maven 3.6 ou superior

### Passos para execução

1. **Clone o repositório**

```bash
git clone <url-do-repositorio>
cd user-management-api
```

2. **Configure o Java 17**

```bash
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
```

3. **Compile o projeto**

```bash
mvn clean compile
```

4. **Execute a aplicação**

```bash
mvn spring-boot:run
```

A aplicação estará disponível em: `http://localhost:8080`

## 📚 Documentação da API

### Swagger UI

Acesse a documentação interativa em: `http://localhost:8080/swagger-ui/index.html`

### Console H2

Para visualizar o banco de dados: `http://localhost:8080/h2-console`

- **JDBC URL**: `jdbc:h2:mem:testdb`
- **Username**: `sa`
- **Password**: `password`

## 🔐 Endpoints da API

### Autenticação (Público)

#### Registro de Usuário

```http
POST /api/auth/signup
Content-Type: application/json

{
  "username": "usuario",
  "email": "usuario@example.com",
  "password": "123456",
  "firstName": "Nome",
  "lastName": "Sobrenome",
  "role": ["user"]
}
```

#### Login

```http
POST /api/auth/signin
Content-Type: application/json

{
  "username": "usuario",
  "password": "123456"
}
```

**Resposta:**

```json
{
  "accessToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "tokenType": "Bearer",
  "id": 1,
  "username": "usuario",
  "email": "usuario@example.com",
  "roles": ["ROLE_USER"]
}
```

### Gerenciamento de Usuários (Autenticado)

#### Perfil do Usuário Atual

```http
GET /api/users/me
Authorization: Bearer <token>
```

#### Listar Todos os Usuários (Admin)

```http
GET /api/users?page=0&size=10&sortBy=id&sortDir=asc
Authorization: Bearer <token>
```

#### Buscar Usuário por ID

```http
GET /api/users/{id}
Authorization: Bearer <token>
```

#### Atualizar Usuário

```http
PUT /api/users/{id}
Authorization: Bearer <token>
Content-Type: application/json

{
  "firstName": "Novo Nome",
  "lastName": "Novo Sobrenome",
  "email": "novoemail@example.com"
}
```

#### Deletar Usuário (Admin)

```http
DELETE /api/users/{id}
Authorization: Bearer <token>
```

#### Ativar/Desativar Usuário (Admin)

```http
PATCH /api/users/{id}/toggle-status
Authorization: Bearer <token>
```

## 🔒 Segurança

### Configurações JWT

- **Secret**: Configurável via `app.jwt.secret`
- **Expiração**: 24 horas (configurável via `app.jwt.expiration`)
- **Algoritmo**: HS256

### Roles e Permissões

- **ROLE_USER**: Acesso aos próprios dados
- **ROLE_ADMIN**: Acesso completo ao sistema

### Endpoints Protegidos

- `/api/users/**` - Requer autenticação
- `/api/admin/**` - Requer role ADMIN
- `/api/auth/**` - Público

## ⚙️ Configurações

### application.properties

```properties
# Servidor
server.port=8080

# Banco H2
spring.datasource.url=jdbc:h2:mem:testdb
spring.h2.console.enabled=true

# JPA
spring.jpa.hibernate.ddl-auto=create-drop
spring.jpa.show-sql=true

# JWT
app.jwt.secret=mySecretKey123456789012345678901234567890
app.jwt.expiration=86400000

# Swagger
springdoc.swagger-ui.path=/swagger-ui.html
```

## 🧪 Testes

### Testando com cURL

1. **Registrar usuário:**

```bash
curl -X POST http://localhost:8080/api/auth/signup \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testuser",
    "email": "test@example.com",
    "password": "123456",
    "firstName": "Test",
    "lastName": "User",
    "role": ["user"]
  }'
```

2. **Fazer login:**

```bash
curl -X POST http://localhost:8080/api/auth/signin \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testuser",
    "password": "123456"
  }'
```

3. **Acessar perfil (com token):**

```bash
curl -X GET http://localhost:8080/api/users/me \
  -H "Authorization: Bearer <seu-token-jwt>"
```

## 🚀 Deploy

### Preparação para Produção

1. **Configurar banco de dados externo** (PostgreSQL/MySQL)
2. **Configurar variáveis de ambiente** para secrets
3. **Ajustar configurações de CORS** para domínios específicos
4. **Configurar HTTPS** em produção
5. **Implementar logs estruturados**

### Variáveis de Ambiente Recomendadas

```bash
export JWT_SECRET=seu-secret-super-seguro-aqui
export DB_URL=jdbc:postgresql://localhost:5432/userdb
export DB_USERNAME=usuario
export DB_PASSWORD=senha
```

## 🤝 Contribuição

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

## 👨‍💻 Autor

Desenvolvido como projeto de demonstração de conhecimentos em Spring Boot e desenvolvimento de APIs REST.

---
