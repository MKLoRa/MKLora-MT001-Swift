# MT001 iOS SDK & UI Guide (Swift)

* This package only supports devices based on MT001.
* It is the Swift version of the Objective-C module `MKLoRaWAN-AJ`, and contains **both the SDK layer and the UI layer**.

## Contents

| Folder | Description |
| --- | --- |
| `Sources/MKLoRaWANAJSwift/SDK` | SDK layer: scanning, connection, data reading and device configuration |
| `Sources/MKLoRaWANAJSwift/Common` | Shared objects: bundle resource, connect model, cloud service injection point, notification names |
| `Sources/MKLoRaWANAJSwift/Pages` | UI layer: scan page, tab bar page, general/device/LoRa settings pages |
| `Sources/MKLoRaWANAJSwift/Assets` | Image resources (`aj_*`) |

## Design instructions

* We divide the communications between SDK and devices into two stages: Scanning stage, Connection stage.
* For ease of understanding, let's take a look at the related classes and the relationships between them.

`MKAAJSwiftCentralManager`: global manager, check system's bluetooth status, listen status changes, the most important is scan and connect to devices;

`MKAAJSwiftInterface`: when the device is successfully connected, the device data can be read through the interfaces in `MKAAJSwiftInterface+Read.swift`;

`MKAAJSwiftInterface` (Config): when the device is successfully connected, you can configure the device through the interfaces in `MKAAJSwiftInterface+Config.swift`;

## Scanning Stage

In this stage, `MKAAJSwiftCentralManager` will scan and analyze the advertisement data of MT001 devices.

Each scanned device is reported as a dictionary:

```swift
[
    "rssi": -55,                        // Int, RSSI
    "peripheral": CBPeripheral,         // the peripheral, use it to connect
    "deviceName": "MT001",           // String, local name
    "deviceType": "00",                 // String, "00": LR1110, "10": L76
    "txPower": -55,                     // Int (dBm), may be "" if not advertised
    "voltage": "3.333",                 // String, V
    "triggerMode": "1",                 // String
    "lowPower": false,                  // Bool, low power status
    "needPassword": true,               // Bool, whether a password is required to connect
    "macAddress": "AA:BB:CC:DD:EE:FF",  // String
    "connectable": true                 // Bool
]
```

## Connection Stage

The device broadcast information includes whether a password is required when connecting.

1. Enter the password to connect, then call the following method to connect:
   `connectPeripheral(_:password:sucBlock:failedBlock:)`
2. You do not need to enter a password to connect, call the following method to connect:
   `connectPeripheral(_:sucBlock:failedBlock:)`

# Get Started

### Development environment:

* Xcode 16 or higher;
* iOS 18.0 or higher (the package declares `platforms: [.iOS(.v18)]`).

### Import to Project

Swift Package Manager

`MKLoRaWANAJSwift` is available through Swift Package Manager. Add the following line to your `Package.swift` dependencies:

```swift
.package(url: "https://github.com/MKLoRa/MKLora-MT001-Swift.git", branch: "main")
```

Or add it via Xcode: File → Add Package Dependencies... and enter the repository URL.

Then import the module:

```swift
import MKLoRaWANAJSwift
```

Add the bluetooth usage description to your `Info.plist`:

```xml
<key>NSBluetoothAlwaysUsageDescription</key>
<string>Bluetooth is required to communicate with the device.</string>
```

## Dependencies

| Package | Purpose |
| --- | --- |
| `MKSwiftBleModule` | BLE base central manager |
| `MKBaseSwiftModule` | Macros / helpers (font, color, layout, validation) |
| `MKSwiftCustomUI` | Base view controller, base table view, cells, alert, picker, HUD |
| `MKLoRaSwiftCommonModule` | Shared LoRa pages (LoRa, LoRa settings, BLE settings, device info, debugger, OTA, about) |
| `SnapKit` | Auto layout |
| `IQKeyboardManagerSwift` | Keyboard avoiding (replaces `MLInputDodger`) |

## Start Developing (SDK)

### Get the shared instance of the manager

```swift
let manager = MKAAJSwiftCentralManager.shared
```

#### 1. Start scanning task to find devices around you

Set the scan delegate and implement the related delegate methods:

```swift
manager.delegate = self
```

```swift
extension ViewController: MKAAJSwiftCentralManagerScanDelegate {

    func mk_aj_receiveDevice(_ deviceModel: [String: Any]) {
        // deviceModel is described in "Scanning Stage"
    }

    func mk_aj_startScan() {}

    func mk_aj_stopScan() {}
}
```

Start / stop scanning:

```swift
manager.startScan()
manager.stopScan()
```

#### 2. Connect to device

```swift
/// Connect device function
/// - Parameters:
///   - peripheral: peripheral
///   - password: Device connection password, 8 characters long ascii code
public func connectPeripheral(_ peripheral: CBPeripheral?,
                              password: String,
                              sucBlock: @escaping (CBPeripheral) -> Void,
                              failedBlock: @escaping (Error) -> Void)

/// Connect device function (no password)
public func connectPeripheral(_ peripheral: CBPeripheral?,
                              sucBlock: @escaping (CBPeripheral) -> Void,
                              failedBlock: @escaping (Error) -> Void)
```

