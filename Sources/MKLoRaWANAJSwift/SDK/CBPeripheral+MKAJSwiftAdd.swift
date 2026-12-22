//
//  CBPeripheral+MKAJSwiftAdd.swift
//  MKLoRaWANAJSwiftSDK
//
//  Created by aa on 2026/12/18.
//

import Foundation
@preconcurrency import CoreBluetooth

// MARK: - 关联对象 key

private var mk_aj_manufacturerKey: UInt8 = 0
private var mk_aj_seriesNumberKey: UInt8 = 0
private var mk_aj_deviceModelKey: UInt8 = 0
private var mk_aj_hardwareKey: UInt8 = 0
private var mk_aj_softwareKey: UInt8 = 0
private var mk_aj_firmwareKey: UInt8 = 0

private var mk_aj_passwordKey: UInt8 = 0
private var mk_aj_disconnectTypeKey: UInt8 = 0
private var mk_aj_customKey: UInt8 = 0
private var mk_aj_logKey: UInt8 = 0
private var mk_aj_storageDataKey: UInt8 = 0

private var mk_aj_passwordNotifySuccessKey: UInt8 = 0
private var mk_aj_disconnectTypeNotifySuccessKey: UInt8 = 0
private var mk_aj_customNotifySuccessKey: UInt8 = 0

// MARK: - CBPeripheral + AD 特征管理

public extension CBPeripheral {

    // MARK: - 系统信息特征（R）

    /// 厂商信息
    var mk_aj_manufacturer: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_aj_manufacturerKey) as? CBCharacteristic
    }

    /// 产品型号
    var mk_aj_deviceModel: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_aj_deviceModelKey) as? CBCharacteristic
    }

    /// 序列号
    var mk_aj_seriesNumber: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_aj_seriesNumberKey) as? CBCharacteristic
    }

    /// 硬件版本
    var mk_aj_hardware: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_aj_hardwareKey) as? CBCharacteristic
    }

    /// 软件版本
    var mk_aj_software: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_aj_softwareKey) as? CBCharacteristic
    }

    /// 固件版本
    var mk_aj_firmware: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_aj_firmwareKey) as? CBCharacteristic
    }

    // MARK: - 自定义特征

    /// 密码特征（W/N）
    var mk_aj_password: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_aj_passwordKey) as? CBCharacteristic
    }

    /// 设备断开连接类型（N）
    var mk_aj_disconnectType: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_aj_disconnectTypeKey) as? CBCharacteristic
    }

    /// 自定义数据（W/N）
    var mk_aj_custom: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_aj_customKey) as? CBCharacteristic
    }

    /// 日志特征（N）
    var mk_aj_log: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_aj_logKey) as? CBCharacteristic
    }

    /// 设备存储数据特征（N）
    var mk_aj_storageData: CBCharacteristic? {
        objc_getAssociatedObject(self, &mk_aj_storageDataKey) as? CBCharacteristic
    }

    // MARK: - 特征更新

    /// 发现服务后，更新对应服务下的特征
    func mk_aj_updateCharacter(with service: CBService) {
        guard let characteristicList = service.characteristics else { return }
        if service.uuid == CBUUID(string: "180A") {
            // 设备信息
            for characteristic in characteristicList {
                switch characteristic.uuid {
                case CBUUID(string: "2A24"):
                    objc_setAssociatedObject(self, &mk_aj_deviceModelKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                case CBUUID(string: "2A25"):
                    objc_setAssociatedObject(self, &mk_aj_seriesNumberKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                case CBUUID(string: "2A26"):
                    objc_setAssociatedObject(self, &mk_aj_firmwareKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                case CBUUID(string: "2A27"):
                    objc_setAssociatedObject(self, &mk_aj_hardwareKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                case CBUUID(string: "2A28"):
                    objc_setAssociatedObject(self, &mk_aj_softwareKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                case CBUUID(string: "2A29"):
                    objc_setAssociatedObject(self, &mk_aj_manufacturerKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                default:
                    break
                }
            }
            return
        }
        if service.uuid == CBUUID(string: "AA00") {
            // 自定义
            for characteristic in characteristicList {
                switch characteristic.uuid {
                case CBUUID(string: "AA00"):
                    objc_setAssociatedObject(self, &mk_aj_passwordKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                    setNotifyValue(true, for: characteristic)
                case CBUUID(string: "AA01"):
                    objc_setAssociatedObject(self, &mk_aj_disconnectTypeKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                    setNotifyValue(true, for: characteristic)
                case CBUUID(string: "AA02"):
                    objc_setAssociatedObject(self, &mk_aj_customKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                    setNotifyValue(true, for: characteristic)
                case CBUUID(string: "AA04"):
                    objc_setAssociatedObject(self, &mk_aj_logKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                case CBUUID(string: "AA05"):
                    objc_setAssociatedObject(self, &mk_aj_storageDataKey, characteristic, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                default:
                    break
                }
            }
            return
        }
    }

    /// 监听通知成功的回调
    func mk_aj_updateCurrentNotifySuccess(_ characteristic: CBCharacteristic) {
        switch characteristic.uuid {
        case CBUUID(string: "AA00"):
            objc_setAssociatedObject(self, &mk_aj_passwordNotifySuccessKey, true, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        case CBUUID(string: "AA01"):
            objc_setAssociatedObject(self, &mk_aj_disconnectTypeNotifySuccessKey, true, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        case CBUUID(string: "AA02"):
            objc_setAssociatedObject(self, &mk_aj_customNotifySuccessKey, true, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        default:
            break
        }
    }

    /// 是否已经可以正常通信
    func mk_aj_connectSuccess() -> Bool {
        let passwordSuccess = (objc_getAssociatedObject(self, &mk_aj_passwordNotifySuccessKey) as? Bool) ?? false
        let disconnectTypeSuccess = (objc_getAssociatedObject(self, &mk_aj_disconnectTypeNotifySuccessKey) as? Bool) ?? false
        let customSuccess = (objc_getAssociatedObject(self, &mk_aj_customNotifySuccessKey) as? Bool) ?? false
        guard passwordSuccess, disconnectTypeSuccess, customSuccess else {
            return false
        }
        guard mk_aj_manufacturer != nil,
              mk_aj_deviceModel != nil,
              mk_aj_hardware != nil,
              mk_aj_software != nil,
              mk_aj_firmware != nil else {
            return false
        }
        guard mk_aj_password != nil,
              mk_aj_disconnectType != nil,
              mk_aj_custom != nil,
              mk_aj_storageData != nil,
              mk_aj_log != nil else {
            return false
        }
        return true
    }

    /// 断开连接后清空缓存的特征
    func mk_aj_setNil() {
        objc_setAssociatedObject(self, &mk_aj_manufacturerKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_aj_seriesNumberKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_aj_deviceModelKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_aj_hardwareKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_aj_softwareKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_aj_firmwareKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)

        objc_setAssociatedObject(self, &mk_aj_passwordKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_aj_disconnectTypeKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_aj_customKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_aj_logKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_aj_storageDataKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)

        objc_setAssociatedObject(self, &mk_aj_passwordNotifySuccessKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_aj_disconnectTypeNotifySuccessKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        objc_setAssociatedObject(self, &mk_aj_customNotifySuccessKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    }
}
