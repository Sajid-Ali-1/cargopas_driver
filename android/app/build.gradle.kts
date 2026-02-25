import java.util.Properties
import java.io.FileInputStream
import java.io.File

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("com.google.gms.google-services")
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties().apply {
    load(FileInputStream(File(rootDir, "key.properties")))
}

// Read flutter.versionCode / flutter.versionName written by Flutter from pubspec.yaml
val localProps = Properties().apply {
    load(rootProject.file("local.properties").inputStream())
}
val flutterVersionCode: Int =
    localProps.getProperty("flutter.versionCode")?.toInt() ?: 1
val flutterVersionName: String =
    localProps.getProperty("flutter.versionName") ?: "1.0"

android {
    // Optional: make this match applicationId for consistency
    namespace = "com.example.cargopas_driver_v1"

    compileSdk = 35
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.cargopas.driver.app"
        minSdk = 23
        targetSdk = 35

        // Picked up from pubspec.yaml (version: <name>+<code>)
        versionCode = flutterVersionCode
        versionName = flutterVersionName

        // Optional: for location plugins
        manifestPlaceholders["locationPermission"] = "true"
    }

    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
            storeFile = File(keystoreProperties["storeFile"] as String)
            storePassword = keystoreProperties["storePassword"] as String
        }
    }

    packagingOptions {
        jniLibs {
            useLegacyPackaging = false
        }
    }

    buildTypes {
        getByName("release") {
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}

flutter {
    source = "../.."
}
