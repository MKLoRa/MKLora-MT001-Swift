//
//  MKAJSwiftAboutModel.swift
//  MKLoRaWANAJSwift
//
//  Created by aa on 2026/12/18.
//

import UIKit

import MKBaseSwiftModule
import MKLoRaSwiftCommonModule

/// About 页面数据模型（对应 OC `MKAJAboutModel`）
public class MKAJSwiftAboutModel: MKLoRaSwiftAboutPageProtocol {

    public var appName = ""

    public var appVersionLabel = ""

    public var firmwareLabel = ""

    public init() {
        appName = "MT001"
        // 与 OC 一致：App 版本号写死在模型里
        appVersionLabel = "APP Version:1.0.0"
        firmwareLabel = "FW Version:V1.0"
    }

    public var aboutIcon: UIImage? {
        MKAJSwiftResource.icon(name: "aj_aboutIcon")
    }

    public var bottomIcon: UIImage? {
        MKAJSwiftResource.icon(name: "aj_aboutBottomIcon")
    }
}
