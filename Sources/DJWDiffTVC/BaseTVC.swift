//
//  File.swift
//  
//
//  Created by dejaWorks on 29/05/2020.
//

import UIKit
//import SnapKit
import DeepDiff

import DJWBindableNS
import DJWUIBuilder

// MARK: - Diff Cell + Section common data protocol
public protocol DiffableCellOrSectionP {
    var diffableData:DiffContainer?{get set}
    var reuseID:String {get}
}

// MARK: - Diff Cell
open class BaseCell: UITableViewCell, DiffableCellOrSectionP {
    open var reuseID: String {return "BaseCell"}
    open var diffableData:DiffContainer?
    
    public override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
        setConstraints()
    }
    
    /// No need to call super
    open func setupUI(){}
    
    /// No need to call super
    open func setConstraints(){}
    
    required public init?(coder: NSCoder) {fatalError("init(coder:) has not been implemented")}
}


// MARK: - Diff section
open class BaseHeader: UITableViewHeaderFooterView, DiffableCellOrSectionP {
    
    open var reuseID: String {return "BaseHeader"}
    open var diffableData: DiffContainer?
    
 
    public override init(reuseIdentifier: String?) {
        super.init(reuseIdentifier: reuseIdentifier)
    }
    
    required public init?(coder: NSCoder) {fatalError("init(coder:) has not been implemented")}
}



// MARK: - TVC
public class BaseTVC: UITableViewController {
    

    public var sections:[DiffContainer] = []
    
    public func update(sections:[DiffContainer]){
        
        /// Value of protocol type 'DiffableDataP' cannot conform to 'DiffAware';
        /// only struct/enum/class types can conform to protocols
       
        let changes = diff(old: self.sections, new: sections)
        
//        tableView.reload(changes: changes) {
//            self.sections = sections
//        }
        
        tableView.reload(changes: changes, section: 0, updateData: {
          self.sections = sections
        })
        
        
//        self.sections = sections
//        tableView.reloadData()
    }
    
    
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
        let diffableData = sections[indexPath.section].items[indexPath.item]
        
        if var cell = tableView.dequeueReusableCell(withIdentifier: diffableData.reuseID, for: indexPath) as? DiffableCellOrSectionP{
            cell.diffableData = diffableData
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
        return item(in: indexPath)?.height ?? 44
    }
    public override func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        //if !sections[section].isHeaderVisible {return UIView()}
        let diffSection = sections[section]

        var headerV = tableView.dequeueReusableHeaderFooterView(withIdentifier: diffSection.reuseID) as? DiffableCellOrSectionP

        headerV?.diffableData = sections[section]
        return headerV as? UIView
    }
    public override func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return sections[section].height ?? 0.001
    }
    public override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        let section = sections[indexPath.section]
        let item =  section.items[indexPath.item]
        print("⚠️ Implementing section:\(section), item:\(item) \(#function) in \(description)")
    }
//    public override func tableView(_ tableView: UITableView, willSelectRowAt indexPath: IndexPath) -> IndexPath? {
//        return item(in: indexPath).selectable ? indexPath : nil
//    }
    // MARK: - helper methods
    private func item(in indexPath:IndexPath)->DiffContainer?{
        let section = sections[indexPath.section]
        let item =  section.items[indexPath.item]
        return item as? DiffContainer
    }
  
    
}
