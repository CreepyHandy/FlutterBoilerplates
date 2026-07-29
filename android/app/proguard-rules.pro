# Flutter Wrapper rules
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.provider.** { *; }

# Keep Flutter-related methods used by reflection
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}

# Ignore missing Google Play Core classes referenced by Flutter deferred components
-dontwarn com.google.android.play.core.**

