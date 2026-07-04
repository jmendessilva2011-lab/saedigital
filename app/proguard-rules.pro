# This is a configuration file for ProGuard.
# http://proguard.sourceforge.net/index.html#manual/usage.html

# Android optimization
-optimizationpasses 5
-dontusemixedcaseclassnames
-verbose

# Remove logging
-assumenosideeffects class android.util.Log {
    public static *** d(...);
    public static *** v(...);
    public static *** i(...);
}

# WebView
-keepclassmembers class fqcn.of.javascript.interface.for.webview {
   public *;
}

-keep public class android.webkit.WebView {
  public <init>(android.content.Context);
  public <init>(android.content.Context, android.util.AttributeSet);
  public <init>(android.content.Context, android.util.AttributeSet, int);
  public void loadUrl(java.lang.String);
  public void stopLoading();
  public void goBack();
  public void goForward();
  public boolean canGoBack();
  public boolean canGoForward();
  public void clearHistory();
  public void clearCache(boolean);
  public void onResume();
  public void onPause();
  public void destroy();
}

# Keep AndroidX
-keep class androidx.** { *; }
-keep interface androidx.** { *; }
-keep public class androidx.appcompat.app.AppCompatDelegate { *; }

# Keep Material Design 3
-keep class com.google.android.material.** { *; }
-keep interface com.google.android.material.** { *; }

# Keep our application classes
-keep class com.saedigital.** { *; }
-keep interface com.saedigital.** { *; }

# Keep enums
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

# Keep custom application classes
-keep public class * extends android.app.Activity
-keep public class * extends android.app.Service
-keep public class * extends android.content.BroadcastReceiver
-keep public class * extends android.content.ContentProvider

# Preserve line numbers
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile
