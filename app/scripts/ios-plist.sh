#!/usr/bin/env bash
# Adds the iOS permission texts Apple requires (Face ID, mic for voice rooms, notifications).
set -euo pipefail
P=ios/App/App/Info.plist
/usr/libexec/PlistBuddy -c "Add :NSFaceIDUsageDescription string 'نستخدم بصمة الوجه لقفل نخلتي وحماية خصوصيتك.'" "$P" || true
/usr/libexec/PlistBuddy -c "Add :NSMicrophoneUsageDescription string 'نحتاج المايك عشان تتكلم في التجمّعات الصوتية مع مجموعتك.'" "$P" || true
/usr/libexec/PlistBuddy -c "Add :ITSAppUsesNonExemptEncryption bool false" "$P" || true
/usr/libexec/PlistBuddy -c "Add :CFBundleDevelopmentRegion string ar" "$P" || true
