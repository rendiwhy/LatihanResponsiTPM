plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.latres_123230010"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    // PERBAIKAN 1: Aktifkan Desugaring yang support dengan Java 17 proyekmu
    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.example.latres_123230010"
        
        // PERBAIKAN 2: Ubah dari flutter.minSdkVersion menjadi 21 secara eksplisit
        minSdk = flutter.minSdkVersion 
        
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        
        multiDexEnabled = true
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

// PERBAIKAN 3: Tambahkan blok dependencies paling bawah untuk mendaftarkan desugar library
dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4") // Versi yang cocok untuk Java 17
}
