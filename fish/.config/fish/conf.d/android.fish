# Android development tools for Ubuntu/WSL
set -gx JAVA_HOME /usr/lib/jvm/java-21-openjdk-amd64
set -gx ANDROID_HOME /home/asura/Android/Sdk
fish_add_path $JAVA_HOME/bin $ANDROID_HOME/platform-tools $ANDROID_HOME/cmdline-tools/latest/bin
