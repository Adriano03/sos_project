# 🚨 SOS Project

Um aplicativo Flutter de emergência que permite aos usuários ativar rapidamente alertas de segurança com compartilhamento de localização, ativação de câmera frontal (flashlight) e áudio.

## 📋 Descrição do Projeto

O **SOS Project** é um aplicativo mobile desenvolvido em **Flutter** com objetivo de fornecer um sistema rápido e intuitivo de chamada de emergência. O app permite que usuários acionem alertas de emergência que compartilham sua localização em tempo real e ativam recursos visuais (flashlight) e sonoros como mecanismo de segurança.

### Principais Características

- 🚨 **Acionamento Rápido de Emergência** - Interface simples e acessível para ativar alertas SOS
- 📍 **Compartilhamento de Localização** - Compartilha localização GPS em tempo real com servidores
- 💡 **Controle de Câmera Frontal** - Ativa o flashlight do dispositivo como sinal visual
- 🔊 **Integração com Áudio** - Toca alertas sonoros durante emergência
- 🔐 **Armazenamento Seguro** - Utiliza armazenamento criptografado para dados sensíveis
- 📊 **Analytics** - Rastreamento de eventos via Firebase Analytics
- 🔄 **Backend Integrado** - Comunicação com servidor Parse (Back4App)

## 🛠 Tecnologias Utilizadas

### Dependências Principais

```yaml
# Gerenciamento de Estado
- flutter_bloc: ^8.1.5      # BLoC Pattern
- bloc: ^8.1.4

# Injeção de Dependência e Navegação
- flutter_getit: ^2.0.0

# Localização e Sensores
- geolocator: ^12.0.0       # GPS e localização
- torch_controller: ^2.0.1  # Controle do flashlight

# Áudio
- audioplayers: ^6.0.0      # Reprodução de áudio
- pulsator: ^1.0.0+2        # Efeitos visuais de pulsação

# Networking
- dio: ^5.4.3+1

# Segurança
- flutter_secure_storage: ^9.2.2

# Firebase
- firebase_core: ^2.32.0
- firebase_analytics: ^10.10.7

# UI/Interface
- cupertino_icons: ^1.0.6

# Gerenciamento de Estado Assíncrono
- asyncstate: ^2.1.0
```

## 📁 Estrutura do Projeto

```
lib/
├── main.dart                          # Ponto de entrada do aplicativo
├── src/
│   ├── app_configuration.dart         # Configuração inicial (Firebase, Torch)
│   ├── core/
│   │   ├── bindings/
│   │   │   └── app_binding.dart       # Injeção de dependências
│   │   └── interceptor/               # Interceptadores de requisições
│   ├── data/                          # Camada de dados
│   ├── repositories/                  # Padrão Repository
│   ├── services/                      # Serviços da aplicação
│   └── features/
│       ├── splash/                    # Tela de splash
│       │   └── splash_module.dart
│       └── home/                      # Tela principal
│           └── home_module.dart
├── assets/
│   ├── images/                        # Recursos de imagem
│   └── audios/                        # Recursos de áudio
└── config/
    └── config.json                    # Configuração Back4App/Parse
```

## 🚀 Começando

### Pré-requisitos

- Flutter SDK >= 3.4.1
- Dart >= 3.4.1
- Xcode (para desenvolvimento iOS)
- Android Studio (para desenvolvimento Android)
- Conta Firebase
- Conta Back4App (para Parse)

### Instalação

1. **Clone o repositório**
   ```bash
   git clone <url-do-repositorio>
   cd sos_project
   ```

2. **Instale as dependências do Flutter**
   ```bash
   flutter pub get
   ```

3. **Configure as credenciais do Firebase**
   - Baixe os arquivos de configuração do Firebase Console:
     - `GoogleService-Info.plist` para iOS
     - `google-services.json` para Android
   - Coloque-os nos respectivos diretórios

4. **Configure o Back4App (Parse)**
   - Atualize o arquivo `config/config.json` com suas credenciais de Back4App

5. **Execute o aplicativo**
   ```bash
   # iOS
   flutter run -d ios
   
   # Android
   flutter run -d android
   ```

## 🏗 Arquitetura

O projeto segue uma arquitetura modular com as seguintes camadas:

### Padrão de Design

- **BLoC Pattern**: Gerenciamento de estado reativo
- **Clean Architecture**: Separação clara entre camadas de apresentação, domínio e dados
- **Dependency Injection**: Uso de GetIt para injeção de dependências
- **Module Pattern**: Cada feature é um módulo independente

### Fluxo de Dados

```
UI (Widgets)
    ↓
BLoC (Gerenciamento de Estado)
    ↓
Repositories (Abstração de dados)
    ↓
Services & Data Sources (Requisições HTTP, Cache)
    ↓
Firebase & Back4App (Servidores)
```

## 📱 Features Principais

### 1. Splash Screen
- Tela inicial de carregamento
- Inicialização do Firebase e configurações

### 2. Home - Tela Principal SOS
- Interface de emergência
- Botão grande e acessível para acionamento
- Status de localização e sensores
- Controle de flashlight
- Reprodução de áudio de alerta