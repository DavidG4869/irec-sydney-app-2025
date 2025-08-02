# irec_sydney_app

A new Flutter project.

## BUILD For publish
flutter build ios --release --no-tree-shake-icons
flutter build apk --target-platform android-arm,android-arm64,android-x64 --split-per-abi --no-tree-shake-icons
flutter build appbundle --release --no-tree-shake-icons
