//
//  MKAJSwiftLCGpsFixModel.swift
//  MKLoRaWANAJSwift
//
//  Created by aa on 2026/12/21.
//

import UIKit

import MKBaseSwiftModule
import MKLoRaSwiftCommonModule

/// GPS Fix 页数据模型（对应 OC `MKAJLCGpsFixModel`）
public class MKAJSwiftLCGpsFixModel: NSObject, MKLoRaSwiftLCGpsFixPageProtocol {

    /// Positioning Timeout
    public var timeout: String = ""

    /// PDOP
    public var pdop: String = ""

    // MARK: - 输入范围提示

    /// OC `MKAJLCGpsFixModel` 的校验范围是 30~600
    public var timeoutRangeText: String {
        "30 ~ 600"
    }

    /// AJ 的 PDOP 校验范围是 5~100
    public var pdopRangeText: String {
        "5 ~ 100"
    }

    private let readQueue = DispatchQueue(label: "LCGpsFixQueue")

    private let semaphore = DispatchSemaphore(value: 0)

    // MARK: - interface

    public func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.readPositioningTimeout() {
                self.operationFailedBlock(with: "Read Positioning Timeout Error", block: failedBlock)
                return
            }

            if !self.readPDOP() {
                self.operationFailedBlock(with: "Read PDOP Error", block: failedBlock)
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

            if !self.configPositioningTimeout() {
                self.operationFailedBlock(with: "Config Positioning Timeout Error", block: failedBlock)
                return
            }

            if !self.configPDOP() {
                self.operationFailedBlock(with: "Config PDOP Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    // MARK: - Private method

    private func readPositioningTimeout() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readGPSFixPositioningTimeout(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.timeout = MKValid.safeString(result?["timeout"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configPositioningTimeout() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configGPSFixPositioningTimeout(Int(timeout) ?? 0, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readPDOP() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readGPSFixPDOP(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.pdop = MKValid.safeString(result?["pdop"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configPDOP() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configGPSFixPDOP(Int(pdop) ?? 0, sucBlock: {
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
            let error = NSError(domain: "LCGpsFixParams",
                                code: -999,
                                userInfo: ["errorInfo": msg])
            block(error)
        }
    }

    private func validParams() -> Bool {
        if !MKValid.isStringValid(timeout) || (Int(timeout) ?? 0) < 30 || (Int(timeout) ?? 0) > 600 {
            return false
        }
        if !MKValid.isStringValid(pdop) || (Int(pdop) ?? 0) < 5 || (Int(pdop) ?? 0) > 100 {
            return false
        }
        return true
    }
}
