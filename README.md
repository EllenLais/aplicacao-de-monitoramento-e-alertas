 Flutter Application – Gerenciador de Eventos com Notificações

Este projeto é um aplicativo Flutter para gerenciamento de eventos, com suporte a:

 Cadastro e exibição de eventos
 Armazenamento local usando SQLite
 Notificações locais usando flutter_local_notifications
 Reprodução de áudio com audioplayers
 Persistência de dados com Shared Preferences

Estrutura do Projeto
flutter_application/
│
├── assets/
│   └── alerta.mp3
│
├── lib/
│   ├── models/
│   │   └── event_model.dart
│   ├── widgets/
│   │   └── event_tile.dart
│   ├── main.dart
│   └── ...
│
├── pubspec.yaml
└── README.md

Tecnologias Utilizadas
- Flutter 3+
- Provider (gerenciamento de estado)
- SQLite (sqflite e sqflite_ffi)
- HTTP
- Shared Preferences
- Intl
- UUID
- Audioplayers
- flutter_local_notifications

Como Rodar o Projeto
1. Instale as dependências
    No terminal:
    flutter pub get

2. Execute o app
    flutter run
