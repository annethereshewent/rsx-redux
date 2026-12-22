cd PSXMacIOSEmulator

sed -i '' "s/RustXcframework/RustXcframework4/g" Package.swift

cd Sources/PSXMacIOSEmulator

sed -i '' "s/RustXcframework/RustXcframework4/g" rsx-redux-macos-ios.swift
sed -i '' "s/RustXcframework/RustXcframework4/g" SwiftBridgeCore.swift

cd ../..

mv RustXcframework.xcframework RustXcframework4.xcframework

cd RustXcframework4.xcframework/ios-arm64/Headers

sed -i '' "s/RustXcframework/RustXcframework4/g" module.modulemap

mkdir RustXcframework4
mv rsx-redux-macos-ios.h ./RustXcframework4/rsx-redux-macos-ios.h
mv module.modulemap ./RustXcframework4/module.modulemap
mv SwiftBridgeCore.h ./RustXcframework4/SwiftBridgeCore.h

cd ../..

cd ios-arm64_x86_64-simulator/Headers

sed -i '' "s/RustXcframework/RustXcframework4/g" module.modulemap

mkdir RustXcframework4
mv rsx-redux-macos-ios.h ./RustXcframework4/rsx-redux-macos-ios.h
mv module.modulemap ./RustXcframework4/module.modulemap
mv SwiftBridgeCore.h ./RustXcframework4/SwiftBridgeCore.h

cd ../..

cd macos-arm64_x86_64/headers

sed -i '' "s/RustXcframework/RustXcframework4/g" module.modulemap

mkdir RustXcframework4
mv rsx-redux-macos-ios.h ./RustXcframework4/rsx-redux-macos-ios.h
mv module.modulemap ./RustXcframework4/module.modulemap
mv SwiftBridgeCore.h ./RustXcframework4/SwiftBridgeCore.h

