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
    var diffContainer:DiffContainer?{get set}
}

// MARK: - Diff Cell
open class BaseCell: UITableViewCell, DiffableCellOrSectionP {
    open var reuseID: String = "BaseCell"
    open var diffContainer:DiffContainer?
    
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
    
    open var reuseID: String = "BaseHeader"
    open var diffContainer: DiffContainer?
    
 
    public override init(reuseIdentifier: String?) {
        super.init(reuseIdentifier: reuseIdentifier)
        setupUI()
        setConstraints()
    }
    
    required public init?(coder: NSCoder) {fatalError("init(coder:) has not been implemented")}
    
    /// No need to call super
    open func setupUI(){}
    
    /// No need to call super
    open func setConstraints(){}
}



// MARK: - TVC
public class BaseTVC: UITableViewController {
    

    public var sections:[DiffContainer] = []
    
    public func update(sections:[DiffContainer]){
 
        let changes = diff(old: self.sections, new: sections)

        print("\nchanges: \(String(describing: changes.map{$0}))")
        
        
        changes.forEach { change in
            change.replace.map { container in
                let sectionIndex = container.index
                
                let changes = diff(old: self.sections[sectionIndex].items, new: sections[sectionIndex].items)
                
                //print("\nchanges: \(String(describing: changes.map{$0}))")
                
                tableView.reload(changes: changes, section: sectionIndex, updateData: {
                    self.sections[sectionIndex].items = sections[sectionIndex].items
                })
                
                
            }
        }
        
        let filtred:[Change<DiffContainer>] = changes.compactMap { change in
            if change.replace?.oldItem != nil {return nil}
            else
            {return change}
        }
            
        self.sections = sections
        tableView.reloadSection(changes: filtred) { b in
           
        }
        
        
        
        
        
        
        

//
////            change.insert.map { container in
////                let sectionIndex = container.index
////                tableView.reloadSection(changes: changes) { _ in
////                    self.sections = sections
////                }
////            }
//        }
        
        //print(filtred)
        
        
        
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
        let diffContainer = sections[indexPath.section].items[indexPath.item]
        
        if var cell = tableView.dequeueReusableCell(withIdentifier: diffContainer.reuseID, for: indexPath) as? DiffableCellOrSectionP{
            cell.diffContainer = diffContainer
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

        headerV?.diffContainer = sections[section]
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
