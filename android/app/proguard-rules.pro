# Add project specific ProGuard rules here.
# You can control the set of applied configuration files using the
# proguardFiles setting in build.gradle.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# If your project uses WebView with JS, uncomment the following
# and specify the fully qualified class name to the JavaScript interface
# class:
#-keepclassmembers class fqcn.of.javascript.interface.for.webview {
#   public *;
#}

# Uncomment this to preserve the line number information for
# debugging stack traces.
#-keepattributes SourceFile,LineNumberTable

# If you keep the line number information, uncomment this to
# hide the original source file name.
#-renamesourcefileattribute SourceFile

# Flutter specific rules
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }

# Firebase rules
-keep class com.google.firebase.** { *; }
-keep class com.google.android.gms.** { *; }

# Google Maps rules
-keep class com.google.android.gms.maps.** { *; }
-keep class com.google.android.gms.location.** { *; }

# Native library rules for 16KB page size compatibility
-keep class * {
    native <methods>;
}

# Keep native methods and JNI-related classes
-keepclasseswithmembernames class * {
    native <methods>;
}

# Keep classes that might be accessed via JNI
-keep class * extends java.lang.Exception

# Keep all classes in packages that might be accessed via JNI
-keep class com.cargopas.driver.app.** { *; }

# Keep native libraries from being obfuscated
-keepnames class * {
    native <methods>;
}

# Keep all native method names
-keepclassmembers class * {
    native <methods>;
}

# Preserve annotations that might be used by native code
-keepattributes *Annotation*

# Keep all classes that have native methods
-keepclasseswithmembers class * {
    native <methods>;
}

# Flutter specific rules for deferred components (without Play Core)
-keep class io.flutter.embedding.engine.deferredcomponents.** { *; }

# Handle missing Google Play Core classes (dontwarn to suppress errors)
-dontwarn com.google.android.play.core.**
-dontwarn com.google.android.play.core.splitcompat.**
-dontwarn com.google.android.play.core.splitinstall.**
-dontwarn com.google.android.play.core.tasks.**

# Keep Flutter Play Store Split Application but handle missing dependencies
-keep class io.flutter.embedding.android.FlutterPlayStoreSplitApplication { *; }
-keep class io.flutter.embedding.engine.deferredcomponents.PlayStoreDeferredComponentManager { *; }

# Suppress warnings for missing Play Core classes
-dontwarn io.flutter.embedding.android.FlutterPlayStoreSplitApplication
-dontwarn io.flutter.embedding.engine.deferredcomponents.PlayStoreDeferredComponentManager

# Additional rules to handle missing classes gracefully
-ignorewarnings
-keep class * extends java.lang.Exception
-keep class * extends java.lang.RuntimeException

# Keep all classes that might be referenced by reflection
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
