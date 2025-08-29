#!/bin/bash

# Script de inicialização da API de Gerenciamento de Usuários
# Autor: Desenvolvedor
# Data: $(date +%Y-%m-%d)

echo "🚀 Iniciando API de Gerenciamento de Usuários..."

# Verificar se Java 17 está instalado
if ! command -v java &> /dev/null; then
    echo "❌ Java não encontrado. Instalando Java 17..."
    sudo apt update
    sudo apt install -y openjdk-17-jdk
fi

# Configurar JAVA_HOME
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64

# Verificar se Maven está instalado
if ! command -v mvn &> /dev/null; then
    echo "❌ Maven não encontrado. Instalando Maven..."
    sudo apt update
    sudo apt install -y maven
fi

echo "✅ Verificando versões..."
java -version
mvn -version

echo "🔧 Compilando o projeto..."
mvn clean compile

if [ $? -eq 0 ]; then
    echo "✅ Compilação bem-sucedida!"
    echo "🚀 Iniciando a aplicação..."
    echo "📚 Documentação disponível em: http://localhost:8080/swagger-ui/index.html"
    echo "🗄️  Console H2 disponível em: http://localhost:8080/h2-console"
    echo "⏹️  Para parar a aplicação, pressione Ctrl+C"
    echo ""
    mvn spring-boot:run
else
    echo "❌ Erro na compilação. Verifique os logs acima."
    exit 1
fi