```swift
let peripheral = deviceModel["peripheral"] as? CBPeripheral
MKAAJSwiftCentralManager.shared.connectPeripheral(peripheral,
                                                 password: "12345678",
                                                 sucBlock: { peripheral in
    // connected
}, failedBlock: { error in
    // (error as NSError).userInfo["errorInfo"]
})
```

Disconnect the device:

```swift
MKAAJSwiftCentralManager.shared.disconnect()
```

#### 3. Get state

```swift
// .enable / .unable
let status = MKAAJSwiftCentralManager.shared.centralStatus()

// .unknow / .connecting / .connected / .connectedFailed / .disconnect
let connectStatus = MKAAJSwiftCentralManager.shared.connectStatus
```

Notifications:

* `mk_aj_centralManagerStateChangedNotification` — the bluetooth status of the phone changes.
* `mk_aj_peripheralConnectStateChangedNotification` — the device connection status changes.
* `mk_aj_deviceDisconnectTypeNotification` — the disconnect reason, read `userInfo["type"]`:

```swift
@objc private func disconnectTypeNotification(_ note: Notification) {
    let type = note.userInfo?["type"] as? String
    /*
     After connecting the device, if no password is entered within one minute, it returns 0x01.
     The device has no data communication for three consecutive minutes, it returns 0x02,
     and the shutdown protocol is sent to make the device shut down and return 0x03.
     Reset the device, return 0x04. After successful password change, it returns 0x05.
     */
}
```

#### 4. Monitor the log of device operation

```swift
let success = MKAAJSwiftCentralManager.shared.notifyLogData(true)
MKAAJSwiftCentralManager.shared.logDelegate = self
```

```swift
extension ViewController: MKAAJSwiftCentralManagerLogDelegate {

    func mk_aj_receiveLog(_ deviceLog: String) {
        // deviceLog is an ASCII string.
    }
}
```

#### 5. Read data from the device

All read interfaces are declared in `MKAAJSwiftInterface+Read.swift`. Every interface uses the same callback style:

```swift
MKAAJSwiftInterface.aj_readDeviceModel(sucBlock: { returnData in
    if let result = returnData as? [String: Any],
       let data = result["result"] as? [String: Any] {
        print(data)
    }
}, failedBlock: { error in
    // handle error
})
```

```swift
// Read the mac address: {"macAddress": "AA:BB:CC:DD:EE:FF"}
MKAAJSwiftInterface.aj_readMacAddress(sucBlock: { returnData in
}, failedBlock: { error in
})

// Read the alarm reporting data logic by alarm type
MKAAJSwiftInterface.aj_readAlarmReportingDataLogic(.type1, sucBlock: { returnData in
}, failedBlock: { error in
})
```

Read interfaces are grouped as follows (the full list and the returned dictionary of each interface are documented in the source file):

| Group | Count | Examples |
| --- | --- | --- |
| Device Service Information | 5 | `aj_readDeviceModel`, `aj_readFirmware`, `aj_readHardware`, `aj_readSoftware`, `aj_readManufacturer` |
| System | 11 | `aj_readMacAddress`, `aj_readTimeZone`, `aj_readHeartbeatInterval`, `aj_readIndicatorSettings`, `aj_readMagnetTurnOnMethod` |
| Battery | 12 | `aj_readBatteryVoltage`, `aj_readLowPowerPayloadStatus`, `aj_readLowPowerAlarmVoltageThreshold` |
| Bluetooth | 7 | `aj_readAdvInterval`, `aj_readTxPower`, `aj_readDeviceName`, `aj_readConnectationNeedPassword` |
| LoRaWAN | 21 | `aj_readLorawanRegion`, `aj_readLorawanModem`, `aj_readLorawanDEVEUI`, `aj_readLorawanAPPEUI`, `aj_readLorawanAPPKEY`, `aj_readLorawanCH`, `aj_readLorawanDR` |
| Alarm | 9 | `aj_readAlarmFunctionSwitch`, `aj_readAlarmReportInterval`, `aj_readAlarmReportingDataLogic`, `aj_readAlarmExitLongPressTime` |

#### 6. Configure the device

All configuration interfaces are declared in `MKAAJSwiftInterface+Config.swift`:

```swift
MKAAJSwiftInterface.aj_configDeviceName("MT001", sucBlock: {
    // success
}, failedBlock: { error in
    // failure
})

MKAAJSwiftInterface.aj_configLorawanRegion(.eu868, sucBlock: {
}, failedBlock: { error in
})
```

## Start Developing (UI)

### Entry point

`MKAAJSwiftModuleRouter` replaces the Objective-C `CTMediator` target:

```swift
// Scan page (the root page of the module)
let scanController = MKAAJSwiftModuleRouter.scanController()

// About page
let aboutController = MKAAJSwiftModuleRouter.aboutController()
```

