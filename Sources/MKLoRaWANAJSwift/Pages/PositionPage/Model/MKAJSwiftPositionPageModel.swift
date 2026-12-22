//
//  MKAJSwiftPositionPageModel.swift
//  MKLoRaWANAJSwift
//
//  Created by aa on 2026/12/21.
//

import UIKit

import MKBaseSwiftModule

/// Positioning Strategy 页数据模型（对应 OC `MKAJPositionPageModel`）
public class MKAJSwiftPositionPageModel: NSObject {

    /// Offline Fix
    public var offline: Bool = false

    /// GPS Extreme Mode
    public var gpsExtremeMode: Bool = false

    /// Beacon Voltage Report in Bluetooth Fix
    public var bleFix: Bool = false

    /// GNSS Statellite Data Report When Fix Sucessful
    public var GNSS: Bool = false

    private let readQueue = DispatchQueue(label: "PositioningStrategyQueue")

    private let semaphore = DispatchSemaphore(value: 0)

    // MARK: - interface

    public func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.readOfflineFix() {
                self.operationFailedBlock(with: "Read Offline Fix Error", block: failedBlock)
                return
            }

            if !self.readGpsLimitUploadStatus() {
                self.operationFailedBlock(with: "Read Gps Limit Upload Status Error", block: failedBlock)
                return
            }

            if !self.readBluetoothFix() {
                self.operationFailedBlock(with: "Read Beacon Voltage Report in Bluetooth Fix Error", block: failedBlock)
                return
            }

            if !self.readGNSSStatellite() {
                self.operationFailedBlock(with: "Read GNSS Statellite Data Report When Fix Sucessful Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    public func configOffline(_ offline: Bool,
                              sucBlock: @escaping () -> Void,
                              failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.configOfflineFix(offline) {
                self.operationFailedBlock(with: "Config Offline Fix Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    public func configGpsLimitUploadStatus(_ isOn: Bool,
                                           sucBlock: @escaping () -> Void,
                                           failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.configGpsLimitStatus(isOn) {
                self.operationFailedBlock(with: "Config Gps Limit Upload Status Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    public func configBeaconVoltageStatus(_ isOn: Bool,
                                          sucBlock: @escaping () -> Void,
                                          failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.configBluetoothFix(isOn) {
                self.operationFailedBlock(with: "Config Beacon Voltage Report in Bluetooth Fix Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    /// GNSS Statellite Data Report When Fix Sucessful
    public func configGPSGNSSStatelliteDataReportStatus(_ isOn: Bool,
                                                        sucBlock: @escaping () -> Void,
                                                        failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.configGNSSStatellite(isOn) {
                self.operationFailedBlock(with: "Config BLE Failure Date Report Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    // MARK: - Private method

    private func readOfflineFix() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readOfflineFixStatus(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.offline = result?["isOn"] as? Bool ?? false
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configOfflineFix(_ offline: Bool) -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configOfflineFix(offline, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readGpsLimitUploadStatus() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readGpsLimitUploadStatus(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.gpsExtremeMode = result?["isOn"] as? Bool ?? false
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configGpsLimitStatus(_ isOn: Bool) -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configGpsLimitUploadStatus(isOn, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readBluetoothFix() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readBeaconVoltageReportInBleFix(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.bleFix = result?["isOn"] as? Bool ?? false
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configBluetoothFix(_ isOn: Bool) -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configBeaconVoltageReportInBleFixStatus(isOn, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readGNSSStatellite() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readGPSGNSSStatelliteDataReportStatus(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.GNSS = result?["isOn"] as? Bool ?? false
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configGNSSStatellite(_ isOn: Bool) -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configGPSGNSSStatelliteDataReportStatus(isOn, sucBlock: {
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
            let error = NSError(domain: "PositioningStrategy",
                                code: -999,
                                userInfo: ["errorInfo": msg])
            block(error)
        }
    }
}
