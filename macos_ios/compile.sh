rm -rf PSXMacIOSEmulator
./build-rust.sh
swift-bridge-cli create-package \
 --bridges-dir ./generated \
 --out-dir PSXMacIOSEmulator \
 --ios target/aarch64-apple-ios/release/librsx_redux_macos_ios.a \
 --simulator target/universal-ios/release/librsx_redux_macos_ios.a \
 --macos target/universal-macos/release/librsx_redux_macos_ios.a \
 --name PSXMacIOSEmulator
./rsx-redux.sh