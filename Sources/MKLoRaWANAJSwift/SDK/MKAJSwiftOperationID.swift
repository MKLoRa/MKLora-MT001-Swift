//
//  MKAJSwiftOperationID.swift
//  MKLoRaWANAJSwiftSDK
//
//  Created by aa on 2026/12/21.
//

import Foundation

/// 通信任务 ID（对应 OC `mk_aj_taskOperationID`）
public enum MKAJSwiftTaskOperationID: Int, CaseIterable, Sendable {
    case `default` = 0
    /// 读取产品型号
    case readDeviceModel = 1
    /// 读取固件版本
    case readFirmware = 2
    /// 读取硬件类型
    case readHardware = 3
    /// 读取软件版本
    case readSoftware = 4
    /// 读取厂商信息
    case readManufacturer = 5
    /// 读取产品类型
    case readDeviceType = 6
    /// 读取mac地址
    case readMacAddress = 7
    /// 读取时区
    case readTimeZone = 8
    /// 读取设备心跳间隔
    case readHeartbeatInterval = 9
    /// 读取指示灯开关状态
    case readIndicatorSettings = 10
    /// 读取磁铁开机方式选择
    case readMagnetTurnOnMethod = 11
    /// 读取霍尔关机功能
    case readHallPowerOffStatus = 12
    /// 读取关机信息上报状态
    case readShutdownPayloadStatus = 13
    /// 读取三轴唤醒条件
    case readThreeAxisWakeupConditions = 14
    /// 读取运动检测判断条件
    case readThreeAxisMotionParameters = 15
    /// 读取三轴传感器总开关
    case readThreeAxisSensorStatus = 16
    /// 读取电池电量
    case readBatteryVoltage = 17
    /// 读取产测状态
    case readPCBAStatus = 18
    /// 读取自检故障原因
    case readSelftestStatus = 19
    /// 读取光照
    case readLightIlluminationIntensity = 20
    /// 读取电池电量消耗
    case readBatteryInformation = 21
    /// 读取上一周期电池电量消耗
    case readLastCycleBatteryInformation = 22
    /// 读取所有周期电池电量消耗
    case readAllCycleBatteryInformation = 23
    /// 读取低电百分比
    case readLowPowerPrompt = 24
    /// 读取低电触发心跳开关状态
    case readLowPowerPayloadStatus = 25
    /// 读取低电状态下低电信息包上报间隔
    case readLowPowerPayloadInterval = 26
    /// 读取充电自动开机功能
    case readAutoPowerOnAfterCharging = 27
    /// 读取LORA低电判定条件-电压值
    case readLowPowerLoRaVoltageThreshold = 28
    /// 读取LORA低电判定条件-最小采样间隔
    case readLowPowerLoRaMinSampleInterval = 29
    /// 读取LORA低电判定条件-连续采样次数
    case readLowPowerLoRaSampleTimes = 30
    /// 读取GPS低电判定条件-电压值
    case readLowPowerGPSVoltageThreshold = 31
    /// 读取GPS低电判定条件-最小采样间隔
    case readLowPowerGPSMinSampleInterval = 32
    /// 读取GPS低电判定条件-连续采样次数
    case readLowPowerGPSSampleTimes = 33
    /// 读取太阳能充电自动开机时设备最低电量
    case readMinBatteryLevel = 34
    /// 读取充电优先级
    case readChargingPriority = 35
    /// 读取连接是否需要密码
    case readConnectationNeedPassword = 36
    /// 读取连接密码
    case readPassword = 37
    /// 读取蓝牙广播超时时间
    case readBroadcastTimeout = 38
    /// 读取Beacon模式开关
    case readBeaconStatus = 39
    /// 读取广播间隔
    case readAdvInterval = 40
    /// 读取蓝牙TX Power
    case readTxPower = 41
    /// 读取广播名称
    case readDeviceName = 42
    /// 读取工作模式
    case readWorkMode = 43
    /// 读取待机模式定位策略
    case readStandbyModePositioningStrategy = 44
    /// 读取定期模式定位策略
    case readPeriodicModePositioningStrategy = 45
    /// 读取定期模式上报间隔
    case readPeriodicModeReportInterval = 46
    /// 读取定时模式定位策略
    case readTimingModePositioningStrategy = 47
    /// 读取定时模式时间点
    case readTimingModeReportingTimePoint = 48
    /// 读取运动模式-运动开始事件信息开关
    case readMotionModeEventsNotifyEventOnStart = 49
    /// 读取运动模式-运动开始定位开关
    case readMotionModeEventsFixOnStart = 50
    /// 读取运动开始定位策略
    case readMotionModePosStrategyOnStart = 51
    /// 读取运动开始定位上报次数
    case readMotionModeNumberOfFixOnStart = 52
    /// 读取运动模式-运动中事件信息开关
    case readMotionModeEventsNotifyEventInTrip = 53
    /// 读取运动模式-运动中定位开关
    case readMotionModeEventsFixInTrip = 54
    /// 读取运动中定位策略
    case readMotionModePosStrategyInTrip = 55
    /// 读取运动中定位间隔
    case readMotionModeReportIntervalInTrip = 56
    /// 读取运动模式-运动结束事件信息开关
    case readMotionModeEventsNotifyEventOnEnd = 57
    /// 读取运动模式-运动结束定位开关
    case readMotionModeEventsFixOnEnd = 58
    /// 读取运动结束定位策略
    case readMotionModePosStrategyOnEnd = 59
    /// 读取运动结束定位间隔
    case readMotionModeReportIntervalOnEnd = 60
    /// 读取运动结束定位次数
    case readMotionModeNumberOfFixOnEnd = 61
    /// 读取运动结束判断时间
    case readMotionModeTripEndTimeout = 62
    /// 读取运动模式-静止定位开关
    case readMotionModeEventsFixOnStationaryState = 63
    /// 读取运动静止状态定位策略
    case readPosStrategyOnStationary = 64
    /// 读取运动禁止状态上报间隔
    case readReportIntervalOnStationary = 65
    /// 读取定时+定期模式-定位策略
    case readTimeSegmentedModeStrategy = 66
    /// 读取定时+定期模式-定时时间段
    case readTimeSegmentedModeTimePeriodSetting = 67
    /// 读取扫描PHY过滤
    case readScanningPHYType = 68
    /// 读取RSSI过滤规则
    case readRssiFilterValue = 69
    /// 读取广播内容过滤逻辑
    case readFilterRelationship = 70
    /// 读取过滤设备类型开关
    case readFilterTypeStatus = 71
    /// 读取精准过滤MAC开关
    case readFilterByMacPreciseMatch = 72
    /// 读取反向过滤MAC开关
    case readFilterByMacReverseFilter = 73
    /// 读取MAC过滤列表
    case readFilterMACAddressList = 74
    /// 读取精准过滤ADV Name开关
    case readFilterByAdvNamePreciseMatch = 75
    /// 读取反向过滤ADV Name开关
    case readFilterByAdvNameReverseFilter = 76
    /// 读取ADV Name过滤列表
    case readFilterAdvNameList = 77
    /// 读取iBeacon类型过滤开关
    case readFilterByBeaconStatus = 78
    /// 读取iBeacon类型Major范围
    case readFilterByBeaconMajorRange = 79
    /// 读取iBeacon类型Minor范围
    case readFilterByBeaconMinorRange = 80
    /// 读取iBeacon类型UUID
    case readFilterByBeaconUUID = 81
    /// 读取UID类型过滤开关
    case readFilterByUIDStatus = 82
    /// 读取UID类型过滤的Namespace ID
    case readFilterByUIDNamespaceID = 83
    /// 读取UID类型过滤的Instance ID
    case readFilterByUIDInstanceID = 84
    /// 读取URL类型过滤开关
    case readFilterByURLStatus = 85
    /// 读取URL过滤的内容
    case readFilterByURLContent = 86
    /// 读取TLM过滤开关
    case readFilterByTLMStatus = 87
    /// 读取TLM过滤类型
    case readFilterByTLMVersion = 88
    /// 读取BXP-iBeacon类型过滤开关
    case readFilterByBXPBeaconStatus = 89
    /// 读取BXP-iBeacon类型Major范围
    case readFilterByBXPBeaconMajorRange = 90
    /// 读取BXP-iBeacon类型Minor范围
    case readFilterByBXPBeaconMinorRange = 91
    /// 读取BXP-iBeacon类型UUID
    case readFilterByBXPBeaconUUID = 92
    /// 读取BeaconX Pro-ACC设备过滤开关
    case readBXPAccFilterStatus = 93
    /// 读取BeaconX Pro-T&H设备过滤开关
    case readBXPTHFilterStatus = 94
    /// 读取BXP-DeviceInfo过滤条件开关
    case readBXPDeviceInfoFilterStatus = 95
    /// 读取BXP-Button过滤条件开关
    case readBXPButtonFilterStatus = 96
    /// 读取BXP-Button报警过滤开关
    case readBXPButtonAlarmFilterStatus = 97
    /// 读取BXP-T&S TagID类型开关
    case readFilterByBXPTagIDStatus = 98
    /// 读取BXP-T&S TagID类型精准过滤tagID开关
    case readPreciseMatchTagIDStatus = 99
    /// 读取读取BXP-T&S TagID类型反向过滤tagID开关
    case readReverseFilterTagIDStatus = 100
    /// 读取BXP-T&S TagID过滤规则
    case readFilterBXPTagIDList = 101
    /// 读取BXP-TOF设备过滤开关
    case readFilterBXPTofStatus = 102
    /// 读取BXP-TOF设备过滤MFG code
    case readFilterBXPTofMfgCodeList = 103
    /// 读取PIR过滤开关
    case readFilterByPirStatus = 104
    /// 读取PIR设备过滤sensor_detection_status
    case readFilterByPirDetectionStatus = 105
    /// 读取PIR设备过滤sensor_sensitivity
    case readFilterByPirSensorSensitivity = 106
    /// 读取PIR设备过滤door_status
    case readFilterByPirDoorStatus = 107
    /// 读取PIR设备过滤delay_response_status
    case readFilterByPirDelayResponseStatus = 108
    /// 读取PIR设备Major过滤范围
    case readFilterByPirMajorRange = 109
    /// 读取PIR设备Minor过滤范围
    case readFilterByPirMinorRange = 110
    /// 读取NanoBeaconInfo类型过滤开关
    case readFilterByNanoBeaconStatus = 111
    /// 读取NanoBeaconInfo类型过滤ADV TYPE
    case readFilterByNanoBeaconAdvType = 112
    /// 读取NanoBeaconInfo类型过滤Trigger Status
    case readFilterByNanoBeaconTriggerStatus = 113
    /// 读取Other过滤条件开关
    case readFilterByOtherStatus = 114
    /// 读取iBeacon上报内容
    case readBeaconContent = 115
    /// 读取UID上报内容
    case readUIDContent = 116
    /// 读取URL上报内容
    case readURLContent = 117
    /// 读取TLM上报内容
    case readTLMContent = 118
    /// 读取BXP-ACC上报内容
    case readBXPACCContent = 119
    /// 读取BXP-T&H上报内容
    case readBXPTHContent = 120
    /// 读取BXP-DeviceInfo上报内容
    case readBXPDeviceInfoContent = 121
    /// 读取BXP-Tag上报内容
    case readBXPTagContent = 122
    /// 读取BXP-Tof上报内容
    case readBXPTofContent = 123
    /// 读取BXP-Pir上报内容
    case readBXPPirContent = 124
    /// 读取BXP-iBeacon上报内容
    case readBXPBeaconContent = 125
    /// 读取BXP-Button上报内容
    case readBXPButtonContent = 126
    /// 读取NanoBeacon上报内容
    case readNanoBeaconContent = 127
    /// 读取Ohter Type Block Options
    case readOtherBlockOptions = 128
    /// 读取Other过滤条件的逻辑关系
    case readFilterByOtherRelationship = 129
    /// 读取Other的过滤条件列表
    case readFilterByOtherConditions = 130
    /// 读取离线定位功能开关状态
    case readOfflineFixStatus = 131
    /// 读取GPS极限上传开关
    case readGpsLimitUploadStatus = 132
    /// 读取室外蓝牙定位上报间隔
    case readOutdoorBLEReportInterval = 133
    /// 读取室外GPS定位上报间隔
    case readOutdoorGPSReportInterval = 134
    /// 读取蓝牙定位机制
    case readBluetoothFixMechanism = 135
    /// 读取蓝牙定位超时时间
    case readBlePositioningTimeout = 136
    /// 读取蓝牙定位成功MAC数量
    case readBlePositioningNumberOfMac = 137
    /// 读取蓝牙beacon电压上报开关
    case readBeaconVoltageReportInBleFix = 138
    /// 读取GPS定位超时时间
    case readGPSFixPositioningTimeout = 139
    /// 读取GPS定位PDOP
    case readGPSFixPDOP = 140
    /// 读取L76K_GPS定位成功时上报卫星信号强度开关
    case readGPSGNSSStatelliteDataReportStatus = 141
    /// 关机
    case powerOff = 142
    /// 配置设备重新入网
    case restartDevice = 143
    /// 设备恢复出厂设置
    case factoryReset = 144
    /// 配置时间戳
    case configDeviceTime = 145
    /// 配置时区
    case configTimeZone = 146
    /// 配置设备心跳间隔
    case configHeartbeatInterval = 147
    /// 配置指示灯开关状态
    case configIndicatorSettings = 148
    /// 配置配置磁铁开机方式选择
    case configMagnetTurnOnMethod = 149
    /// 配置霍尔关机功能
    case configHallPowerOffStatus = 150
    /// 配置关机信息上报状态
    case configShutdownPayloadStatus = 151
    /// 配置三轴唤醒条件
    case configThreeAxisWakeupConditions = 152
    /// 配置运动检测判断
    case configThreeAxisMotionParameters = 153
    /// 配置三轴传感器总开关
    case configThreeAxisSensorStatus = 154
    /// 清除电池电量数据
    case batteryReset = 155
    /// 配置低电百分比
    case configLowPowerPrompt = 156
    /// 配置低电触发心跳开关状态
    case configLowPowerPayloadStatus = 157
    /// 配置低电状态下低电信息包上报间隔
    case configLowPowerPayloadInterval = 158
    /// 配置充电自动开机功能
    case configAutoPowerOnAfterCharging = 159
    /// 配置LoRa低电判断条件:低电电压值
    case configLowPowerLoRaVoltageThreshold = 160
    /// 配置LoRa低电判断条件:最小采样间隔
    case configLowPowerLoRaMinSampleInterval = 161
    /// 配置LoRa低电判断条件:连续采样次数
    case configLowPowerLoRaSampleTimes = 162
    /// 配置GPS低电判断条件:低电电压值
    case configLowPowerGPSVoltageThreshold = 163
    /// 配置GPS低电判断条件:最小采样间隔
    case configLowPowerGPSMinSampleInterval = 164
    /// 配置GPS低电判断条件:连续采样次数
    case configLowPowerGPSSampleTimes = 165
    /// 配置太阳能充电自动开机时设备最低电量
    case configMinBatteryLevel = 166
    /// 配置充电优先级
    case configChargingPriority = 167
    /// 配置是否需要连接密码
    case configNeedPassword = 168
    /// 配置连接密码
    case configPassword = 169
    /// 配置蓝牙广播超时时间
    case configBroadcastTimeout = 170
    /// 配置Beacon模式开关
    case configBeaconStatus = 171
    /// 配置广播间隔
    case configAdvInterval = 172
    /// 配置蓝牙TX Power
    case configTxPower = 173
    /// 配置蓝牙广播名称
    case configDeviceName = 174
    /// 配置工作模式
    case configWorkMode = 175
    /// 配置待机模式定位策略
    case configStandbyModePositioningStrategy = 176
    /// 配置定期模式定位策略
    case configPeriodicModePositioningStrategy = 177
    /// 配置定期模式上报间隔
    case configPeriodicModeReportInterval = 178
    /// 配置定时模式定位策略
    case configTimingModePositioningStrategy = 179
    /// 配置定时模式时间点
    case configTimingModeReportingTimePoint = 180
    /// 配置运动模式-运动开始事件信息开关
    case configMotionModeEventsNotifyEventOnStart = 181
    /// 配置运动模式-运动开始定位开关
    case configMotionModeEventsFixOnStart = 182
    /// 配置运动开始定位策略
    case configMotionModePosStrategyOnStart = 183
    /// 配置运动开始定位上报次数
    case configMotionModeNumberOfFixOnStart = 184
    /// 配置运动模式-运动中事件信息开关
    case configMotionModeEventsNotifyEventInTrip = 185
    /// 配置运动模式-运动中定位开关
    case configMotionModeEventsFixInTrip = 186
    /// 配置运动中定位策略
    case configMotionModePosStrategyInTrip = 187
    /// 配置运动中定位间隔
    case configMotionModeReportIntervalInTrip = 188
    /// 配置运动模式-运动结束事件信息开关
    case configMotionModeEventsNotifyEventOnEnd = 189
    /// 配置运动模式-运动结束定位开关
    case configMotionModeEventsFixOnEnd = 190
    /// 配置运动结束定位策略
    case configMotionModePosStrategyOnEnd = 191
    /// 配置运动结束定位间隔
    case configMotionModeReportIntervalOnEnd = 192
    /// 配置运动结束定位次数
    case configMotionModeNumberOfFixOnEnd = 193
    /// 配置运动结束判断时间
    case configMotionModeTripEndTimeout = 194
    /// 配置运动模式-静止定位开关
    case configMotionModeEventsFixOnStationaryState = 195
    /// 配置运动静止状态定位策略
    case configPosStrategyOnStationary = 196
    /// 配置运动禁止状态上报间隔
    case configReportIntervalOnStationary = 197
    /// 配置定时+定期模式-定位策略
    case configTimeSegmentedModeStrategy = 198
    /// 配置定时+定期模式-定时时间段
    case configTimeSegmentedModeTimePeriodSetting = 199
    /// 配置扫描PHY过滤
    case configScanningPHYType = 200
    /// 配置rssi过滤规则
    case configRssiFilterValue = 201
    /// 配置广播内容过滤逻辑
    case configFilterRelationship = 202
    /// 配置精准过滤MAC开关
    case configFilterByMacPreciseMatch = 203
    /// 配置反向过滤MAC开关
    case configFilterByMacReverseFilter = 204
    /// 配置MAC过滤规则
    case configFilterMACAddressList = 205
    /// 配置精准过滤Adv Name开关
    case configFilterByAdvNamePreciseMatch = 206
    /// 配置反向过滤Adv Name开关
    case configFilterByAdvNameReverseFilter = 207
    /// 配置Adv Name过滤规则
    case configFilterAdvNameList = 208
    /// 配置iBeacon类型过滤开关
    case configFilterByBeaconStatus = 209
    /// 配置iBeacon类型过滤的Major范围
    case configFilterByBeaconMajor = 210
    /// 配置iBeacon类型过滤的Minor范围
    case configFilterByBeaconMinor = 211
    /// 配置iBeacon类型过滤的UUID
    case configFilterByBeaconUUID = 212
    /// 配置UID类型过滤的开关状态
    case configFilterByUIDStatus = 213
    /// 配置UID类型过滤的Namespace ID
    case configFilterByUIDNamespaceID = 214
    /// 配置UID类型过滤的Instance ID
    case configFilterByUIDInstanceID = 215
    /// 配置URL类型过滤的开关状态
    case configFilterByURLStatus = 216
    /// 配置URL类型过滤的内容
    case configFilterByURLContent = 217
    /// 配置TLM过滤开关
    case configFilterByTLMStatus = 218
    /// 配置TLM过滤数据类型
    case configFilterByTLMVersion = 219
    /// 配置BXP-iBeacon类型过滤开关
    case configFilterByBXPBeaconStatus = 220
    /// 配置BXP-iBeacon类型过滤的Major范围
    case configFilterByBXPBeaconMajor = 221
    /// 配置BXP-iBeacon类型过滤的Minor范围
    case configFilterByBXPBeaconMinor = 222
    /// 配置BXP-iBeacon类型过滤的UUID
    case configFilterByBXPBeaconUUID = 223
    /// 配置BeaconX Pro-ACC设备过滤开关
    case configBXPAccFilterStatus = 224
    /// 配置BeaconX Pro-TH设备过滤开关
    case configBXPTHFilterStatus = 225
    /// 配置BXP-DeviceInfo过滤开关
    case configFilterByBXPDeviceInfoStatus = 226
    /// 配置BXP-Button过滤开关
    case configFilterByBXPButtonStatus = 227
    /// 配置BXP-Button类型过滤内容
    case configFilterByBXPButtonAlarmStatus = 228
    /// 配置BXP-T&S TagID类型过滤开关
    case configFilterByBXPTagIDStatus = 229
    /// 配置BXP-T&S TagID类型精准过滤Tag-ID开关
    case configPreciseMatchTagIDStatus = 230
    /// 配置BXP-T&S TagID类型反向过滤Tag-ID开关
    case configReverseFilterTagIDStatus = 231
    /// 配置BXP-T&S TagID过滤规则
    case configFilterBXPTagIDList = 232
    /// 配置BXP-TOF设备过滤开关
    case configFilterByTofStatus = 233
    /// 配置BXP-TOF设备过滤开关
    case configFilterBXPTofList = 234
    /// 配置PIR设备过滤开关
    case configFilterByPirStatus = 235
    /// 配置PIR设备过滤sensor_detection_status
    case configFilterByPirDetectionStatus = 236
    /// 配置PIR设备过滤sensor_sensitivity
    case configFilterByPirSensorSensitivity = 237
    /// 配置PIR设备过滤door_status
    case configFilterByPirDoorStatus = 238
    /// 配置PIR设备过滤delay_response_status
    case configFilterByPirDelayResponseStatus = 239
    /// 配置PIR设备Major过滤范围
    case configFilterByPirMajor = 240
    /// 配置PIR设备Minor过滤范围
    case configFilterByPirMinor = 241
    /// 配置NanoBeaconInfo类型过滤开关
    case configFilterByNanoBeaconStatus = 242
    /// 配置NanoBeaconInfo类型过滤ADV TYPE
    case configFilterByNanoBeaconAdvType = 243
    /// 配置NanoBeaconInfo类型过滤Trigger Status
    case configFilterByNanoBeaconTriggerStatus = 244
    /// 配置iBeacon上报内容
    case configBeaconContent = 245
    /// 配置UID上报内容
    case configUIDContent = 246
    /// 配置URL上报内容
    case configURLContent = 247
    /// 配置TLM上报内容
    case configTLMContent = 248
    /// 配置BXP-ACC
    case configBXPACCContent = 249
    /// 配置BXP-TH
    case configBXPTHContent = 250
    /// 配置BXP-Device Info
    case configBXPDeviceInfoContent = 251
    /// 配置BXP-Tag
    case configBXPTagContent = 252
    /// 配置BXP-Tof
    case configBXPTofContent = 253
    /// 配置BXP-Pir
    case configBXPPirContent = 254
    /// 配置BXP-iBeacon
    case configBXPBeaconContent = 255
    /// 配置BXP-Button
    case configBXPButtonContent = 256
    /// 配置NanoBeacon
    case configNanoBeaconContent = 257
    /// 配置Other Block Data
    case configOtherBlockOptions = 258
    /// 配置Other过滤关系开关
    case configFilterByOtherStatus = 259
    /// 配置Other过滤条件逻辑关系
    case configFilterByOtherRelationship = 260
    /// 配置Other过滤条件列表
    case configFilterByOtherConditions = 261
    /// 连接设备时候发送密码
    case connectPassword = 262
    /// 读取LoRaWAN网络状态
    case readLorawanNetworkStatus = 263
    /// 读取LoRaWAN频段
    case readLorawanRegion = 264
    /// 读取LoRaWAN入网类型
    case readLorawanModem = 265
    /// 读取LoRaWAN DEVEUI
    case readLorawanDEVEUI = 266
    /// 读取LoRaWAN APPEUI
    case readLorawanAPPEUI = 267
    /// 读取LoRaWAN APPKEY
    case readLorawanAPPKEY = 268
    /// 读取LoRaWAN DEVADDR
    case readLorawanDEVADDR = 269
    /// 读取LoRaWAN APPSKEY
    case readLorawanAPPSKEY = 270
    /// 读取LoRaWAN NWKSKEY
    case readLorawanNWKSKEY = 271
    /// 读取ADR_ACK_LIMIT
    case readLorawanADRACKLimit = 272
    /// 读取ADR_ACK_DELAY
    case readLorawanADRACKDelay = 273
    /// 读取LoRaWAN CH
    case readLorawanCH = 274
    /// 读取LoRaWAN DR
    case readLorawanDR = 275
    /// 读取LoRaWAN数据发送策略
    case readLorawanUplinkStrategy = 276
    /// 读取dutycyle
    case readLorawanDutyCycleStatus = 277
    /// 读取同步时间同步间隔
    case readLorawanDevTimeSyncInterval = 278
    /// 读取网络确认间隔
    case readLorawanNetworkCheckInterval = 279
    /// 读取心跳包上行配置
    case readHeartbeatPayloadData = 280
    /// 读取低电信息包上行配置
    case readLowPowerPayloadData = 281
    /// 读取事件信息包上行配置
    case readEventPayloadData = 282
    /// 读取定位包上行配置
    case readPositioningPayloadData = 283
    /// 读取震动检测包上行配置
    case readShockPayloadData = 284
    /// 读取闲置检测包上行配置
    case readManDownDetectionPayloadData = 285
    /// 读取防拆报警检测包上行配置
    case readTamperAlarmPayloadData = 286
    /// 读取GPS极限定位包上行配置
    case readGPSLimitPayloadData = 287
    /// 读取下行请求定位策略
    case readDownlinkPositioningStrategy = 288
    /// 读取震动检测状态
    case readShockDetectionStatus = 289
    /// 读取震动检测阈值
    case readShockThresholds = 290
    /// 读取震动上法间隔
    case readShockDetectionReportInterval = 291
    /// 读取震动次数判断间隔
    case readShockTimeout = 292
    /// 读取闲置功能使能
    case readManDownDetection = 293
    /// 读取闲置超时时间
    case readIdleDetectionTimeout = 294
    /// 读取防拆报警开关
    case readTamperAlarmStatus = 295
    /// 读取防拆报警阈值
    case readTamperAlarmThresholds = 296
    /// 读取防拆报警上传间隔
    case readTamperAlarmReportInterval = 297
    /// 配置LoRaWAN的region
    case configRegion = 298
    /// 配置LoRaWAN的入网类型
    case configModem = 299
    /// 配置LoRaWAN的devEUI
    case configDEVEUI = 300
    /// 配置LoRaWAN的appEUI
    case configAPPEUI = 301
    /// 配置LoRaWAN的appKey
    case configAPPKEY = 302
    /// 配置LoRaWAN的DevAddr
    case configDEVADDR = 303
    /// 配置LoRaWAN的APPSKEY
    case configAPPSKEY = 304
    /// 配置LoRaWAN的NwkSKey
    case configNWKSKEY = 305
    /// 配置ADR_ACK_LIMIT
    case configLorawanADRACKLimit = 306
    /// 配置ADR_ACK_DELAY
    case configLorawanADRACKDelay = 307
    /// 配置LoRaWAN的CH值
    case configCHValue = 308
    /// 配置LoRaWAN的DR值
    case configDRValue = 309
    /// 配置LoRaWAN数据发送策略
    case configUplinkStrategy = 310
    /// 配置LoRaWAN的duty cycle
    case configDutyCycleStatus = 311
    /// 配置LoRaWAN的同步指令间隔
    case configTimeSyncInterval = 312
    /// 配置LoRaWAN的LinkCheckReq间隔
    case configNetworkCheckInterval = 313
    /// 配置心跳包上行配置
    case configHeartbeatPayload = 314
    /// 配置低电信息包上行配置
    case configLowPowerPayload = 315
    /// 配置事件信息包上行配置
    case configEventPayloadWithMessageType = 316
    /// 配置定位包上行配置
    case configPositioningPayload = 317
    /// 配置震动检测包上行配置
    case configShockPayload = 318
    /// 配置闲置检测包上行配置
    case configManDownDetectionPayload = 319
    /// 配置防拆报警检测包上行配置
    case configTamperAlarmPayload = 320
    /// 配置GPS极限定位包上行配置
    case configGPSLimitPayload = 321
    /// 配置下行请求定位策略
    case configDownlinkPositioningStrategyy = 322
    /// 配置震动检测使能
    case configShockDetectionStatus = 323
    /// 配置震动检测阈值
    case configShockThresholds = 324
    /// 配置震动上发间隔
    case configShockDetectionReportInterval = 325
    /// 配置震动次数判断间隔
    case configShockTimeout = 326
    /// 配置闲置功能使能
    case configManDownDetectionStatus = 327
    /// 配置闲置超时时间
    case configIdleDetectionTimeout = 328
    /// 闲置状态清除
    case configIdleStutasReset = 329
    /// 配置防拆报警开关
    case configTamperAlarmStatus = 330
    /// 配置防拆报警阈值
    case configTamperAlarmThresholds = 331
    /// 配置防拆报警上报间隔
    case configTamperAlarmReportInterval = 332
    /// 配置离线定位功能开关状态
    case configOfflineFix = 333
    /// 配置GPS极限上传开关
    case configGpsLimitUploadStatus = 334
    /// 配置室外蓝牙定位上报间隔
    case configOutdoorBLEReportInterval = 335
    /// 配置室外GPS定位上报间隔
    case configOutdoorGPSReportInterval = 336
    /// 配置蓝牙定位机制
    case configBluetoothFixMechanism = 337
    /// 配置蓝牙定位超时时间
    case configBlePositioningTimeout = 338
    /// 配置蓝牙定位mac数量
    case configBlePositioningNumberOfMac = 339
    /// 配置蓝牙beacon电压上报开关
    case configBeaconVoltageReportInBleFixStatus = 340
    /// 配置GPS定位超时时间
    case configGPSFixPositioningTimeout = 341
    /// 配置GPS定位PDOP
    case configGPSFixPDOP = 342
    /// 配置L76K_GPS定位成功时上报卫星信号强度开关
    case configGPSGNSSStatelliteDataReportStatus = 343
    /// 读取多少天本地存储的数据
    case readNumberOfDaysStoredData = 344
    /// 清除存储的所有数据
    case clearAllDatas = 345
    /// 暂停/恢复数据传输
    case pauseSendLocalData = 346
}
