//
//  MKAJSwiftSelftestController.swift
//  MKLoRaWANAJSwift
//
//  Created by aa on 2026/12/18.
//

import UIKit
import SnapKit

import MKBaseSwiftModule
import MKSwiftCustomUI
import MKLoRaSwiftCommonModule

public class MKAJSwiftSelftestController: MKSwiftBaseViewController {

    public var dataModel = MKAJSwiftSelftestModel()

    private lazy var tableView: MKSwiftBaseTableView = {
        let tableView = MKSwiftBaseTableView(frame: .zero, style: .plain)
        tableView.delegate = self
        tableView.dataSource = self
        return tableView
    }()

    private var section0List: [MKAJSwiftSelftestCellModel] = []

    private var section1List: [MKAJSwiftPCBAStatusCellModel] = []

    private var section2List: [MKAJSwiftSelftestVoltageThresholdCellModel] = []

    private var section3List: [MKSwiftTextFieldCellModel] = []

    private var section4List: [MKAJSwiftSelftestVoltageThresholdCellModel] = []

    private var section5List: [MKSwiftTextFieldCellModel] = []

    private var headerList: [MKSwiftTableSectionLineHeaderModel] = []

    public override func viewDidLoad() {
        super.viewDidLoad()
        MKLoRaSwiftKeyboardManager.registerDodgeView(view)
        loadSubViews()
        readDataFromDevice()
    }

    // MARK: - super method

    public override func rightButtonMethod() {
        saveDataToDevice()
    }

    // MARK: - interface

    private func readDataFromDevice() {
        MKSwiftHudManager.shared.showHUD(with: "Reading...", in: view, isPenetration: false)
        dataModel.readData(sucBlock: { [weak self] in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.loadSectionDatas()
        }, failedBlock: { [weak self] error in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.view.showCentralToast(error.userInfo["errorInfo"] as? String ?? "")
        })
    }

    private func saveDataToDevice() {
        MKSwiftHudManager.shared.showHUD(with: "Config...", in: view, isPenetration: false)
        dataModel.configData(sucBlock: { [weak self] in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.view.showCentralToast("Success")
        }, failedBlock: { [weak self] error in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.view.showCentralToast(error.userInfo["errorInfo"] as? String ?? "")
        })
    }

    // MARK: - loadSections

    private func loadSectionDatas() {
        loadSection0Datas()
        loadSection1Datas()
        loadSection2Datas()
        loadSection3Datas()
        loadSection4Datas()
        loadSection5Datas()

        for _ in 0 ..< 6 {
            headerList.append(MKSwiftTableSectionLineHeaderModel())
        }

        tableView.reloadData()
    }

    private func loadSection0Datas() {
        let cellModel = MKAJSwiftSelftestCellModel()
        let gps = Int(dataModel.gps) ?? 0
        let acceData = Int(dataModel.acceData) ?? 0
        let flash = Int(dataModel.flash) ?? 0
        if gps == 0 && acceData == 0 && flash == 0 {
            cellModel.value0 = "0"
        }
        cellModel.value1 = (gps == 1) ? "1" : ""
        cellModel.value2 = (acceData == 1) ? "2" : ""
        cellModel.value3 = (flash == 1) ? "3" : ""
        section0List.append(cellModel)
    }

    private func loadSection1Datas() {
        let cellModel = MKAJSwiftPCBAStatusCellModel()
        let pcbaStatus = Int(dataModel.pcbaStatus) ?? 0
        cellModel.value0 = (pcbaStatus == 0) ? "0" : ""
        cellModel.value1 = (pcbaStatus == 1) ? "1" : ""
        cellModel.value2 = (pcbaStatus == 2) ? "2" : ""
        section1List.append(cellModel)
    }

    private func loadSection2Datas() {
        let cellModel = MKAJSwiftSelftestVoltageThresholdCellModel()
        cellModel.index = 0
        cellModel.msg = "Condition 1 Voltage Threshold"
        cellModel.threshold = dataModel.voltageThreshold1
        section2List.append(cellModel)
    }

    private func loadSection3Datas() {
        let cellModel1 = MKSwiftTextFieldCellModel()
        cellModel1.index = 0
        cellModel1.msg = "Min. Sample Interval"
        cellModel1.textPlaceholder = "1~1440"
        cellModel1.textFieldType = .realNumberOnly
        cellModel1.maxLength = 4
        cellModel1.unit = "Mins"
        cellModel1.textFieldValue = dataModel.sampleInterval1
        section3List.append(cellModel1)

        let cellModel2 = MKSwiftTextFieldCellModel()
        cellModel2.index = 1
        cellModel2.msg = "Sample Times"
        cellModel2.textPlaceholder = "1~100"
        cellModel2.textFieldType = .realNumberOnly
        cellModel2.maxLength = 3
        cellModel2.unit = "Times"
        cellModel2.textFieldValue = dataModel.sampleTimes1
        section3List.append(cellModel2)
    }

