//
//  DiffVC.swift
//  LibraryRunner
//
//  Created by dejaWorks on 29/05/2020.
//  Copyright © 2020 dejaWorks. All rights reserved.
//

import UIKit
import DeepDiff
import DJWDiffTVC
import SnapKit

import DJWBuilderNS
import DJWUIBuilder


// MARK: - Cell List
public enum TVCHeaderList{

    case peopleSection
    
    var reuseID:String {
        switch self {
        case .peopleSection: return "PeopleSection"
        }
    }
    
    var type:UITableViewHeaderFooterView.Type{
        switch self {
        case .peopleSection: return PeopleSection.self

        }
    }
    
}
public enum TVCCellList{
    case peopleCell
    
    var reuseID:String {
        switch self {
        case .peopleCell: return "PeopleCell"
        }
    }
    
    var type:UITableViewCell.Type{
        switch self {
        case .peopleCell: return PeopleCell.self

        }
    }
    
}

// MARK: - Data types
struct PeopleData:DiffDataP, Hashable{
    
    // MARK: - data
    var name:String = ""
    var age:Int = 0
    
    // MARK: - init
    init(name:String, age:Int) {
        self.name = name
        self.age = age
    }
    
    // MARK: - compare
    var getHashValue: Int {return hashValue}
    public static func == (lhs: PeopleData, rhs: PeopleData) -> Bool {
        return lhs.hashValue == rhs.hashValue
    }
    public func hash(into hasher: inout Hasher) {
        hasher.combine(name)
        hasher.combine(age)
    }
}
struct HeaderData:DiffDataP, Hashable{
    
    // MARK: - data
    var title:String
    
    // MARK: - init
    init(title:String) {
        self.title = title
    }
    
    // MARK: - compare
    var getHashValue: Int {return hashValue}
    public static func == (lhs: HeaderData, rhs: HeaderData) -> Bool {
        return lhs.hashValue == rhs.hashValue
    }
    public func hash(into hasher: inout Hasher) {
        hasher.combine(title)
    }
    
}

// MARK: - Cell/Header
public class PeopleSection:BaseHeader{

    public override func setupUI() {
        reuseID = TVCHeaderList.peopleSection.reuseID//"PeopleSection"
    }
    public override var diffContainer: DiffContainer?{
        didSet{
            guard let headerData = diffContainer?.diffData as? HeaderData else {return}
            textLabel?.text = headerData.title
        }
    }
}
public class PeopleCell: UITableViewCell, DiffableCellOrSectionP {
     
    // MARK: - ID
    public var reuseID:String = TVCCellList.peopleCell.reuseID//"PeopleCell"
    
    // MARK: - Data
    public var diffContainer: DiffContainer?{
        didSet{
            
            if let peopleData = diffContainer?.diffData as? PeopleData{
                label.text = peopleData.name
                ageLabel.text = peopleData.age.description
                
            }
        }
    }
    
    lazy var label:UILabel = UILabelBuilder(kind: .mBold, text: "Label")
        .textColor(with: .gray)
        .build()
    
    lazy var ageLabel:UILabel = UILabelBuilder(kind: .xxlBold, text: "age")
        .textColor(with: .gray)
        .build()
    
    lazy var stack:UIStackView = UIStackViewBuilder()
        .add(ageLabel)
        .add(label)
        .axis(.horizontal)
        .buildAndAdd(on: contentView)
    
    
    public override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        stack.snp.remakeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        ageLabel.snp.remakeConstraints { make in
            make.height.equalToSuperview()
            make.width.equalTo(50)
        }
    }
    
    required public init?(coder: NSCoder) {fatalError("init(coder:) has not been implemented")}
}


open class ExampleVC: UIViewController {
    
    var tvc:BaseTVC?
    lazy var segment:UISegmentedControl = {
        let s = UISegmentedControl(items: ["A", "B", "C", "D", "E", "F", "G", "H", "I"])
        view.addSubview(s)
        s.snp.remakeConstraints { make in
            make.bottom.equalToSuperview().offset(-50)
            make.centerX.equalToSuperview()
            make.width.equalTo(200)
        }
        s.addTarget(self, action: #selector(dataChange), for: .valueChanged)
        return s
    }()
    
    
    open override func viewDidLoad() {
        super.viewDidLoad()
        
        setupTVC()
        segment.description
        dataSetInit()
        
    }
    
    func setupTVC(){
        tvc = BaseTVC(style: .plain)
        guard let tvc = tvc else {return}
        
        _ = Build(tvc: tvc)
            .addTVC(on: self)
            .addV(on: view)
            .snapOnSuperView(inset: 24)
            //.bgColor(.green)
            .register(cell: .peopleCell)
            .register(header: .peopleSection)
//            .register(cell: BaseCell.self, with: "BaseCell")
//            .register(cell: PeopleCell.self, with: PeopleCell().reuseID)
//            .register(headerFooter: PeopleSection.self, with: "PeopleSection")
            
        
        
        tvc.tableView.snp.remakeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.bottom.equalToSuperview().offset(-80)
        }
        
        
        
        
    }
    
    
    
