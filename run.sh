#!/usr/bin/env bash
# Compile semua file .java di src/ ke out/, lalu jalankan Main.
# Di Linux, prioritaskan JavaFX SDK Linux di javafx/lib/ jika tersedia agar tidak tertimpa JAR Windows di lib/.
set -e
cd "$(dirname "$0")"

if [ "$(uname -s)" = "Linux" ] && [ -f "javafx/lib/javafx.controls.jar" ]; then
    JFX=javafx/lib
else
    JFX=lib
fi

FX_COMPILE_OPTS=()
FX_RUN_OPTS=()
if [ -f "$JFX/javafx.controls.jar" ]; then
    FX_COMPILE_OPTS=(--module-path "$JFX" --add-modules javafx.controls)
    FX_RUN_OPTS=("${FX_COMPILE_OPTS[@]}" --enable-native-access=javafx.graphics)
fi

CP_LIBS=""
for jar in lib/*.jar; do
    [ -e "$jar" ] || continue
    case "$(basename "$jar")" in
        javafx*|jdk.jsobject.jar|jfx*) ;;
        *) CP_LIBS="${CP_LIBS:+$CP_LIBS:}$jar" ;;
    esac
done

rm -rf out
javac "${FX_COMPILE_OPTS[@]}" -cp "$CP_LIBS" -d out $(find src -name "*.java")
mkdir -p out/view && cp src/view/*.css out/view/
java -Dprism.verbose=true -Dprism.showdirty=true "${FX_RUN_OPTS[@]}" -cp "out${CP_LIBS:+:$CP_LIBS}" Main
