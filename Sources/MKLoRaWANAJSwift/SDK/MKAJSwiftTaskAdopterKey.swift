//
//  MKAJSwiftTaskAdopterKey.swift
//  MKLoRaWANAJSwiftSDK
//
//  Created by aa on 2026/12/18.
//

import Foundation

/// 任务解析字典的 key（对应 OC `mk_aj_totalNumKey` / `mk_aj_totalIndexKey` / `mk_aj_contentKey`）
public enum MKAJSwiftTaskAdopterKey {
    /// 分帧数据总条数
    public static let totalNum = "mk_aj_totalNumKey"
    /// 分帧数据当前序号
    public static let totalIndex = "mk_aj_totalIndexKey"
    /// 分帧数据内容
    public static let content = "mk_aj_contentKey"
}
