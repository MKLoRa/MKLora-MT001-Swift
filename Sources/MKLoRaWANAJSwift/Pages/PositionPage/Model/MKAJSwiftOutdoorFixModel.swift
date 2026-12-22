//
//  MKAJSwiftOutdoorFixModel.swift
//  MKLoRaWANAJSwift
//
//  Created by aa on 2026/12/21.
//

import UIKit

import MKBaseSwiftModule
import MKLoRaSwiftCommonModule

/// BLE&GPS Fix 页数据模型（对应 OC `MKAJOutdoorFixModel`）
public class MKAJSwiftOutdoorFixModel: NSObject, MKLoRaSwiftOutdoorFixPageProtocol {

    /// Outdoor BLE Report Interval
    public var bleInterval: String = ""

    /// Outdoor GPS Report Interval
    public var gpsInterval: String = ""

    private let readQueue = DispatchQueue(label: "OutdoorFixQueue")

    private let semaphore = DispatchSemaphore(value: 0)

    // MARK: - interface

    public func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.readBleInterval() {
                self.operationFailedBlock(with: "Read Outdoor BLE Report Interval Error", block: failedBlock)
                return
            }

            if !self.readGpsInterval() {
                self.operationFailedBlock(with: "Read Outdoor GPS Report Interval Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    public func configData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.validParams() {
                self.operationFailedBlock(with: "Opps！Save failed. Please check the input characters and try again.", block: failedBlock)
                return
            }

            if !self.configBleInterval() {
                self.operationFailedBlock(with: "Config Outdoor BLE Report Interval Error", block: failedBlock)
                return
            }

            if !self.configGpsInterval() {
                self.operationFailedBlock(with: "Config Outdoor GPS Report Interval Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    // MARK: - Private method

    private func readBleInterval() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readOutdoorBLEReportInterval(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.bleInterval = MKValid.safeString(result?["interval"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configBleInterval() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configOutdoorBLEReportInterval(Int(bleInterval) ?? 0, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readGpsInterval() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readOutdoorGPSReportInterval(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.gpsInterval = MKValid.safeString(result?["interval"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configGpsInterval() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configOutdoorGPSReportInterval(Int(gpsInterval) ?? 0, sucBlock: {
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
            let error = NSError(domain: "OutdoorFixParams",
                                code: -999,
                                userInfo: ["errorInfo": msg])
            block(error)
        }
    }

    private func validParams() -> Bool {
        if !MKValid.isStringValid(bleInterval) || (Int(bleInterval) ?? 0) < 1 || (Int(bleInterval) ?? 0) > 100 {
            return false
        }
        if !MKValid.isStringValid(gpsInterval) || (Int(gpsInterval) ?? 0) < 1 || (Int(gpsInterval) ?? 0) > 14400 {
            return false
        }
        return true
    }
}
