//
//  MKAJSwiftCentralManager+BLE.swift
//  MKLoRaWANAJSwiftSDK
//
//  Created by aa on 2026/12/18.
//

import Foundation
@preconcurrency import CoreBluetooth

import MKSwiftBleModule

// MARK: - MKSwiftBleScanProtocol
extension MKAJSwiftCentralManager {

    public func centralManagerDiscoverPeripheral(_ peripheral: CBPeripheral,
                                                 advertisementData: MKBleAdvInfo) {
        let dataModel = parseModel(with: advertisementData, peripheral: peripheral)
        guard !dataModel.isEmpty else {
            return
        }
        if Thread.isMainThread {
            delegate?.mk_aj_receiveDevice(dataModel)
        } else {
            DispatchQueue.main.async { [weak self] in
                self?.delegate?.mk_aj_receiveDevice(dataModel)
            }
        }
    }

    public func centralManagerStartScan() {
        logToLocal("开始扫描")
        delegate?.mk_aj_startScan()
    }

    public func centralManagerStopScan() {
        logToLocal("停止扫描")
        delegate?.mk_aj_stopScan()
    }

    private func parseModel(with advertisementData: MKBleAdvInfo,
                            peripheral: CBPeripheral) -> [String: Any] {
        guard advertisementData.rssi.intValue != 127,
              let serviceData = advertisementData.serviceData?[CBUUID(string: "AA20")] else {
            return [:]
        }
        let content = MKSwiftBleSDKAdopter.hexStringFromData(serviceData)
        let hex = content as NSString
        // 设备类型(1 字节) + 设备状态(1 字节) + 电压(2 字节) + mac(6 字节)
        guard hex.length >= 20 else {
            return [:]
        }
        let deviceType = hex.substring(with: NSRange(location: 0, length: 2))
        let deviceState = hex.substring(with: NSRange(location: 2, length: 2))
        let binary = MKSwiftBleSDKAdopter.binaryByhex(deviceState)
        guard binary.count == 8 else {
            return [:]
        }
        let workModeBinary = (binary as NSString).substring(with: NSRange(location: 4, length: 2))
        var workMode = "0"
        if workModeBinary == "0001" {
            workMode = "1"
        } else if workModeBinary == "0010" {
            workMode = "2"
        } else if workModeBinary == "0011" {
            workMode = "3"
        } else if workModeBinary == "0100" {
            workMode = "4"
        }
        let lowPower = (binary as NSString).substring(with: NSRange(location: 3, length: 1)) == "1"
        let needPassword = (binary as NSString).substring(with: NSRange(location: 2, length: 1)) == "1"
        let idle = (binary as NSString).substring(with: NSRange(location: 1, length: 1)) == "1"
        let moved = (binary as NSString).substring(with: NSRange(location: 0, length: 1)) == "1"

        let voltage = MKSwiftBleSDKAdopter.getDecimalStringWithHex(content,
                                                                   range: NSRange(location: 4, length: 4))

        let tempMac = hex.substring(with: NSRange(location: 8, length: 12)).uppercased() as NSString
        let macAddress = String(format: "%@:%@:%@:%@:%@:%@",
                                tempMac.substring(with: NSRange(location: 0, length: 2)),
                                tempMac.substring(with: NSRange(location: 2, length: 2)),
                                tempMac.substring(with: NSRange(location: 4, length: 2)),
                                tempMac.substring(with: NSRange(location: 6, length: 2)),
                                tempMac.substring(with: NSRange(location: 8, length: 2)),
                                tempMac.substring(with: NSRange(location: 10, length: 2)))

        let deveui = hex.substring(from: 20)

        logToLocal("扫描到设备:" + content)

        var model: [String: Any] = [
            "rssi": advertisementData.rssi,
            "peripheral": peripheral,
            "deviceName": advertisementData.localName ?? "",
            "deviceType": deviceType,
            "voltage": voltage,
            "moved": moved,
            "lowPower": lowPower,
            "needPassword": needPassword,
            "idle": idle,
            "workMode": workMode,
            "macAddress": macAddress,
            "deveui": deveui,
        ]
        if let txPower = advertisementData.txPowerLevel {
            model["txPower"] = txPower
        } else {
            model["txPower"] = ""
        }
        if let connectable = advertisementData.isConnectable {
            model["connectable"] = connectable
        }
        return model
    }
}

// MARK: - MKSwiftBleCentralManagerStateProtocol
extension MKAJSwiftCentralManager {

    public func centralManagerStateChanged(_ state: MKSwiftCentralManagerState) {
        logToLocal("蓝牙中心改变:\(state == .enable ? 1 : 0)")
        NotificationCenter.default.post(name: .mk_aj_centralManagerStateChangedNotification, object: nil)
    }

    public func peripheralConnectStateChanged(_ state: MKSwiftPeripheralConnectState) {
        // 连接成功的判断必须是发送密码成功之后
        switch state {
        case .unknown:
            connectStatus = .unknow
        case .connecting:
            connectStatus = .connecting
        case .connectedFailed:
            connectStatus = .connectedFailed
        case .disconnect:
            connectStatus = .disconnect
        case .connected:
            break
        }
        logToLocal("连接状态发生改变:\(connectStatus.rawValue)")
        NotificationCenter.default.post(name: .mk_aj_peripheralConnectStateChangedNotification, object: nil)
    }
}

// MARK: - 数据收发回调
extension MKAJSwiftCentralManager {

    public func peripheral(_ peripheral: CBPeripheral,
                           didUpdateValueFor characteristic: CBCharacteristic,
                           error: Error?) {
        if error != nil {
            logToLocal("+++++++++++++++++接收数据出错")
            return
        }
        guard let value = characteristic.value else { return }
        if characteristic.uuid != CBUUID(string: "AA05") {
            // 非日志
            saveToLogData(MKSwiftBleSDKAdopter.hexStringFromData(value), appToDevice: false)
        }
        if characteristic.uuid == CBUUID(string: "AA01") {
            // 引起设备断开连接的类型
            let content = MKSwiftBleSDKAdopter.hexStringFromData(value) as NSString
            guard content.length >= 12 else { return }
            NotificationCenter.default.post(name: .mk_aj_deviceDisconnectTypeNotification,
                                            object: nil,
                                            userInfo: ["type": content.substring(with: NSRange(location: 10, length: 2))])
            return
        }
        if characteristic.uuid == CBUUID(string: "AA05") {
            // 设备存储的数据
            let content = MKSwiftBleSDKAdopter.hexStringFromData(value)
            guard !content.isEmpty else { return }
            dataDelegate?.mk_aj_receiveStorageData(content)
            return
        }
        if characteristic.uuid == CBUUID(string: "AA04") {
            // 日志
            guard let content = String(data: value, encoding: .utf8), !content.isEmpty else { return }
            saveToLogData(content, appToDevice: false)
            logDelegate?.mk_aj_receiveLog(content)
            return
        }
    }

    public func peripheral(_ peripheral: CBPeripheral,
                           didWriteValueFor characteristic: CBCharacteristic,
                           error: Error?) {
        if error != nil {
            logToLocal("发送数据出错")
        }
    }
}
