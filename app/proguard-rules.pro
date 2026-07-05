# Add project specific ProGuard rules here.
# You can control the set of applied configuration files using the
# proguardFiles setting in build.gradle.kts.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# Preserve annotations, signatures and exception tables that some libraries
# and reflection-heavy code rely on at runtime.
-keepattributes *Annotation*
-keepattributes Signature
-keepattributes Exceptions
-keepattributes InnerClasses
-keepattributes EnclosingMethod
-keepattributes SourceFile,LineNumberTable

# Keep any class explicitly annotated with @Keep. This covers all model /
# domain classes that must survive R8 shrinking (e.g. those used through
# reflection or Kotlin serialization).
-keep,allowobfuscation @interface androidx.annotation.Keep
-keep @androidx.annotation.Keep class * { *; }
-keepclassmembers class * {
    @androidx.annotation.Keep *;
}

# ---------- AndroidX ----------
-keep class androidx.** { *; }
-dontwarn androidx.**

# ---------- Jetpack Compose ----------
-keep class androidx.compose.** { *; }
-keep class androidx.compose.runtime.** { *; }
-keepclassmembers class androidx.compose.runtime.** { *; }
-dontwarn androidx.compose.**

# Preserve Composable functions and their metadata (used by the Compose runtime).
-keepclasseswithmembers class * {
    @androidx.compose.runtime.Composable <methods>;
}

# ---------- Hilt / Dagger ----------
-keep class dagger.hilt.** { *; }
-keep class * extends dagger.hilt.android.internal.managers.ViewComponentManager { *; }
-keep,allowobfuscation @interface dagger.hilt.android.AndroidEntryPoint
-keep,allowobfuscation @interface dagger.hilt.InstallIn
-keep @dagger.hilt.android.AndroidEntryPoint class *
-keep @dagger.hilt.android.HiltAndroidApp class *
-keepclasseswithmembernames class * {
    @javax.inject.Inject <init>(...);
}
-keepclasseswithmembernames class * {
    @javax.inject.Inject <fields>;
}
-keepclasseswithmembernames class * {
    @javax.inject.Inject <methods>;
}
-dontwarn dagger.hilt.**
-dontwarn com.google.dagger.**

# ---------- Kotlin metadata & reflection ----------
-keepattributes RuntimeVisibleAnnotations,RuntimeVisibleParameterAnnotations,RuntimeVisibleTypeAnnotations
-keepattributes RuntimeInvisibleAnnotations,RuntimeInvisibleParameterAnnotations,RuntimeInvisibleTypeAnnotations
-keep class kotlin.Metadata { *; }
-keep class kotlin.reflect.** { *; }
-dontwarn kotlin.reflect.jvm.internal.**

# ---------- Kotlin coroutines ----------
-keepnames class kotlinx.coroutines.internal.MainDispatcherFactory {}
-keepnames class kotlinx.coroutines.CoroutineExceptionHandler {}
-keepclassmembers class kotlinx.coroutines.** { volatile <fields>; }
-dontwarn kotlinx.coroutines.**
-dontwarn kotlinx.coroutines.debug.**

# ---------- Serialization (annotations only; safe to keep even if unused) ----------
-keepattributes Signature,Annotation*,EnclosingMethod
-keepclassmembers class **$Companion {
    kotlinx.serialization.KSerializer serializer(...);
}
-keepclassmembers class * {
    kotlinx.serialization.KSerializer *;
}
-dontwarn kotlinx.serialization.**

# ---------- Application model classes ----------
# Keep domain model classes so MediaStore-backed content survives reflection.
-keep class com.mediafileaccess.app.domain.model.** { *; }
-keep class com.mediafileaccess.app.domain.exceptions.** { *; }

# ---------- Miscellaneous library warnings ----------
-dontwarn org.jetbrains.annotations.**
-dontwarn javax.annotation.**
-dontwarn org.codehaus.mojo.animal_sniffer.**
