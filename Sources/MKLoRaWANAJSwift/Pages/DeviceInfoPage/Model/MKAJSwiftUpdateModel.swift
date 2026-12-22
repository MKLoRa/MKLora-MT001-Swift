//
//  MKAJSwiftUpdateModel.swift
//  MKLoRaWANAJSwift
//
//  Created by aa on 2026/12/18.
//

import Foundation
import CoreBluetooth

import MKLoRaSwiftCommonModule

public class MKAJSwiftUpdateModel: NSObject, MKLoRaSwiftUpdatePageProtocol {

    // MARK: - MKLoRaSwiftUpdatePageProtocol

    public func mk_lora_update_useDFUWapper() -> Bool {
        true
    }

    public func mk_lora_update_peripheral() -> CBPeripheral? {
        MKAJSwiftCentralManager.shared.peripheral()
    }

    public func mk_lora_update_disconnect() {
        MKAJSwiftCentralManager.shared.disconnect()
    }

    public func mk_lora_update_startDfuNotificationName() -> String? {
        "mk_aj_startDfuProcessNotification"
    }

    public func mk_lora_update_dfuStateChangedNotificationName() -> String? {
        "mk_aj_dfuStateChangedNotification"
    }

    public func mk_lora_update_cleanUpAfterUpdate() {
        MKAJSwiftCentralManager.sharedDealloc()
        NotificationCenter.default.post(name: .mk_aj_centralDeallocNotification, object: nil)
    }
}
