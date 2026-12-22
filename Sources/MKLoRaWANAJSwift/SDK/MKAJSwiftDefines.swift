//
//  MKAJSwiftDefines.swift
//  MKLoRaWANAJSwiftSDK
//
//  Created by aa on 2026/12/18.
//

import Foundation

// MARK: - 通知名

public extension Notification.Name {

    /// 设备连接状态变化通知
    static let mk_aj_peripheralConnectStateChangedNotification =
        Notification.Name("mk_aj_peripheralConnectStateChangedNotification")

    /// 蓝牙中心状态变化通知
    static let mk_aj_centralManagerStateChangedNotification =
        Notification.Name("mk_aj_centralManagerStateChangedNotification")

    /// 设备断开连接的类型通知
    ///
    /// After connecting the device, if no password is entered within one minute, it returns 0x01.
    /// After successful password change, it returns 0x02, the device has no data communication
    /// for three consecutive minutes, it returns 0x03, and the shutdown protocol is sent to make
    /// the device shut down and return 0x04. Reset the device, return 0x05.
    static let mk_aj_deviceDisconnectTypeNotification =
        Notification.Name("mk_aj_deviceDisconnectTypeNotification")
}

// MARK: - 枚举

/// 设备连接状态（对应 OC `mk_aj_centralConnectStatus`）
public enum MKAJSwiftCentralConnectStatus: Int, Sendable {
    /// 未知状态
    case unknow = 0
    /// 正在连接
    case connecting
    /// 连接成功
    case connected
    /// 连接失败
    case connectedFailed
    case disconnect
}

/// 蓝牙中心状态（对应 OC `mk_aj_centralManagerStatus`）
public enum MKAJSwiftCentralManagerStatus: Int, Sendable {
    /// 不可用
    case unable = 0
    /// 可用状态
    case enable
}

/// 磁铁开机方式选择（对应 OC `mk_aj_magnetTurnOnMethod`）
public enum MKAJSwiftMagnetTurnOnMethod: Int, Sendable {
    /// Multiple approaches
    case multipleApproaches = 0
    /// Continuous approach
    case continuousApproach
}

/// 低电百分比（对应 OC `mk_aj_lowPowerPrompt`）
public enum MKAJSwiftLowPowerPrompt: Int, Sendable {
    case tenPercent = 0
    case twentyPercent
    case thirtyPercent
    case fortyPercent
    case fiftyPercent
}

/// 太阳能充电自动开机时设备最低电量（对应 OC `mk_aj_minBatteryLevel`）
public enum MKAJSwiftMinBatteryLevel: Int, Sendable {
    case level5 = 0
    case level10
    case level20
    case level30
}

/// 充电优先级（对应 OC `mk_aj_charingPriority`）
public enum MKAJSwiftChargingPriority: Int, Sendable {
    case dc = 0
    case solar
}

/// 蓝牙扫描 PHY 模式（对应 OC `mk_aj_PHYMode`）
public enum MKAJSwiftPHYMode: Int, Sendable {
    /// 1M PHY (BLE 4.x)
    case ble4 = 0
    /// 1M PHY (BLE 5)
    case ble5
    /// 1M PHY (BLE 4.x + BLE 5)
    case ble4AndBle5
    /// Coded PHY(BLE 5)
    case codedBle5
}

/// NanoBeacon 广播类型（对应 OC `mk_aj_nanoBeaconAdvType`）
public enum MKAJSwiftNanoBeaconAdvType: Int, Sendable {
    case all = 0
    case norma
    case trigger
}

/// NanoBeacon 触发状态（对应 OC `mk_aj_nanoBeaconTriggerStatus`）
public enum MKAJSwiftNanoBeaconTriggerStatus: Int, Sendable {
    case all = 0
    case no
    case cutOff
    case button
    case btnAndCutOff
}

/// 设备工作模式（对应 OC `mk_aj_deviceMode`）
public enum MKAJSwiftDeviceMode: Int, Sendable {
    /// Standby mode
    case standbyMode = 0
    /// Periodic mode
    case periodicMode
    /// Timing mode
    case timingMode
    /// Motion Mode
    case motionMode
    /// Time-Segmented Mode
    case timeSegmentedMode
}

