# TAGS — Android app starter

Primeiro esqueleto Flutter do TAGS. Esta entrega contém uma interface inicial navegável com seleção de universos, feeds independentes e composição local de publicações. Os dados atuais são demonstrativos e ainda não sincronizam com a nuvem.

## Requisitos
- Flutter SDK estável (Dart 3.3+)
- Android Studio / Android SDK
- Projeto Supabase para persistência e autenticação

## Executar
```bash
flutter pub get
flutter run
```

## Gerar APK (quando Flutter/Android SDK estiverem instalados)
```bash
flutter build apk --release
```

## Backend
O esquema inicial está em `supabase/migrations/0001_initial_schema.sql`. Crie um projeto Supabase e aplique a migration pelo SQL Editor. Antes de produção, ainda é necessário configurar políticas RLS, autenticação, armazenamento e Edge Functions. Nunca coloque a chave `service_role` nem chaves privadas de IA dentro do aplicativo.

## Estado desta versão
- [x] Estrutura inicial Flutter
- [x] Seleção de mundos
- [x] Feed separado por universo
- [x] Publicação local de demonstração
- [x] Curtida local de demonstração
- [ ] Login real
- [ ] Supabase conectado
- [ ] Perfis e interações persistentes
- [ ] Motor de IA e autonomia dos personagens
- [ ] Notificações
