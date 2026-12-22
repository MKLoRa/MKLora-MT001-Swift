//
//  MKAJSwiftSelftestModel.swift
//  MKLoRaWANAJSwift
//
//  Created by aa on 2026/12/18.
//

import Foundation

import MKBaseSwiftModule
import MKSwiftBleModule

public class MKAJSwiftSelftestModel {

    public var gps: String = ""

    public var acceData: String = ""

    public var flash: String = ""

    public var pcbaStatus: String = ""

    /// 0-2.2v  20-3.2v
    public var voltageThreshold1: Int = 0

    public var sampleInterval1: String = ""

    public var sampleTimes1: String = ""

    /// 0-2.2v  20-3.2v
    public var voltageThreshold2: Int = 0

    public var sampleInterval2: String = ""

    public var sampleTimes2: String = ""

    private let readQueue = DispatchQueue(label: "selftestQueue")

    private let semaphore = DispatchSemaphore(value: 0)

    public init() {}

    // MARK: - Interface

    public func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            guard self.readPCBAStatus() else {
                self.operationFailedBlock(with: "Read PCBA Status Error", block: failedBlock)
                return
            }
            guard self.readSelftestStatus() else {
                self.operationFailedBlock(with: "Read Self Test Status Error", block: failedBlock)
                return
            }
            guard self.readCondition1VoltageThreshold() else {
                self.operationFailedBlock(with: "Read Condition1 Voltage Threshold Error", block: failedBlock)
                return
            }
            guard self.readCondition1SampleInterval() else {
                self.operationFailedBlock(with: "Read Condition1 Sample Interval Error", block: failedBlock)
                return
            }
            guard self.readCondition1SampleTimes() else {
                self.operationFailedBlock(with: "Read Condition1 Sample Times Error", block: failedBlock)
                return
            }
            guard self.readCondition2VoltageThreshold() else {
                self.operationFailedBlock(with: "Read Condition2 Voltage Threshold Error", block: failedBlock)
                return
            }
            guard self.readCondition2SampleInterval() else {
                self.operationFailedBlock(with: "Read Condition2 Sample Interval Error", block: failedBlock)
                return
            }
            guard self.readCondition2SampleTimes() else {
                self.operationFailedBlock(with: "Read Condition2 Sample Times Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    public func configData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            guard self.validParams() else {
                self.operationFailedBlock(with: "Opps！Save failed. Please check the input characters and try again.", block: failedBlock)
                return
            }

            guard self.configCondition1VoltageThreshold() else {
                self.operationFailedBlock(with: "Config Condition1 Voltage Threshold Error", block: failedBlock)
                return
            }
            guard self.configCondition1SampleInterval() else {
                self.operationFailedBlock(with: "Config Condition1 Sample Interval Error", block: failedBlock)
                return
            }
            guard self.configCondition1SampleTimes() else {
                self.operationFailedBlock(with: "Config Condition1 Sample Times Error", block: failedBlock)
                return
            }
            guard self.configCondition2VoltageThreshold() else {
                self.operationFailedBlock(with: "Config Condition2 Voltage Threshold Error", block: failedBlock)
                return
            }
            guard self.configCondition2SampleInterval() else {
                self.operationFailedBlock(with: "Config Condition2 Sample Interval Error", block: failedBlock)
                return
            }
            guard self.configCondition2SampleTimes() else {
                self.operationFailedBlock(with: "Config Condition2 Sample Times Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    // MARK: - Private method

    private func readPCBAStatus() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readPCBAStatus(sucBlock: { returnData in
            success = true
            self.pcbaStatus = MKValid.safeString(self.resultDic(returnData)["status"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        semaphore.wait()
        return success
    }

    private func readSelftestStatus() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readSelftestStatus(sucBlock: { returnData in
            success = true
            let binary = MKSwiftBleSDKAdopter.binaryByhex(MKValid.safeString(self.resultDic(returnData)["status"]))
            self.gps = self.bit(binary, at: 7)
            self.acceData = self.bit(binary, at: 6)
            self.flash = self.bit(binary, at: 5)
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        semaphore.wait()
        return success
    }

    private func readCondition1VoltageThreshold() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readLowPowerLoRaVoltageThreshold(sucBlock: { returnData in
            success = true
            self.voltageThreshold1 = self.integerValue(self.resultDic(returnData)["threshold"]) - 44
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        semaphore.wait()
        return success
    }

    private func configCondition1VoltageThreshold() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configLowPowerLoRaVoltageThreshold(voltageThreshold1 + 44, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        semaphore.wait()
        return success
    }

    private func readCondition1SampleInterval() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readLowPowerLoRaMinSampleInterval(sucBlock: { returnData in
            success = true
            self.sampleInterval1 = MKValid.safeString(self.resultDic(returnData)["interval"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        semaphore.wait()
        return success
    }

    private func configCondition1SampleInterval() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configLowPowerLoRaMinSampleInterval(Int(sampleInterval1) ?? 0, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        semaphore.wait()
        return success
    }

    private func readCondition1SampleTimes() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readLowPowerLoRaSampleTimes(sucBlock: { returnData in
            success = true
            self.sampleTimes1 = MKValid.safeString(self.resultDic(returnData)["times"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        semaphore.wait()
        return success
    }

    private func configCondition1SampleTimes() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configLowPowerLoRaSampleTimes(Int(sampleTimes1) ?? 0, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        semaphore.wait()
        return success
    }

    private func readCondition2VoltageThreshold() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readLowPowerGPSVoltageThreshold(sucBlock: { returnData in
            success = true
            self.voltageThreshold2 = self.integerValue(self.resultDic(returnData)["threshold"]) - 44
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        semaphore.wait()
        return success
    }

    private func configCondition2VoltageThreshold() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configLowPowerGPSVoltageThreshold(voltageThreshold2 + 44, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        semaphore.wait()
        return success
    }

    private func readCondition2SampleInterval() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readLowPowerGPSMinSampleInterval(sucBlock: { returnData in
            success = true
            self.sampleInterval2 = MKValid.safeString(self.resultDic(returnData)["interval"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        semaphore.wait()
        return success
    }

    private func configCondition2SampleInterval() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configLowPowerGPSMinSampleInterval(Int(sampleInterval2) ?? 0, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        semaphore.wait()
        return success
    }

    private func readCondition2SampleTimes() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readLowPowerGPSSampleTimes(sucBlock: { returnData in
            success = true
            self.sampleTimes2 = MKValid.safeString(self.resultDic(returnData)["times"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        semaphore.wait()
        return success
    }

    private func configCondition2SampleTimes() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configLowPowerGPSSampleTimes(Int(sampleTimes2) ?? 0, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        semaphore.wait()
        return success
    }

    private func validParams() -> Bool {
        if voltageThreshold1 < 0 || voltageThreshold1 > 20 || voltageThreshold2 < 0 || voltageThreshold2 > 20 {
            return false
        }
        if !MKValid.isStringValid(sampleInterval1)
            || (Int(sampleInterval1) ?? 0) < 1
            || (Int(sampleInterval1) ?? 0) > 1440
            || !MKValid.isStringValid(sampleInterval2)
            || (Int(sampleInterval2) ?? 0) < 1
            || (Int(sampleInterval2) ?? 0) > 1440 {
            return false
        }
        if !MKValid.isStringValid(sampleTimes1)
            || (Int(sampleTimes1) ?? 0) < 1
            || (Int(sampleTimes1) ?? 0) > 100
            || !MKValid.isStringValid(sampleTimes2)
            || (Int(sampleTimes2) ?? 0) < 1
            || (Int(sampleTimes2) ?? 0) > 100 {
            return false
        }

        return true
    }

    private func bit(_ binary: String, at location: Int) -> String {
        guard location >= 0, location < binary.count else {
            return ""
        }
        let index = binary.index(binary.startIndex, offsetBy: location)
        return String(binary[index])
    }

    private func resultDic(_ returnData: Any) -> [String: Any] {
        (returnData as? [String: Any])?["result"] as? [String: Any] ?? [:]
    }

    private func integerValue(_ value: Any?) -> Int {
        if let number = value as? NSNumber {
            return number.intValue
        }
        return Int(MKValid.safeString(value)) ?? 0
    }

    private func operationFailedBlock(with msg: String, block: @escaping (NSError) -> Void) {
        DispatchQueue.main.async {
            let error = NSError(domain: "selftest",
                                code: -999,
                                userInfo: ["errorInfo": msg])
            block(error)
        }
    }
}
