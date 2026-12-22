//
//  MKAJSwiftOnOffSettingsModel.swift
//  MKLoRaWANAJSwift
//
//  Created by aa on 2026/12/18.
//

import UIKit

import MKBaseSwiftModule

// MARK: - 页面协议

public protocol MKAJSwiftOnOffSettingsPageProtocol: AnyObject {

    /// 0:Continuous approach  1:Multiple approaches
    var onOffMethod: Int { get set }

    /// OFF by Magnet
    var offByButton: Bool { get set }

    /// Shut-Down Payload
    var shutDown: Bool { get set }

    /// Auto Power On
    var autoPowerOn: Bool { get set }

    /// 0: DC Priority 1: Self-Powered Solar Priority(LW003-B PRO-C)
    var chargePriority: Int { get set }

    /// 0: 5% 1: 10% 2: 20% 3: 30%(LW003-B PRO-C)
    var minBatteryLevel: Int { get set }

    /// 读取设备数据
    func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void)

    /// 保存数据到设备
    func configData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void)
}

// MARK: - Model

public class MKAJSwiftOnOffSettingsModel: NSObject, MKAJSwiftOnOffSettingsPageProtocol {

    public var onOffMethod: Int = 0

    public var offByButton: Bool = false

    public var shutDown: Bool = false

    public var autoPowerOn: Bool = false

    public var chargePriority: Int = 0

    public var minBatteryLevel: Int = 0

    private let readQueue = DispatchQueue(label: "BleSettingsQueue")

    private let semaphore = DispatchSemaphore(value: 0)

    // MARK: - interface

    public func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.readOnOffMethod() {
                self.operationFailedBlock(with: "Read On Off Method Error", block: failedBlock)
                return
            }

            if !self.readOFFByButton() {
                self.operationFailedBlock(with: "Read OFF By Button Error", block: failedBlock)
                return
            }

            if !self.readShutDownPayload() {
                self.operationFailedBlock(with: "Read Shut-Down Payload Error", block: failedBlock)
                return
            }

            if !self.readAutoPowerOn() {
                self.operationFailedBlock(with: "Read Auto Power-on Error", block: failedBlock)
                return
            }

            if !self.readChargePriority() {
                self.operationFailedBlock(with: "Read Charge Priority Error", block: failedBlock)
                return
            }

            if !self.readMinBatteryLevel() {
                self.operationFailedBlock(with: "Read Min Battery Level Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    public func configData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.configOnOffMethod() {
                self.operationFailedBlock(with: "Config On Off Method Error", block: failedBlock)
                return
            }

            if !self.configOffByButton() {
                self.operationFailedBlock(with: "Config OFF By Button Error", block: failedBlock)
                return
            }

            if !self.configShutDownPayload() {
                self.operationFailedBlock(with: "Config Shut-Down Payload Error", block: failedBlock)
                return
            }

            if !self.configAutoPowerOn() {
                self.operationFailedBlock(with: "Config Auto Power-on Error", block: failedBlock)
                return
            }

            if !self.configChargePriority() {
                self.operationFailedBlock(with: "Config Charge Priority Error", block: failedBlock)
                return
            }

            if !self.configMinBatteryLevel() {
                self.operationFailedBlock(with: "Config Min Battery Level Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    // MARK: - Private method

    private func readOnOffMethod() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readMagnetTurnOnMethod(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.onOffMethod = Int(MKValid.safeString(result?["method"])) ?? 0
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configOnOffMethod() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configMagnetTurnOnMethod(MKAJSwiftMagnetTurnOnMethod(rawValue: onOffMethod) ?? .multipleApproaches, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readOFFByButton() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readHallPowerOffStatus(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.offByButton = result?["isOn"] as? Bool ?? false
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configOffByButton() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configHallPowerOffStatus(offByButton, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readShutDownPayload() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readShutdownPayloadStatus(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.shutDown = result?["isOn"] as? Bool ?? false
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configShutDownPayload() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configShutdownPayloadStatus(shutDown, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readAutoPowerOn() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readAutoPowerOnAfterCharging(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.autoPowerOn = result?["isOn"] as? Bool ?? false
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configAutoPowerOn() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configAutoPowerOnAfterCharging(autoPowerOn, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readChargePriority() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readChargingPriority(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.chargePriority = Int(MKValid.safeString(result?["priority"])) ?? 0
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configChargePriority() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configChargingPriority(MKAJSwiftChargingPriority(rawValue: chargePriority) ?? .dc, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readMinBatteryLevel() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readMinBatteryLevel(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.minBatteryLevel = Int(MKValid.safeString(result?["level"])) ?? 0
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configMinBatteryLevel() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configMinBatteryLevel(MKAJSwiftMinBatteryLevel(rawValue: minBatteryLevel) ?? .level5, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func operationFailedBlock(with msg: String, block: @escaping (NSError) -> Void) {
        DispatchQueue.main.async {
            let error = NSError(domain: "BleSettingsParams",
                                code: -999,
                                userInfo: ["errorInfo": msg])
            block(error)
        }
    }
}
