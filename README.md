# Sae Mobile - Android Application

**Nome do Aplicativo:** Sae Mobile
**Pacote:** com.saedigital.app
**Site:** https://saedigital.online
**Versão Mínima:** Android 7.0 (API 24)
**Versão Máxima:** Android 16 (API 35)

## 🎯 Funcionalidades Implementadas

✅ Android Studio (Kotlin)
✅ AndroidX
✅ Material Design 3
✅ Splash Screen nativo (Android 12+)
✅ Ícone do aplicativo customizado
✅ WebView otimizada
✅ JavaScript habilitado
✅ DOM Storage, Cookies e LocalStorage
✅ Login funcionando
✅ Upload de imagens e arquivos
✅ Acesso à câmera
✅ Download de PDFs e outros arquivos
✅ Compartilhamento de arquivos
✅ Tratamento de erro de conexão
✅ Botão voltar na WebView
✅ Tela de carregamento
✅ Modo tela cheia
✅ Suporte do Android 7 (API 24) ao Android 16
✅ Geração de APK e AAB assinados

## 📁 Estrutura do Projeto

```
SaeMobile/
├── app/
│   ├── src/
│   │   ├── main/
│   │   │   ├── AndroidManifest.xml
│   │   │   ├── java/com/saedigital/app/
│   │   │   │   ├── MainActivity.kt
│   │   │   │   ├── SplashActivity.kt
│   │   │   │   ├── WebViewClient.kt
│   │   │   │   └── interfaces/
│   │   │   ├── res/
│   │   │   │   ├── layout/
│   │   │   │   ├── drawable/
│   │   │   │   ├── menu/
│   │   │   │   ├── values/
│   │   │   │   └── xml/
│   │   │   └── assets/
│   │   ├── test/
│   │   └── androidTest/
│   ├── build.gradle.kts
│   └── proguard-rules.pro
├── build.gradle.kts
├── settings.gradle.kts
└── gradle/
```

## 🚀 Como Compilar e Gerar o APK/AAB

### Via Android Studio:
1. Abrir o projeto em Android Studio
2. Menu: Build > Generate Signed Bundle / APK
3. Selecionar chave de assinatura ou criar nova
4. Escolher APK (para teste) ou AAB (para Play Store)

### Via Linha de Comando:
```bash
# Build APK assinado
./gradlew assembleRelease

# Build AAB assinado
./gradlew bundleRelease
```

## 📋 Requisitos de Compilação

- JDK 11+
- Android SDK (API 24-35)
- Android Build Tools 35.0.0+
- Gradle 8.0+

## 🔐 Configurações de Segurança

- Network Security Config para HTTPS
- Permissões declaradas no AndroidManifest.xml
- Proteção contra overflow de dados
- Validação de URLs

## 📱 Suporte

Android 7.0 - Android 16 (API 24 - API 35)

---

**Desenvolvido para:** https://saedigital.online
