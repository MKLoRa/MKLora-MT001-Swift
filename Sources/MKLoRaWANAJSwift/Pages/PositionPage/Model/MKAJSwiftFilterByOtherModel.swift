//
//  MKAJSwiftFilterByOtherModel.swift
//  MKLoRaWANAJSwift
//
//  Created by aa on 2026/12/21.
//

import UIKit

import MKBaseSwiftModule
import MKLoRaSwiftCommonModule

/// Other 过滤条件（对应 OC `MKAJFilterRawAdvDataModel`）
public class MKAJSwiftFilterRawAdvDataModel: NSObject, MKAJSwiftBLEFilterRawDataProtocol {

    /// 过滤的数据类型，1 字节的 16 进制字符串
    public var dataType: String = ""

    /// 过滤数据的起始位置
    public var minIndex: Int = 0

    /// 过滤数据的结束位置
    public var maxIndex: Int = 0

    /// 过滤的内容
    public var rawData: String = ""

    public func update(with dict: [String: Any]) {
        dataType = MKValid.safeString(dict["type"])
        minIndex = Int(MKValid.safeString(dict["start"])) ?? 0
        maxIndex = Int(MKValid.safeString(dict["end"])) ?? 0
        rawData = MKValid.safeString(dict["data"])
    }
}

/// Other Type Filter 页数据模型（对应 OC `MKAJFilterByOtherModel`）
public class MKAJSwiftFilterByOtherModel: NSObject, MKLoRaSwiftFilterByOtherPageProtocol {

    public var pageTitle: String = ""

    public var isOn: Bool = false

    /// 0:A 1:A & B 2:A | B 3:A & B & C 4:(A & B) | C 5:A | B | C
    public var relationship: Int = 0

    /// 当前过滤条件列表（对应设备返回的 conditionList，key: type/start/end/data）
    public var rawDataList: [[String: Any]] = []

    private let readQueue = DispatchQueue(label: "filterOtherQueue")

    private let semaphore = DispatchSemaphore(value: 0)

    // MARK: - interface

    public func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.readFilterStatus() {
                self.operationFailedBlock(with: "Read Filter Status Error", block: failedBlock)
                return
            }

            if !self.readRelationship() {
                self.operationFailedBlock(with: "Read Relationship Error", block: failedBlock)
                return
            }

            if !self.readConditions() {
                self.operationFailedBlock(with: "Read Conditions Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    public func configWithRawDataList(_ list: [MKLoRaSwiftFilterRawAdvDataModel],
                                      relationship: MKLoRaSwiftFilterByOtherType,
                                      sucBlock: @escaping () -> Void,
                                      failedBlock: @escaping (NSError) -> Void) {
        var tempList: [MKAJSwiftFilterRawAdvDataModel] = []
        for model in list {
            let tempModel = MKAJSwiftFilterRawAdvDataModel()
            tempModel.dataType = model.dataType
            tempModel.minIndex = model.minIndex
            tempModel.maxIndex = model.maxIndex
            tempModel.rawData = model.rawData
            tempList.append(tempModel)
        }
        configData(rawDataList: tempList,
                   relationship: MKAJSwiftFilterByOther(rawValue: relationship.rawValue) ?? .a,
                   sucBlock: sucBlock,
                   failedBlock: failedBlock)
    }

    public func configData(rawDataList: [MKAJSwiftFilterRawAdvDataModel],
                           relationship: MKAJSwiftFilterByOther,
                           sucBlock: @escaping () -> Void,
                           failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.configConditions(rawDataList) {
                self.operationFailedBlock(with: "Config Conditions Error", block: failedBlock)
                return
            }

            if !self.configFilterStatus() {
                self.operationFailedBlock(with: "Config Filter Status Error", block: failedBlock)
                return
            }

            if !self.configRelationship(relationship) {
                self.operationFailedBlock(with: "Config Relationship Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    // MARK: - Private method

    private func readFilterStatus() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readFilterByOtherStatus(sucBlock: { returnData in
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

    private func configFilterStatus() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configFilterByOtherStatus(isOn, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readRelationship() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readFilterByOtherRelationship(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.relationship = Int(MKValid.safeString(result?["relationship"])) ?? 0
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configRelationship(_ relationship: MKAJSwiftFilterByOther) -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configFilterByOtherRelationship(relationship, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readConditions() -> Bool {
        var success = false
        MKAJSwiftInterface.aj_readFilterByOtherConditions(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.rawDataList = result?["conditionList"] as? [[String: Any]] ?? []
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configConditions(_ list: [MKAJSwiftFilterRawAdvDataModel]) -> Bool {
        var success = false
        MKAJSwiftInterface.aj_configFilterByOtherConditions(list, sucBlock: {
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
            let error = NSError(domain: "filterOtherParams",
                                code: -999,
                                userInfo: ["errorInfo": msg])
            block(error)
        }
    }
}
