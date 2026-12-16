#!/bin/bash
# Runs the real Android layout for the profile screen on the JVM (Robolectric).
# usage: ./run.sh /path/to/CloverChat-vNNN.apk
set -e
APK="$1"
RL=/tmp/rl
mkdir -p $RL/app
unzip -o -q "$APK" AndroidManifest.xml resources.arsc -d $RL/app
mkdir -p $RL/cfg/com/android/tools
cat > $RL/cfg/com/android/tools/test_config.properties <<CFG
android_merged_manifest=$RL/app/AndroidManifest.xml
android_resource_apk=$APK
android_merged_assets=$RL/app
android_merged_resources=$RL/app
android_custom_package=com.alamchat.app
CFG
CP="$RL/out:$RL/cfg:/tmp/apk/p34/android-34/android.jar:$(ls $RL/lib/*.jar | tr '\n' ':')"
java -jar /tmp/ecj.jar -source 1.8 -target 1.8 -nowarn -cp "$CP" -d $RL/out $(dirname "$0")/ProfileLayoutTest.java
java -Drobolectric.dependency.dir=$RL/lib -cp "$CP" org.junit.runner.JUnitCore ProfileLayoutTest