    func dataSetInit(){
        //data
        let s1 = HeaderData(title: "First Section")
        let s2 = HeaderData(title: "Second Section")
        
        let d1 = PeopleData(name: "Trevor", age: 49)
        let d2 = PeopleData(name: "Isabel", age: 30)
        
        
        // containers
        var item1 = DiffContainer(diffData: d1)
            item1.reuseID = PeopleCell().reuseID
        
        var item2 = DiffContainer(diffData: d2)
            item2.reuseID = PeopleCell().reuseID
        
        var section1 = DiffContainer(diffData: s1)
            section1.reuseID = PeopleSection().reuseID
        
        var section2 = DiffContainer(diffData: s2)
            section2.reuseID = PeopleSection().reuseID
        
        
        
        
        section1.items = [item1, item2]
        
        
        
        tvc?.sections = [section1, section2]
    }
    
    func dataSet1(){
        
        //data
        guard var tvc = tvc else {return}
        var sections = tvc.sections


        var p1 = (sections[0].items[0].diffData as? PeopleData)
        var p2 = (sections[0].items[1].diffData as? PeopleData)
        
        
        p1?.name = "ABC"
        p2?.name = "XYZ"
        
//        sections[0].items[0].diffData = p1
//        sections[0].items[1].diffData = p2
        
        sections[0].items.insert(
            DiffContainer(diffData:
                PeopleData(name: "Jean", age: 55), reuseID: PeopleCell().reuseID), at: 1 )
        
        tvc.update(sections: sections)
        
    }
    
    func dataSet2(){
        
        //data
        guard let tvc = tvc else {return}

        var sections = tvc.sections

        if var d1 = sections[0].items[0].diffData as? PeopleData{
            d1.age = 88
            d1.name = "Asterix"
            
            sections[0].items[0].diffData = d1
        }
        
        sections[1].items.append(DiffContainer(diffData: PeopleData(name: "Puppy", age: 7), reuseID: "PeopleCell"))
  
        tvc.update(sections: sections)
        
    }
    
    func dataSet3(){
        
        //data
        guard let tvc = tvc else {return}
        var sections = tvc.sections


        let d1 = PeopleData(name: "Nobody", age: 28)
            
        sections[0].items[0] = DiffContainer(diffData: d1)
        sections[0].items[0].reuseID = PeopleCell().reuseID

        
        let s = HeaderData(title: "New Section")
        
        let d2 = PeopleData(name: "Trezor", age: 45)
        
        var aSection = DiffContainer(diffData: s, reuseID: PeopleSection().reuseID)
        aSection.items.append(DiffContainer(diffData: d2, reuseID: PeopleCell().reuseID))
        sections.append(aSection)
        
        tvc.update(sections: sections)
        
    }
   
    func dataSet4(){
        guard let tvc = tvc else {return}
        var sections = tvc.sections
        
        let item = sections[0].items.remove(at: 1)

        sections[0].items.insert(item, at: 0)
        
        
        tvc.update(sections: sections)
    }
    
    func dataSet5(){
        //data
        guard let tvc = tvc else {return}
        var sections = tvc.sections


        
        let s = HeaderData(title: "Extra Section")
        
        
        let aSection = DiffContainer(diffData: s, reuseID: PeopleSection().reuseID)
        sections.append(aSection)
        
        tvc.update(sections: sections)
    }
    
    func dataSet6(){
        //data
        let s1 = HeaderData(title: "Workers")
        let s2 = HeaderData(title: "Retired")
        
        let d1 = PeopleData(name: "Some people", age: 18)
        let d2 = PeopleData(name: "Slaves", age: 22)
        
        let d3 = PeopleData(name: "Suzzy", age: 99)
        let d4 = PeopleData(name: "Billy", age: 66)
        
        // containers
        let item1 = DiffContainer(diffData: d1,reuseID: PeopleCell().reuseID)
        let item2 = DiffContainer(diffData: d2,reuseID: PeopleCell().reuseID)
        let item3 = DiffContainer(diffData: d3,reuseID: PeopleCell().reuseID)
        let item4 = DiffContainer(diffData: d4,reuseID: PeopleCell().reuseID)
        
        var section1 = DiffContainer(diffData: s1, reuseID: PeopleSection().reuseID)
        
        var section2 = DiffContainer(diffData: s2, reuseID: PeopleSection().reuseID)
           
        
        
        
        
        section1.items = [item1, item2]
        section2.items = [item3, item4]
        
        
        
        tvc?.update(sections: [section1, section2])
    }
    