/// 定位策略（对应 OC `mk_aj_positioningStrategy`）
public enum MKAJSwiftPositioningStrategy: Int, Sendable {
    /// BLE
    case ble = 0
    /// GPS
    case gps
    /// BLE + GPS
    case bleAndGps_1
    /// BLE * GPS
    case bleAndGps_2
    /// BLE & GPS
    case bleAndGps_3
}

/// 过滤条件之间的关系（对应 OC `mk_aj_filterRelationship`）
public enum MKAJSwiftFilterRelationship: Int, Sendable {
    case null = 0
    case mac
    case advName
    case rawData
    case advNameAndRawData
    case macAndAdvNameAndRawData
    case advNameOrRawData
}

/// 按 TLM 版本过滤（对应 OC `mk_aj_filterByTLMVersion`）
public enum MKAJSwiftFilterByTLMVersion: Int, Sendable {
    /// Do not filter data.
    case null = 0
    /// Unencrypted TLM data.
    case version0
    /// Encrypted TLM data.
    case version1
}

/// 按其他条件过滤（对应 OC `mk_aj_filterByOther`）
public enum MKAJSwiftFilterByOther: Int, Sendable {
    /// Filter by A condition.
    case a = 0
    /// Filter by A & B condition.
    case ab
    /// Filter by A | B condition.
    case aOrB
    /// Filter by A & B & C condition.
    case abc
    /// Filter by (A & B) | C condition.
    case abOrC
    /// Filter by A | B | C condition.
    case aOrBOrC
}

/// 数据格式（对应 OC `mk_aj_dataFormat`）
public enum MKAJSwiftDataFormat: Int, Sendable {
    case das = 0
    case customer
}

/// 定位系统（对应 OC `mk_aj_positioningSystem`）
public enum MKAJSwiftPositioningSystem: Int, Sendable {
    case gps = 0
    case beidou
    case gpsAndBeidou
}

/// LoRaWAN 频段（对应 OC `mk_aj_loraWanRegion`）
public enum MKAJSwiftLoRaWANRegion: Int, Sendable {
    case as923 = 0
    case au915
    case eu868
    case kr920
    case in865
    case us915
    case ru864
    case as923_1
    case as923_2
    case as923_3
    case as923_4
}

/// LoRaWAN 入网方式（对应 OC `mk_aj_loraWanModem`）
public enum MKAJSwiftLoRaWANModem: Int, Sendable {
    case abp = 0
    case otaa
}

/// LoRaWAN 消息类型（对应 OC `mk_aj_loraWanMessageType`）
public enum MKAJSwiftLoRaWANMessageType: Int, Sendable {
    /// Non-acknowledgement frame.
    case unconfirmMessage = 0
    /// Confirm the frame.
    case confirmMessage
}

/// 蓝牙发射功率（对应 OC `mk_aj_txPower`）
public enum MKAJSwiftTxPower: Int, Sendable {
    /// -46dBm
    case neg46dBm = 0
    /// -40dBm
    case neg40dBm
    /// -28dBm
    case neg28dBm
    /// -22dBm
    case neg22dBm
    /// -20dBm
    case neg20dBm
    /// -18dBm
    case neg18dBm
    /// -16dBm
    case neg16dBm
    /// -14dBm
    case neg14dBm
    /// -12dBm
    case neg12dBm
    /// -10dBm
    case neg10dBm
    /// -9dBm
    case neg9dBm
    /// -8dBm
    case neg8dBm
    /// -7dBm
    case neg7dBm
    /// -6dBm
    case neg6dBm
    /// -5dBm
    case neg5dBm
    /// -4dBm
    case neg4dBm
    /// -3dBm
    case neg3dBm
    /// -2dBm
    case neg2dBm
    /// -1dBm
    case neg1dBm
    /// 0dBm
    case zero0dBm
    /// 1dBm
    case one1dBm
    /// 2dBm
    case two2dBm
    /// 3dBm
    case three3dBm
    /// 4dBm
    case four4dBm
    /// 5dBm
    case five5dBm
    /// 6dBm
    case six6dBm
    /// 7dBm
    case seven7dBm
    /// 8dBm
    case eight8dBm
}

