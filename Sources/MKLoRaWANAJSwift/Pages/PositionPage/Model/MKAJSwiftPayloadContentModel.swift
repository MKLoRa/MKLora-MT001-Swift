//
//  MKAJSwiftPayloadContentModel.swift
//  MKLoRaWANAJSwift
//
//  Created by aa on 2026/12/21.
//

import UIKit

import MKLoRaSwiftCommonModule

/// 负载内容选择页数据模型（对应 OC `MKAJPayloadContentModel`）
public class MKAJSwiftPayloadContentModel: NSObject, MKLoRaSwiftPayloadContentPageProtocol {

    public func beaconContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftBeaconContentController()
        vc.pageProtocol = MKAJSwiftBeaconContentModel()
        return vc
    }

    public func uidContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftUIDContentController()
        vc.pageProtocol = MKAJSwiftUIDContentModel()
        return vc
    }

    public func urlContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftURLContentController()
        vc.pageProtocol = MKAJSwiftURLContentModel()
        return vc
    }

    public func tlmContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftTLMContentController()
        vc.pageProtocol = MKAJSwiftTLMContentModel()
        return vc
    }

    public func bxpBeaconContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftBXPBeaconContentController()
        vc.pageProtocol = MKAJSwiftBXPBeaconContentModel()
        return vc
    }

    public func bxpInfoContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftBXPInfoContentController()
        vc.pageProtocol = MKAJSwiftBXPInfoContentModel()
        return vc
    }

    public func bxpAccContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftBXPAccContentController()
        vc.pageProtocol = MKAJSwiftBXPAccContentModel()
        return vc
    }

    public func bxpTHContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftBXPTHContentController()
        vc.pageProtocol = MKAJSwiftBXPTHContentModel()
        return vc
    }

    public func bxpButtonContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftBXPButtonContentController()
        vc.pageProtocol = MKAJSwiftBXPButtonContentModel()
        return vc
    }

    public func bxpTagContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftBXPTagContentController()
        vc.pageProtocol = MKAJSwiftBXPTagContentModel()
        return vc
    }

    public func otherContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftOtherTypeContentController()
        vc.pageProtocol = MKAJSwiftOtherTypeContentModel()
        return vc
    }

    public func tofContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftTofContentController()
        vc.pageProtocol = MKAJSwiftTofContentModel()
        return vc
    }

    public func pirContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftPirContentController()
        vc.pageProtocol = MKAJSwiftPirContentModel()
        return vc
    }

    public func nanoBeaconContentViewController() -> UIViewController? {
        let vc = MKLoRaSwiftNanoBeaconContentController()
        vc.pageProtocol = MKAJSwiftNanoBeaconContentModel()
        return vc
    }
}
