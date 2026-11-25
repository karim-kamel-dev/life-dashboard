W=$(adb shell wm size | grep -oE '[0-9]+x[0-9]+' | tail -1); WW=${W%x*}; HH=${W#*x}
echo "$W" > t36/size_used.txt
Y=$((HH*92/100))
i=0
for fx in 100 300 500 700 900; do
  i=$((i+1))
  adb shell input tap $((WW*fx/1000)) $Y
  sleep 2
  adb exec-out screencap -p > t36/tab_$i.png
done
adb shell input tap $((WW*100/1000)) $Y
sleep 2
adb shell input tap $((WW/2)) $((HH*28/100))
sleep 3
adb exec-out screencap -p > t36/4_keyboard.png
adb shell input keyevent KEYCODE_BACK
adb install -r app/build/outputs/apk/androidTest/debug/app-debug-androidTest.apk
adb shell am instrument -w -r dev.karim.lifedashboard.test/androidx.test.runner.AndroidJUnitRunner > t36/instrument.txt || echo TESTS_FAILED > t36/failed
adb exec-out screencap -p > t36/5_after_tests.png