/// 蓝牙定位机制（对应 OC `mk_aj_bluetoothFixMechanism`）
public enum MKAJSwiftBluetoothFixMechanism: Int, Sendable {
    case timePriority = 0
    case rssiPriority
}

/// 运动检测状态（对应 OC `mk_aj_detectionStatus`）
public enum MKAJSwiftDetectionStatus: Int, Sendable {
    case noMotionDetected = 0
    case motionDetected
    case all
}

/// 传感器灵敏度（对应 OC `mk_aj_sensorSensitivity`）
public enum MKAJSwiftSensorSensitivity: Int, Sendable {
    case low = 0
    case medium
    case high
    case all
}

/// 门磁状态（对应 OC `mk_aj_doorStatus`）
public enum MKAJSwiftDoorStatus: Int, Sendable {
    case close = 0
    case open
    case all
}

/// 延迟响应状态（对应 OC `mk_aj_delayResponseStatus`）
public enum MKAJSwiftDelayResponseStatus: Int, Sendable {
    case low = 0
    case medium
    case high
    case all
}

/// 静止检测采样率（对应 OC `mk_aj_idleDetectionSampleRate`）
public enum MKAJSwiftIdleDetectionSampleRate: Int, Sendable {
    case hz1 = 0
    case hz10
    case hz25
    case hz50
    case hz100
    case hz200
    case hz400
}

/// 倾角判定条件（对应 OC `mk_aj_tiltAngleJudgeRelationship`）
public enum MKAJSwiftTiltAngleJudgeRelationship: Int, Sendable {
    case x = 0
    case y
    case z
    case xy
    case xz
    case yz
    case xyz
    case xOrY
    case xOrZ
    case yOrZ
}

// MARK: - 协议

/// 指示灯开关状态（对应 OC `mk_aj_indicatorSettingsProtocol`）
public protocol MKAJSwiftIndicatorSettingsProtocol: AnyObject {
    var lowPower: Bool { get set }
    var broadcast: Bool { get set }
    var networkCheck: Bool { get set }
    var inFix: Bool { get set }
    var fixSuccessful: Bool { get set }
    var failToFix: Bool { get set }
}

/// 定时模式上报时间点（对应 OC `mk_aj_timingModeReportingTimePointProtocol`）
public protocol MKAJSwiftTimingModeReportingTimePointProtocol: AnyObject {
    /// 0~23
    var hour: Int { get set }
    /// 0-59
    var minuteGear: Int { get set }
}

/// 时间段模式的时间段设置（对应 OC `mk_aj_timeSegmentedModeTimePeriodSettingProtocol`）
public protocol MKAJSwiftTimeSegmentedModeTimePeriodSettingProtocol: AnyObject {
    /// 0~24
    var startHour: Int { get set }
    /// 0-59
    var startMinuteGear: Int { get set }
    /// 0~24
    var endHour: Int { get set }
    /// 0-59
    var endMinuteGear: Int { get set }
    /// Report Interval   30s - 86400s
    var interval: Int { get set }
}

// MARK: - Content Protocol

/// iBeacon 上报内容（对应 OC `mk_aj_beaconContentProtocol`）
public protocol MKAJSwiftBeaconContentProtocol: AnyObject {
    var uuid: Bool { get set }
    var major: Bool { get set }
    var minor: Bool { get set }
    /// Measured RSSI@1M
    var measured: Bool { get set }
}

/// UID 上报内容（对应 OC `mk_aj_uidContentProtocol`）
public protocol MKAJSwiftUIDContentProtocol: AnyObject {
    /// RSSI@0M
    var measured: Bool { get set }
    var namespaceID: Bool { get set }
    var instanceID: Bool { get set }
}

/// URL 上报内容（对应 OC `mk_aj_urlContentProtocol`）
public protocol MKAJSwiftURLContentProtocol: AnyObject {
    /// RSSI@0M
    var measured: Bool { get set }
    var url: Bool { get set }
}

