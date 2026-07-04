# Setup Android Studio - Sae Mobile

## Pré-requisitos

1. **Android Studio** (Versão 2023.1 ou superior)
   - Download: https://developer.android.com/studio

2. **Java Development Kit (JDK) 11+**
   - O Android Studio inclui JDK automaticamente

3. **Android SDK**
   - API 24 (Android 7.0) até API 35 (Android 16)
   - Instalar via SDK Manager do Android Studio

## Instalação e Configuração

### 1. Clonar o Repositório

```bash
git clone https://github.com/jmendessilva2011-lab/saedigital.git
cd saedigital
```

### 2. Abrir no Android Studio

1. Android Studio → Open → Selecionar a pasta do projeto
2. Aguardar o Gradle Sync (primeira vez leva alguns minutos)
3. Se solicitado, instalar componentes necessários

### 3. Configurar SDK (se necessário)

1. Android Studio → Tools → SDK Manager
2. Instalar:
   - Android SDK Build-Tools 35.0.0+
   - Android SDK Platform 24 (Android 7.0)
   - Android SDK Platform 35 (Android 16)
   - Google Play Services

### 4. Sincronizar Projeto

```bash
./gradlew sync
```

## Compilação e Build

### Build APK Debug

```bash
# Via Android Studio
Build → Build Bundle(s) / APK(s) → Build APK(s)

# Via Linha de Comando
./gradlew assembleDebug
```

### Build APK Release (Assinado)

1. Android Studio → Build → Generate Signed Bundle / APK
2. Selecionar APK
3. Escolher ou criar chave de assinatura
4. Configurações:
   - Build Variant: release
   - Signature Versions: V2+ Signing Enabled

```bash
# Via Linha de Comando
./gradlew assembleRelease
```

### Build AAB (App Bundle)

```bash
Android Studio → Build → Generate Signed Bundle / APK
# Ou
./gradlew bundleRelease
```

## Executar no Emulador

1. Android Studio → Tools → Device Manager
2. Criar novo dispositivo virtual (Pixel 4, API 24+)
3. Run → Run 'app'

## Executar em Dispositivo Real

1. Conectar dispositivo via USB
2. Ativar "USB Debugging" em Configurações → Opções do Desenvolvedor
3. Android Studio reconhecerá o dispositivo
4. Run → Run 'app'

## Configurações de Assinatura para Play Store

### 1. Criar Chave de Assinatura

```bash
keytool -genkey -v -keystore release.keystore -keyalg RSA -keysize 2048 -validity 10000
```

### 2. Criar signingConfigs no build.gradle.kts

```kotlin
android {
    signingConfigs {
        create("release") {
            storeFile = file("path/to/release.keystore")
            storePassword = "your_password"
            keyAlias = "your_alias"
            keyPassword = "your_key_password"
        }
    }
    
    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }
}
```

### 3. Build AAB para Play Store

```bash
./gradlew bundleRelease
```

O arquivo estará em: `app/build/outputs/bundle/release/app-release.aab`

## Troubleshooting

### Erro de Gradle Sync

```bash
./gradlew clean
./gradlew sync
```

### Erro de Permissões

- Verificar AndroidManifest.xml
- Testar em dispositivo com Android 6.0+

### WebView não carrega

- Verificar conexão de internet
- Verificar URL base (https://saedigital.online)
- Verificar Network Security Config (XML)

### Erro de Câmera/Arquivo

- Android 6.0+: Implementar Runtime Permissions
- Verificar AndroidManifest.xml
- Testar com permissões concedidas

## Versionamento

- Major: Mudanças incompatíveis
- Minor: Novas funcionalidades
- Patch: Correções de bugs

Exemplo: 1.0.0 (major.minor.patch)

## Suporte

Para dúvidas ou problemas:
- https://developer.android.com
- https://developer.android.com/docs
- Stack Overflow (tag: android)

---

**Desenvolvido para:** https://saedigital.online
**Versão:** 1.0.0
**Última atualização:** 2024