    func dataSet7(){
        //data
        let s1 = HeaderData(title: "Workers")
        let s2 = HeaderData(title: "Retired")
        
        let d2 = PeopleData(name: "Some people", age: 18)
        let d1 = PeopleData(name: "Slaves", age: 22)
        
        let d4 = PeopleData(name: "Suzzy", age: 99)
        let d3 = PeopleData(name: "Billy", age: 66)
        
        // containers
        guard let tvc = tvc else {return}
        var sections = tvc.sections
        
        
        
        sections[0].diffData = s1
        sections[1].diffData = s2
        
        sections[0].items[0].diffData = d1
        sections[0].items[1].diffData = d2
        
        sections[1].items[0].diffData = d3
        sections[1].items[1].diffData = d4
        
        tvc.update(sections: sections)
    }
    
    func dataSet8(){
        //data
        let s1 = HeaderData(title: "First Section")
        let s2 = HeaderData(title: "Second Section")
        
        let d1 = PeopleData(name: "Trevor", age: 49)
        let d2 = PeopleData(name: "Isabel", age: 30)
        
//        let d4 = PeopleData(name: "Suzzy", age: 99)
//        let d3 = PeopleData(name: "Billy", age: 66)
        
        // containers
        guard let tvc = tvc else {return}
        var sections = tvc.sections
        
        
        
        sections[0] = DiffContainer(diffData: s1, reuseID: PeopleSection().reuseID)
        sections[1].diffData = s2
        
        sections[0].items.append(DiffContainer(diffData: d1, reuseID: PeopleCell().reuseID))
        sections[0].items.append(DiffContainer(diffData: d2, reuseID: PeopleCell().reuseID))
        
//        sections[1].items[0].diffData = d3
//        sections[1].items[1].diffData = d4
        
        tvc.update(sections: sections)
    }
    
    
    func dataSet9(){
        
        guard let tvc = tvc else {return}
        var sections = tvc.sections
        
        sections.remove(at: 0)
        
        tvc.update(sections: sections)
    }
    
    @objc func dataChange(){
        
        switch segment.selectedSegmentIndex {
        case 0: dataSet1()
        case 1: dataSet2()
        case 2: dataSet3()
        case 3: dataSet4()
        case 4: dataSet5()
        case 5: dataSet6()
        case 6: dataSet7()
        case 7: dataSet8()
        case 8: dataSet9()
        default: break
            
        }
        
    }
}
/// Builder styler
open class Build {
    
    public let tvc:UITableViewController
    
    public init(tvc:UITableViewController? = nil){
        if let tvc = tvc {
            self.tvc = tvc
        }else{
            self.tvc = UITableViewController()
        }
    }
    
    public func addTVC(on:UIViewController)->Self{
        on.addChild(tvc)
        tvc.didMove(toParent: on)
        return self
    }
    /// Add tableView on view
    public func addV(on:UIView)->Self{
        on.addSubview(tvc.tableView)
        return self
    }
    
    public func snapOnSuperView(inset:CGFloat = 0)->Self{
        tvc.tableView.snp.remakeConstraints { make in
            make.edges.equalToSuperview().inset(inset)
        }
        return self
    }
    
    public func register(cell:UITableViewCell.Type, with cellID:String)->Self{
        tvc.tableView.register(cell, forCellReuseIdentifier: cellID)
        return self
        
    }
    
    public func register(headerFooter:UITableViewHeaderFooterView.Type, with cellID:String)->Self{
        tvc.tableView.register(headerFooter, forHeaderFooterViewReuseIdentifier: cellID)
        return self
        
    }
    
    public func bgColor(_ color:UIColor)->Self{
        tvc.tableView.backgroundColor = color
        return self
        
    }
    public func build()->UITableViewController{
        return tvc
    }
}
extension Build{
    /// header
    public func register(header:TVCHeaderList)->Self{
        tvc.tableView.register(header.type, forHeaderFooterViewReuseIdentifier: header.reuseID)
        return self
        
    }
    /// headers
    public func register(headers:[TVCHeaderList])->Self{
        headers.forEach { _ = register(header: $0) }
        return self
    }
    
    ///cell
    public func register(cell:TVCCellList)->Self{
        tvc.tableView.register(cell.type, forCellReuseIdentifier: cell.reuseID)
        return self
    }
    /// cells
    public func register(cells:[TVCCellList])->Self{
        cells.forEach { _ = register(cell: $0) }
        return self
    }
}