/// TLM 上报内容（对应 OC `mk_aj_tlmContentProtocol`）
public protocol MKAJSwiftTLMContentProtocol: AnyObject {
    var version: Bool { get set }
    var battery: Bool { get set }
    var temperature: Bool { get set }
    var ADV_CNT: Bool { get set }
    var SEC_CNT: Bool { get set }
}

/// BXP-iBeacon 上报内容（对应 OC `mk_aj_bxpBeaconContentProtocol`）
public protocol MKAJSwiftBXPBeaconContentProtocol: MKAJSwiftBeaconContentProtocol {
    var txPower: Bool { get set }
    var advInterval: Bool { get set }
}

/// BXP-Device Info 上报内容（对应 OC `mk_aj_bxpDeviceInfoContentProtocol`）
public protocol MKAJSwiftBXPDeviceInfoContentProtocol: AnyObject {
    var txPower: Bool { get set }
    var rangingData: Bool { get set }
    var advInterval: Bool { get set }
    var battery: Bool { get set }
    var deviceProperty: Bool { get set }
    var switchStatus: Bool { get set }
    var firmwareVersion: Bool { get set }
    var deviceName: Bool { get set }
}

/// BXP-ACC 上报内容（对应 OC `mk_aj_bxpACCContentProtocol`）
public protocol MKAJSwiftBXPACCContentProtocol: AnyObject {
    var txPower: Bool { get set }
    var rangingData: Bool { get set }
    var advInterval: Bool { get set }
    var sampleRate: Bool { get set }
    var fullScale: Bool { get set }
    var motionThreshold: Bool { get set }
    var axisData: Bool { get set }
    var battery: Bool { get set }
}

/// BXP-T&H 上报内容（对应 OC `mk_aj_bxpTHContentProtocol`）
public protocol MKAJSwiftBXPTHContentProtocol: AnyObject {
    var txPower: Bool { get set }
    var rangingData: Bool { get set }
    var advInterval: Bool { get set }
    var temperature: Bool { get set }
    var humidity: Bool { get set }
    var battery: Bool { get set }
}

/// BXP-Button 上报内容（对应 OC `mk_aj_bxpButtonContentProtocol`）
public protocol MKAJSwiftBXPButtonContentProtocol: AnyObject {
    var frameType: Bool { get set }
    var statusFlag: Bool { get set }
    var triggerCount: Bool { get set }
    var deviceID: Bool { get set }
    var firmwareType: Bool { get set }
    var deviceName: Bool { get set }
    var fullScale: Bool { get set }
    var motionThreshold: Bool { get set }
    var axisData: Bool { get set }
    var temperature: Bool { get set }
    var rangingData: Bool { get set }
    var battery: Bool { get set }
    var txPower: Bool { get set }
}

/// NanoBeacon 上报内容（对应 OC `mk_aj_nanoBeaconProtocol`）
public protocol MKAJSwiftNanoBeaconProtocol: AnyObject {
    var mfgID: Bool { get set }
    var advType: Bool { get set }
    var voltage: Bool { get set }
    var temperature: Bool { get set }
    var secCnt: Bool { get set }
    var triggerStatus: Bool { get set }
}

/// BXP-T&S 上报内容（对应 OC `mk_aj_bxpTagContentProtocol`）
public protocol MKAJSwiftBXPTagContentProtocol: AnyObject {
    var sensorStatus: Bool { get set }
    var hallCount: Bool { get set }
    var motionCount: Bool { get set }
    var axisData: Bool { get set }
    var temperature: Bool { get set }
    var humidity: Bool { get set }
    var battery: Bool { get set }
    var tagID: Bool { get set }
    var deviceName: Bool { get set }
}

/// BXP-Tof 上报内容（对应 OC `mk_aj_bxpTofContentProtocol`）
public protocol MKAJSwiftBXPTofContentProtocol: AnyObject {
    var mfg: Bool { get set }
    var beacon: Bool { get set }
    var battery: Bool { get set }
    var ranging: Bool { get set }
    var user: Bool { get set }
    var subType: Bool { get set }
    var deviceName: Bool { get set }
}

