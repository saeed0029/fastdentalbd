FAST DENTAL CARE - OFFLINE ANDROID PROJECT (SOURCE, NOT AN APK)
=========================================================

এই ZIP ফাইলটি Android Studio প্রজেক্ট। এটি সরাসরি মোবাইলে ইনস্টল করার APK নয়।
এই ChatGPT পরিবেশে Android SDK/Gradle build tools নেই, তাই APK compile ও Android ফোনে টেস্ট সম্ভব হয়নি।

APK কীভাবে বানাবেন (Windows কম্পিউটারে):
1) Android Studio ইনস্টল করুন (প্রথমবার ইন্টারনেট লাগবে)।
2) এই ZIP Extract করুন। Android Studio > Open > Fast_Dental_Care_Android_Offline_Project ফোল্ডার নির্বাচন করুন।
3) Android Gradle Plugin/SDK install/sync complete করুন (প্রথম build-এ ইন্টারনেট লাগতে পারে)।
4) Build > Build Bundle(s) / APK(s) > Build APK(s)।
5) APK পাবেন: app\build\outputs\apk\debug\app-debug.apk
6) APK মোবাইলে কপি করে ইনস্টল করুন (বিশ্বাসযোগ্য নিজস্ব ডিভাইসে)।

APK-র কাজের ধরন:
- Offline: ইন্টারনেট বা clinic LAN লাগে না। AndroidManifest-এ INTERNET permission নেই।
- Main PC-র PHP/SQLite database-এর সঙ্গে কোন sync নেই; ডেটা দুই জায়গায় আলাদা।
- প্রথমবার চালু করলে রোগী এবং ল্যাব কাজের তালিকা খালি থাকবে; নতুন password বানাতে হবে।
- ফোনের app-private storage-এ JSON ডেটা থাকবে; ডিভাইসের লক ও backup রাখুন।
- ফোনের camera, image upload এবং Android Print > Save as PDF ব্যবহারের ব্যবস্থা আছে।
- html2pdf-ভিত্তিক Download PDF functions মূল JS-এ আছে, কিন্তু html2pdf library
  নেই; এ ধরনের button কাজ নাও করতে পারে। Print দিয়ে Save as PDF ব্যবহার করুন।
- LAN server থেকে রোগীর existing data স্বয়ংক্রিয়ভাবে এই app-এ আসবে না।
- ফোন হারালে/uninstall করলে ডেটা মুছে যেতে পারে। নিয়মিত Export Backup করুন।
- Camera, PDF, printing, and browser screens have NOT been tested on Android hardware.
- Original desktop HTML is unchanged; only a separate offline copy is inside this project.

সতর্কতা:
এই test/prototype offline app-এ পাসওয়ার্ড plaintext JSON-এ থাকে (source software-এর local mode-এ যেমন ছিল)।
প্রকৃত রোগীর সংবেদনশীল তথ্য ব্যবহারের আগে সফটওয়্যার security audit ও ফোনে বাস্তব পরীক্ষা জরুরি।
Uninstall করার আগে অবশ্যই backup export করুন।

ওয়েব ফাইল (তথ্য হিসেবে): app/src/main/assets/index.html
কোনও PHP/SQLite LAN configuration দরকার নেই।

অন্যভাবে APK Build (GitHub Actions):
- প্রজেক্টটি private GitHub repository-তে upload করুন।
- Repository > Actions > Build offline Android APK > Run workflow।
- সফল হলে Artifacts থেকে FastDentalCare-Offline-debug-APK ডাউনলোড করুন।
- GitHub-এ আসল রোগীর ডেটা বা database upload করবেন না। এই প্রজেক্টে সেগুলো নেই।
- প্রথম build-এ ইন্টারনেট প্রয়োজন; তৈরি APK অফলাইনে কাজ করার জন্য ডিজাইন করা।
