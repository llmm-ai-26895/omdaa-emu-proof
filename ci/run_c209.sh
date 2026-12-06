# OmdaaChat 2.0.9 candidate: fresh-install enrollment test against STAGING (dummy staging code), then codefree RC fresh install.
mkdir -p out; sha256sum test/chat209stg.apk | tee out/sha.txt
adb shell wm size | tee out/size.txt
adb uninstall app.omdaachat >/dev/null 2>&1
adb install -r test/chat209stg.apk | tee out/install.txt
adb shell pm grant app.omdaachat android.permission.POST_NOTIFICATIONS
adb logcat -c
adb shell am start -n app.omdaachat/.MainActivity | tee out/start.txt; sleep 4
adb exec-out screencap -p > out/a1.png
sleep 20
adb exec-out screencap -p > out/a2.png
adb shell uiautomator dump /sdcard/u.xml >/dev/null; adb shell cat /sdcard/u.xml > out/ua2.xml
sed -E 's/></>\n</g' out/ua2.xml | grep -o 'text="[^"]*"' | grep -v 'text=""' | head -20 | tee out/ua2.txt
sleep 15
adb exec-out screencap -p > out/a3.png
adb shell uiautomator dump /sdcard/u.xml >/dev/null; adb shell cat /sdcard/u.xml > out/ua3.xml
sed -E 's/></>\n</g' out/ua3.xml | grep -o 'text="[^"]*"' | grep -v 'text=""' | head -20 | tee out/ua3.txt
adb logcat -d | grep -iE "FATAL|AndroidRuntime|NoClassDef" | head -5 | tee out/crashes_a.txt; echo scan-a-done >> out/crashes_a.txt
adb shell dumpsys package app.omdaachat | grep -E "versionName|versionCode" | tee out/ver.txt
echo done
