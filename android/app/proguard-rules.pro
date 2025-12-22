# ---- Flutter Pigeon (CRITICAL) ----
-keep class dev.flutter.pigeon.** { *; }

# ---- Firebase ----
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# ---- Google Play Services ----
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.android.gms.**

# ---- Flutter embedding ----
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.plugin.** { *; }

# ---- Kotlin ----
-keep class kotlin.Metadata { *; }
