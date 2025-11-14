# احتفظ بجميع ملفات Flutter
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugins.** { *; }
-keep class io.flutter.embedding.** { *; }

-keepattributes Signature



# لمنع التحذيرات من Glide أو المكتبات المشابهة
-dontwarn com.bumptech.glide.**
-keep class com.bumptech.glide.** { *; }

# لمنع التحذيرات العامة
-dontwarn androidx.**
-dontwarn kotlin.**
-dontwarn kotlinx.**
-keep class **.R$* { *; }

-dontoptimize
-dontpreverify
# Keep Android desugar runtime
-keep class com.google.devtools.build.android.desugar.runtime.** { *; }
-dontwarn com.google.devtools.build.android.desugar.runtime.**
-keep class com.google.android.gms.common.** { *; }
-keep class com.google.android.gms.auth.** { *; }
-keep class com.google.android.gms.tasks.** { *; }


# Flutter Play Core split compatibility
-keep class com.google.android.play.core.** { *; }
-dontwarn com.google.android.play.core.**

# Flutter deferred components
-keep class io.flutter.embedding.engine.deferredcomponents.** { *; }
-dontwarn io.flutter.embedding.engine.deferredcomponents.**
# Keep JCIFS and GSS classes used by jTDS
-keep class jcifs.** { *; }
-dontwarn jcifs.**

-keep class org.ietf.jgss.** { *; }
-dontwarn org.ietf.jgss.**

# Keep all jTDS classes
-keep class net.sourceforge.jtds.** { *; }
-dontwarn net.sourceforge.jtds.**
