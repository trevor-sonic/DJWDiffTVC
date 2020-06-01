//
//  File.swift
//  
//
//  Created by dejaWorks on 29/05/2020.
//

import UIKit
import SnapKit

import DJWBindableNS
import DJWUIBuilder

// MARK: - Diff Cell
public protocol DiffCellP {
    var diffItem:DiffContainer?{get set}
}
public class BaseCell: UITableViewCell, DiffCellP {
    public var diffItem: DiffContainer?{
        didSet{
            ///label.text =  diffItem?.diffData ?? "not set yet"
        }
    }
    
    lazy var label:UILabel = UILabelBuilder(kind: .mBold, text: "Label")
        .textColor(with: .gray)
        .buildAndAdd(on: self.contentView)
    
    public override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        label.snp.remakeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
    
    required public init?(coder: NSCoder) {fatalError("init(coder:) has not been implemented")}
}


// MARK: - Diff section
public protocol DiffHeaderP {
    var diffSection:DiffContainer?{get set}
}
open class BaseHeader: UITableViewHeaderFooterView, DiffHeaderP {
    open var diffSection:DiffContainer?
//        {
//        didSet{
//            guard let diffData = diffSection?.diffData else {return}
//
//            label.text = diffData.getHashValue.description
//        }
//    }
    
//    public lazy var label:UILabel = UILabelBuilder(kind: .mBold, text: "Header")
//        .textColor(with: .black)
//        .buildAndAdd(on: self.contentView)
    
    
    public override init(reuseIdentifier: String?) {
        super.init(reuseIdentifier: reuseIdentifier)
//        label.snp.remakeConstraints { make in
//            make.edges.equalToSuperview()
//        }
    }
    
    required public init?(coder: NSCoder) {fatalError("init(coder:) has not been implemented")}
}



// MARK: - TVC
public class BaseTVC: UITableViewController {
    

    public var sections:[DiffContainer] = []
    
    override public init(style: UITableView.Style) {
        super.init(style: style)
    }
    required public init?(coder: NSCoder) {fatalError("init(coder:) has not been implemented")}
    
    public override func viewDidLoad() {
        super.viewDidLoad()
    
        tableView.delegate = self
        tableView.separatorStyle = .none

        tableView.register(BaseHeader.self, forHeaderFooterViewReuseIdentifier: BaseHeader.description())
    }
    
    
    ///Cell render
    public override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let diffItem = sections[indexPath.section].items[indexPath.item]
        
        if var cell = tableView.dequeueReusableCell(withIdentifier: diffItem.reuseID, for: indexPath) as? DiffCellP{
            cell.diffItem = diffItem
            //cell.dashboardCellDelegate = self
            return cell as! UITableViewCell
        }
        
        fatalError("Unknown cell!")
    }
    
    

    public override func numberOfSections(in tableView: UITableView) -> Int {
        return sections.count
    }
    
    public override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return sections[section].items.count
    }
    public override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return item(in: indexPath).height
    }
//    public override func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
//        if !sections[section].isHeaderVisible {return UIView()}
//        let diffSection = sections[section]
//        
//        var headerV = tableView.dequeueReusableHeaderFooterView(withIdentifier: diffSection.reuseID) as? DiffHeaderP
//            
//        headerV?.diffSection = sections[section]
//        return headerV as? UIView
//    }
//    public override func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
//        return sections[section].isHeaderVisible ? 44 : 0.001
//    }
    public override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        let section = sections[indexPath.section]
        let item =  section.items[indexPath.item]
        print("⚠️ Implementing section:\(section), item:\(item) \(#function) in \(description)")
    }
    public override func tableView(_ tableView: UITableView, willSelectRowAt indexPath: IndexPath) -> IndexPath? {
        return item(in: indexPath).selectable ? indexPath : nil
    }
    // MARK: - helper methods
    private func item(in indexPath:IndexPath)->DiffContainer{
        let section = sections[indexPath.section]
        let item =  section.items[indexPath.item]
        return item
    }
  
    
}
