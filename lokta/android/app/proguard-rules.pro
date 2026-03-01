-keep class org.slf4j.** { *; }
-dontwarn org.slf4j.**

# Keep SLF4J Logger Factory and related classes
-keep class org.slf4j.impl.StaticLoggerBinder { *; }
-keep class org.slf4j.LoggerFactory { *; }
-keep class org.slf4j.impl.** { *; }