Or create it directly:

```swift
let controller = MKAAJSwiftScanController()
let navController = MKSwiftBaseNavigationController(rootViewController: controller)
window?.rootViewController = navController
```

### Page flow

```
MKAAJSwiftScanController
        │  (password verification + connect)
        ▼
MKAAJSwiftTabBarController
        ├── LORA    : MKLoRaSwiftController      + MKAAJSwiftLoRaPageModel
        ├── GENERAL : MKAAJSwiftGeneralController  → Alarm Report Settings / Bluetooth Settings
        └── DEVICE  : MKAAJSwiftDeviceSettingController
                       ├── Battery Consumption Information
                       ├── Indicator Settings
                       ├── On/Off Settings
                       ├── Debugger Mode
                       ├── Firmware Update (DFU)
                       └── Selftest (triple tap on the device information area)
```

Pages implemented in this package:

| Page | Controller |
| --- | --- |
| Scan | `MKAAJSwiftScanController` |
| Tab bar | `MKAAJSwiftTabBarController` |
| General settings | `MKAAJSwiftGeneralController` |
| Device settings | `MKAAJSwiftDeviceSettingController` |
| Alarm report settings | `MKAAJSwiftAlarmReportSettingsController` |
| Alarm type settings (V1.0.7+) | `MKAAJSwiftAlarmTypeSettingsV107Controller` |
| Alarm type settings | `MKAAJSwiftAlarmTypeSettingsController` |
| Battery consumption | `MKAAJSwiftBatteryConsumptionController` |
| Indicator settings | `MKAAJSwiftIndicatorSettingsController` |
| On/Off settings | `MKAAJSwiftOnOffSettingsController` |
| Message type | `MKAAJSwiftMessageTypeController` |
| Selftest | `MKAAJSwiftSelftestController` |

Pages shared with other LoRa products come from `MKLoRaSwiftCommonModule`, for example
`MKLoRaSwiftController`, `MKLoRaSwiftFullSettingController`, `MKLoRaSwiftApplicationController`,
`MKLoRaSwiftBleSettingsController`, `MKLoRaSwiftDeviceInfoController`, `MKLoRaSwiftDebuggerController`
and `MKLoRaSwiftUpdateController`. Each of them accepts a `pageProtocol` object that is implemented by
this package (`MKAAJSwiftLoRaPageModel`, `MKAAJSwiftLoRaSettingModel`, `MKAAJSwiftLoRaAppSettingModel`,
`MKAAJSwiftBleSettingsModel`, `MKAAJSwiftDeviceInfoModel`, `MKAAJSwiftDebuggerModel`, `MKAAJSwiftUpdateModel`).

### Cloud service (MOKO IoT DM)

The Objective-C module depends on `MKIoTDM_iOS` for login and for creating devices on the cloud.
The Swift package does not bundle that module; instead the capability is injected:

```swift
MKAAJSwiftCloudService.shared.service = MyCloudService()
```

`MKAAJSwiftCloudServiceProtocol` requires `account`, `isLoggedIn`, `showLogin(from:completion:)`,
`showLogout(from:completion:)` and `addLoRaDevice(params:sucBlock:failedBlock:)`.
When no implementation is injected, the LoRa settings page works in "not logged in" mode and
`Server Platform` related operations report an error.

### Keyboard handling

`MLInputDodger` is replaced by `IQKeyboardManagerSwift`. Pages that contain text fields call
`MKLoRaSwiftKeyboardManager.registerDodgeView(view)` in `viewDidLoad`, the same way as
`MKLoRaSwiftCommonModule`.

## Migration notes (Objective-C → Swift)

| Objective-C | Swift |
| --- | --- |
| `MKADCentralManager` | `MKAAJSwiftCentralManager` |
| `MKADInterface` / `MKADInterface+MKADConfig` | `MKAAJSwiftInterface` / `MKAAJSwiftInterface+Config` |
| `MKADXxxController` / `Model` / `Cell` | `MKAAJSwiftXxxController` / `Model` / `Cell` |
| `protocol` property of a controller | `pageProtocol` |
| `LOADICON(@"MKLoRaWAN-AJ", ..., @"aj_xxxIcon.png")` | `MKAAJSwiftResource.icon(name: "aj_xxxIcon")` |
| `CTMediator` target `Target_LoRaWANAD_Module` | `MKAAJSwiftModuleRouter` |
| `MKADTabBarController.delegate` | `MKAAJSwiftTabBarController.adDelegate` |
| `MKIoTDM_iOS` | `MKAAJSwiftCloudService` injection point |
| `MLInputDodger` | `IQKeyboardManagerSwift` |
| Masonry | SnapKit |

## Changelog

### 1.0.0

* First Swift release, converted from the Objective-C module `MKLoRaWAN-AJ`.
* SDK layer: 121 interfaces, 78 read operations and 74 configuration branches.
* UI layer: scan page, tab bar page and all MT001 specific settings pages.
