//
//  MKAJSwiftTamperAlarmModel.swift
//  MKLoRaWANAJSwift
//
//  Created by aa on 2026/12/21.
//

import UIKit

import MKBaseSwiftModule

/// Tamper Alarm 页数据模型（对应 OC `MKAJTamperAlarmModel`）
public class MKAJSwiftTamperAlarmModel: NSObject {

    public var isOn: Bool = false

    public var threshold: String = ""

    public var interval: String = ""

    private let readQueue = DispatchQueue(label: "TamperAlarmQueue")

    private let semaphore = DispatchSemaphore(value: 0)

    // MARK: - interface

    public func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.readFunctionSwitch() {
                self.operationFailedBlock(with: "Read Function Switch Error", block: failedBlock)
                return
            }

            if !self.readLightThreshold() {
                self.operationFailedBlock(with: "Read Light Threshold Error", block: failedBlock)
                return
            }

            if !self.readReportInterval() {
                self.operationFailedBlock(with: "Read Report Interval Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    public func configData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.checkParams() {
                self.operationFailedBlock(with: "Opps！Save failed. Please check the input characters and try again.", block: failedBlock)
                return
            }

            if !self.configFunctionSwitch() {
                self.operationFailedBlock(with: "Config Function Switch Error", block: failedBlock)
                return
            }

            if !self.configLightThreshold() {
                self.operationFailedBlock(with: "Config Light Threshold Error", block: failedBlock)
                return
            }

            if !self.configReportInterval() {
                self.operationFailedBlock(with: "Config Report Interval Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    // MARK: - Private method

    private func readFunctionSwitch() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readTamperAlarmStatus(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.isOn = result?["isOn"] as? Bool ?? false
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configFunctionSwitch() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configTamperAlarmStatus(isOn, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readLightThreshold() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readTamperAlarmThresholds(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.threshold = MKValid.safeString(result?["threshold"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configLightThreshold() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configTamperAlarmThresholds(Int(threshold) ?? 0, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readReportInterval() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readTamperAlarmReportInterval(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.interval = MKValid.safeString(result?["interval"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configReportInterval() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configTamperAlarmReportInterval(Int(interval) ?? 0, sucBlock: {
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
            let error = NSError(domain: "TamperAlarmParams",
                                code: -999,
                                userInfo: ["errorInfo": msg])
            block(error)
        }
    }

    private func checkParams() -> Bool {
        if interval.isEmpty || (Int(interval) ?? 0) < 1 || (Int(interval) ?? 0) > 14400 {
            return false
        }
        return true
    }
}