    private func loadSection4Datas() {
        let cellModel = MKAJSwiftSelftestVoltageThresholdCellModel()
        cellModel.index = 1
        cellModel.msg = "Condition 2 Voltage Threshold"
        cellModel.threshold = dataModel.voltageThreshold2
        section4List.append(cellModel)
    }

    private func loadSection5Datas() {
        let cellModel1 = MKSwiftTextFieldCellModel()
        cellModel1.index = 2
        cellModel1.msg = "Min. Sample Interval"
        cellModel1.textPlaceholder = "1~1440"
        cellModel1.textFieldType = .realNumberOnly
        cellModel1.maxLength = 4
        cellModel1.unit = "Mins"
        cellModel1.textFieldValue = dataModel.sampleInterval2
        section5List.append(cellModel1)

        let cellModel2 = MKSwiftTextFieldCellModel()
        cellModel2.index = 3
        cellModel2.msg = "Sample Times"
        cellModel2.textPlaceholder = "1~100"
        cellModel2.textFieldType = .realNumberOnly
        cellModel2.maxLength = 3
        cellModel2.unit = "Times"
        cellModel2.textFieldValue = dataModel.sampleTimes2
        section5List.append(cellModel2)
    }

    // MARK: - UI

    private func loadSubViews() {
        defaultTitle = "Selftest Interface"
        rightButton.setImage(MKAJSwiftResource.icon(name: "aj_slotSaveIcon"), for: .normal)
        view.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.left.right.equalTo(0)
            make.top.equalTo(view).offset(MKLayout.topBarHeight)
            make.bottom.equalTo(view).offset(-MKLayout.safeAreaBottom)
        }
    }
}

// MARK: - UITableViewDelegate
extension MKAJSwiftSelftestController: UITableViewDelegate {

    public func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.section == 0 {
            return 60
        }
        return 44
    }

    public func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        10
    }
}

// MARK: - UITableViewDataSource
extension MKAJSwiftSelftestController: UITableViewDataSource {

    public func numberOfSections(in tableView: UITableView) -> Int {
        headerList.count
    }

    public func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            return section0List.count
        case 1:
            return section1List.count
        case 2:
            return section2List.count
        case 3:
            return section3List.count
        case 4:
            return section4List.count
        case 5:
            return section5List.count
        default:
            return 0
        }
    }

    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            let cell = MKAJSwiftSelftestCell.initCellWithTableView(tableView)
            cell.dataModel = section0List[indexPath.row]
            return cell
        case 1:
            let cell = MKAJSwiftPCBAStatusCell.initCellWithTableView(tableView)
            cell.dataModel = section1List[indexPath.row]
            return cell
        case 2:
            let cell = MKAJSwiftSelftestVoltageThresholdCell.initCellWithTableView(tableView)
            cell.dataModel = section2List[indexPath.row]
            cell.delegate = self
            return cell
        case 3:
            let cell = MKSwiftTextFieldCell.initCellWithTableView(tableView)
            cell.dataModel = section3List[indexPath.row]
            cell.delegate = self
            return cell
        case 4:
            let cell = MKAJSwiftSelftestVoltageThresholdCell.initCellWithTableView(tableView)
            cell.dataModel = section4List[indexPath.row]
            cell.delegate = self
            return cell
        default:
            let cell = MKSwiftTextFieldCell.initCellWithTableView(tableView)
            cell.dataModel = section5List[indexPath.row]
            cell.delegate = self
            return cell
        }
    }
}

// MARK: - MKSwiftTextFieldCellDelegate
/// textField内容发送改变时的回调事件
extension MKAJSwiftSelftestController: MKSwiftTextFieldCellDelegate {

    public func mkDeviceTextCellValueChanged(_ index: Int, textValue: String) {
        switch index {
        case 0:
            // Condition1 Min. Sample Interval
            dataModel.sampleInterval1 = textValue
            section3List[0].textFieldValue = textValue
        case 1:
            // Condition1 Sample Times
            dataModel.sampleTimes1 = textValue
            section3List[1].textFieldValue = textValue
        case 2:
            // Condition2 Min. Sample Interval
            dataModel.sampleInterval2 = textValue
            section5List[0].textFieldValue = textValue
        case 3:
            // Condition2 Sample Times
            dataModel.sampleTimes2 = textValue
            section5List[1].textFieldValue = textValue
        default:
            break
        }
    }
}

// MARK: - MKAJSwiftSelftestVoltageThresholdCellDelegate
extension MKAJSwiftSelftestController: MKAJSwiftSelftestVoltageThresholdCellDelegate {

    public func aj_selftestVoltageThresholdCellThresholdChanged(_ index: Int, threshold: Int) {
        switch index {
        case 0:
            // Condition1 Voltage Threshold
            dataModel.voltageThreshold1 = threshold
            section2List[0].threshold = threshold
        case 1:
            // Condition2 Voltage Threshold
            dataModel.voltageThreshold2 = threshold
            section4List[0].threshold = threshold
        default:
            break
        }
    }
}
