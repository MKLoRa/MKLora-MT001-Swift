//
//  MKAJSwiftOnOffSettingsController.swift
//  MKLoRaWANAJSwift
//
//  Created by aa on 2026/12/18.
//

import UIKit
import SnapKit

import MKBaseSwiftModule
import MKSwiftCustomUI
import MKLoRaSwiftCommonModule

public class MKAJSwiftOnOffSettingsController: MKSwiftBaseViewController {

    public var pageProtocol: MKAJSwiftOnOffSettingsPageProtocol = MKAJSwiftOnOffSettingsModel()

    private lazy var tableView: MKSwiftBaseTableView = {
        let tableView = MKSwiftBaseTableView(frame: .zero, style: .plain)
        tableView.delegate = self
        tableView.dataSource = self
        return tableView
    }()

    private var section0List: [MKSwiftTextButtonCellModel] = []

    private var section1List: [MKSwiftTextSwitchCellModel] = []

    private var section2List: [MKSwiftTextButtonCellModel] = []

    private var section3List: [MKSwiftTextSwitchCellModel] = []

    private var section4List: [MKSwiftTextButtonCellModel] = []

    private var headerList: [MKSwiftTableSectionLineHeaderModel] = []

    public override func viewDidLoad() {
        super.viewDidLoad()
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
        pageProtocol.readData(sucBlock: { [weak self] in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.loadSectionDatas()
        }, failedBlock: { [weak self] error in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.view.showCentralToast((error as NSError).userInfo["errorInfo"] as? String ?? "")
        })
    }

    private func saveDataToDevice() {
        MKSwiftHudManager.shared.showHUD(with: "Config...", in: view, isPenetration: false)
        pageProtocol.configData(sucBlock: { [weak self] in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.view.showCentralToast("Success")
        }, failedBlock: { [weak self] error in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.view.showCentralToast((error as NSError).userInfo["errorInfo"] as? String ?? "")
        })
    }

    // MARK: - 开关机

    private func powerOff() {
        let cancelAction = MKSwiftAlertViewAction(title: "Cancel", handler: { [weak self] in
            guard let self = self else { return }
            self.tableView.reloadRows(at: [IndexPath(row: 2, section: 1)], with: .none)
        })

        let confirmAction = MKSwiftAlertViewAction(title: "OK", handler: { [weak self] in
            guard let self = self else { return }
            self.commandPowerOff()
        })

        let msg = "Are you sure to turn off the device? Please make sure the device has a button to turn on!"
        let alertView = MKSwiftAlertView()
        alertView.addAction(cancelAction)
        alertView.addAction(confirmAction)
        alertView.showAlert(title: "Warning!",
                            message: msg,
                            notificationName: "mk_bv_needDismissAlert")
    }

    private func commandPowerOff() {
        MKSwiftHudManager.shared.showHUD(with: "Setting...", in: view, isPenetration: false)
        MKSwiftHudManager.shared.showHUD(with: "Config...", in: view, isPenetration: false)
        MKAJSwiftInterface.aj_powerOff(sucBlock: {
            MKSwiftHudManager.shared.hide()
        }, failedBlock: { [weak self] error in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.view.showCentralToast((error as NSError).userInfo["errorInfo"] as? String ?? "")
            self.tableView.reloadRows(at: [IndexPath(row: 2, section: 1)], with: .none)
        })
    }

    // MARK: - loadSections

    private func loadSectionDatas() {
        loadSection0Datas()
        loadSection1Datas()
        loadSection2Datas()
        loadSection3Datas()
        loadSection4Datas()

        for _ in 0 ..< 5 {
            headerList.append(MKSwiftTableSectionLineHeaderModel())
        }

        tableView.reloadData()
    }

    private func loadSection0Datas() {
        // ON/Off Method
        let cellModel = MKSwiftTextButtonCellModel()
        cellModel.index = 0
        cellModel.msg = "ON/Off Method"
        cellModel.dataList = ["Continuous approach", "Multiple approaches"]
        cellModel.dataListIndex = pageProtocol.onOffMethod
        cellModel.buttonLabelFont = MKFont.font(12)
        section0List.append(cellModel)
    }

    private func loadSection1Datas() {
        // OFF by Magnet
        let cellModel1 = MKSwiftTextSwitchCellModel()
        cellModel1.index = 0
        cellModel1.msg = "OFF by Magnet"
        cellModel1.isOn = pageProtocol.offByButton
        section1List.append(cellModel1)

        // Shut-Down Payload
        let cellModel2 = MKSwiftTextSwitchCellModel()
        cellModel2.index = 1
        cellModel2.msg = "Shut-Down Payload"
        cellModel2.isOn = pageProtocol.shutDown
        section1List.append(cellModel2)

        let cellModel3 = MKSwiftTextSwitchCellModel()
        cellModel3.index = 2
        cellModel3.msg = "Power Off"
        section1List.append(cellModel3)
    }