/// BXP-Pir 上报内容（对应 OC `mk_aj_bxpPirContentProtocol`）
public protocol MKAJSwiftBXPPirContentProtocol: AnyObject {
    var pirDelayResponse: Bool { get set }
    var doorStatus: Bool { get set }
    var sensorSensitivity: Bool { get set }
    var sensorDetection: Bool { get set }
    var battery: Bool { get set }
    var major: Bool { get set }
    var minor: Bool { get set }
    var rssi1m: Bool { get set }
    var deviceName: Bool { get set }
}

/// Other Type 数据块（对应 OC `mk_aj_otherTypeBlockDataProtocol`）
public protocol MKAJSwiftOtherTypeBlockDataProtocol: AnyObject {
    /// The currently filtered data type, refer to the definition of different Bluetooth data types by the
    /// International Bluetooth Organization, 1 byte of hexadecimal data
    var dataType: String { get set }
    /// Data location to start filtering.1~29.
    var minIndex: Int { get set }
    /// Data location to end filtering.minIndex~29.
    var maxIndex: Int { get set }
}

/// BLE 过滤原始数据（对应 OC `mk_aj_BLEFilterRawDataProtocol`）
public protocol MKAJSwiftBLEFilterRawDataProtocol: AnyObject {
    /// The currently filtered data type, refer to the definition of different Bluetooth data types by the
    /// International Bluetooth Organization, 1 byte of hexadecimal data
    var dataType: String { get set }
    /// Data location to start filtering.
    var minIndex: Int { get set }
    /// Data location to end filtering.
    var maxIndex: Int { get set }
    /// The currently filtered content. If minIndex==0,maxIndex must be 0.The data length should be
    /// maxIndex-minIndex, if maxIndex=0&&minIndex==0, the item length is not checked whether it meets the
    /// requirements.MAX length:29 Bytes
    var rawData: String { get set }
}

// MARK: - Delegate

/// 扫描代理（对应 OC `mk_aj_centralManagerScanDelegate`）
public protocol MKAJSwiftCentralManagerScanDelegate: AnyObject {

    /// 扫描到新设备
    ///
    /// ```
    /// [
    ///   "rssi": -55,
    ///   "peripheral": CBPeripheral,
    ///   "deviceName": "LW008-MT",
    ///   "deviceType": "00",        // "00": LR1110  "10": L76
    ///   "txPower": -55,            // dBm
    ///   "deviceState": "0",        // 0 (Standby Mode), 1 (Timing Mode), 2 (Periodic Mode), 3 (Motion Mode)
    ///   "lowPower": false,         // 是否处于低电状态
    ///   "needPassword": true,
    ///   "idle": false,             // 设备是否处于空闲状态
    ///   "move": true,              // 从上一次 lora 上报到当前广播时刻是否有移动
    ///   "voltage": "3.333",        // V
    ///   "macAddress": "AA:BB:CC:DD:EE:FF",
    ///   "deveui": "XXXXXXXXXXXXXXXX",
    ///   "connectable": true
    /// ]
    /// ```
    func mk_aj_receiveDevice(_ deviceModel: [String: Any])
}

public extension MKAJSwiftCentralManagerScanDelegate {

    /// 开始扫描
    func mk_aj_startScan() {}

    /// 停止扫描
    func mk_aj_stopScan() {}
}

/// 设备存储数据代理（对应 OC `mk_aj_storageDataDelegate`）
public protocol MKAJSwiftStorageDataDelegate: AnyObject {
    func mk_aj_receiveStorageData(_ content: String)
}

/// 日志代理（对应 OC `mk_aj_centralManagerLogDelegate`）
public protocol MKAJSwiftCentralManagerLogDelegate: AnyObject {
    func mk_aj_receiveLog(_ deviceLog: String)
}

// MARK: - 错误构造

public enum MKAJSwiftError {

    /// 中心管理器错误（domain: com.moko.MPCentralManager）
    public static func centralManager(_ message: String) -> NSError {
        NSError(domain: "com.moko.MPCentralManager",
                code: -999,
                userInfo: ["errorInfo": message])
    }

    /// 通信任务超时错误（domain: com.moko.operationError）
    public static func operation(_ message: String) -> NSError {
        NSError(domain: "com.moko.operationError",
                code: -999,
                userInfo: ["errorInfo": message])
    }
}