    private func loadSection2Datas() {
        // Charging Priority
        let priorityList = ["DC Priority", "Self-Powered Solar Priority"]
        let cellModel = MKSwiftTextButtonCellModel()
        cellModel.index = 1
        cellModel.msg = "Charging Priority"
        cellModel.dataList = priorityList
        cellModel.dataListIndex = pageProtocol.chargePriority
        section2List.append(cellModel)
    }

    private func loadSection3Datas() {
        // Auto Power On
        let cellModel = MKSwiftTextSwitchCellModel()
        cellModel.index = 3
        cellModel.msg = "Auto Power On"
        cellModel.isOn = pageProtocol.autoPowerOn
        cellModel.noteMsg = "*When the battery run out, the device will be turned on when the device is in charged."
        section3List.append(cellModel)
    }

    private func loadSection4Datas() {
        // Min. Battery Level OF Auto Power On Function When Solar Charging
        let levelList = ["5%", "10%", "20%", "30%"]
        let cellModel = MKSwiftTextButtonCellModel()
        cellModel.index = 2
        cellModel.msg = "Min. Battery Level OF Auto Power On Function When Solar Charging"
        cellModel.dataList = levelList
        cellModel.dataListIndex = pageProtocol.minBatteryLevel
        section4List.append(cellModel)
    }

    // MARK: - UI

    private func loadSubViews() {
        defaultTitle = "ON/OFF Settings"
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
extension MKAJSwiftOnOffSettingsController: UITableViewDelegate {

    public func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        switch indexPath.section {
        case 0:
            return section0List[indexPath.row].cellHeightWithContentWidth(MKScreen.width)
        case 1:
            return section1List[indexPath.row].cellHeightWithContentWidth(MKScreen.width)
        case 2:
            return section2List[indexPath.row].cellHeightWithContentWidth(MKScreen.width)
        case 3:
            return section3List[indexPath.row].cellHeightWithContentWidth(MKScreen.width)
        case 4:
            return section4List[indexPath.row].cellHeightWithContentWidth(MKScreen.width)
        default:
            return 44
        }
    }

    public func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if section == 0 || section == 2 {
            return 10
        }
        return 0
    }

    public func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = MKSwiftTableSectionLineHeader.dequeueHeader(with: tableView)
        headerView.headerModel = headerList[section]
        return headerView
    }
}

// MARK: - UITableViewDataSource
extension MKAJSwiftOnOffSettingsController: UITableViewDataSource {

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
        default:
            return 0
        }
    }

    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            let cell = MKSwiftTextButtonCell.initCellWithTableView(tableView)
            cell.dataModel = section0List[indexPath.row]
            cell.delegate = self
            return cell
        case 1:
            let cell = MKSwiftTextSwitchCell.initCellWithTableView(tableView)
            cell.dataModel = section1List[indexPath.row]
            cell.delegate = self
            return cell
        case 2:
            let cell = MKSwiftTextButtonCell.initCellWithTableView(tableView)
            cell.dataModel = section2List[indexPath.row]
            cell.delegate = self
            return cell
        case 3:
            let cell = MKSwiftTextSwitchCell.initCellWithTableView(tableView)
            cell.dataModel = section3List[indexPath.row]
            cell.delegate = self
            return cell
        default:
            let cell = MKSwiftTextButtonCell.initCellWithTableView(tableView)
            cell.dataModel = section4List[indexPath.row]
            cell.delegate = self
            return cell
        }
    }
}

// MARK: - MKSwiftTextSwitchCellDelegate
/// 开关状态发生改变了
/// - Parameters:
///   - isOn: 当前开关状态
///   - index: 当前 cell 所在的 index
extension MKAJSwiftOnOffSettingsController: MKSwiftTextSwitchCellDelegate {

    public func MKSwiftTextSwitchCellStatusChanged(isOn: Bool, index: Int) {
        if index == 0 {
            //OFF by Magnet
            pageProtocol.offByButton = isOn
            section1List[0].isOn = isOn
            return
        }
        if index == 1 {
            //Shut-Down Payload
            pageProtocol.shutDown = isOn
            section1List[1].isOn = isOn
            return
        }
        if index == 2 {
            //Power Off
            powerOff()
            return
        }
        if index == 3 {
            //Auto Power On
            pageProtocol.autoPowerOn = isOn
            section3List[0].isOn = isOn
            return
        }
    }
}

// MARK: - MKSwiftTextButtonCellDelegate
/// 右侧按钮点击触发的回调事件
extension MKAJSwiftOnOffSettingsController: MKSwiftTextButtonCellDelegate {

    public func MKSwiftTextButtonCellSelected(index: Int, dataListIndex: Int, value: String) {
        if index == 0 {
            //ON/Off Method
            pageProtocol.onOffMethod = dataListIndex
            section0List[0].dataListIndex = dataListIndex
            return
        }
        if index == 1 {
            //Charge Priority
            pageProtocol.chargePriority = dataListIndex
            section2List[0].dataListIndex = dataListIndex
            return
        }
        if index == 2 {
            //Min. Battery Level OF Auto Power On Function When Solar Charging
            pageProtocol.minBatteryLevel = dataListIndex
            section4List[0].dataListIndex = dataListIndex
            return
        }
    }
}
