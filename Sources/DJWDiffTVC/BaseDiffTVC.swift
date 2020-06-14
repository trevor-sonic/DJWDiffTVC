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




// MARK: - TVC

open class BaseDiffTVC: UITableViewController {


    // MARK: - VM
    public var viewModel:BaseDiffTVMP?{ didSet{ bindVM() } }
    
    // MARK: - Bind
    func bindVM(){
        guard let viewModel = viewModel else {return}
        
        viewModel.sections.bindAndSet { value in
            self.update(sections: value)
        }
    }
    
    // local data for view
    public var sections:[DiffContainer] = []
    
    // compare old and new sections
    open func update(sections:[DiffContainer]){
 
        let changes = diff(old: self.sections, new: sections)

        //print("\nchanges: \(String(describing: changes.map{$0}))")
        
        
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
        tableView.reloadSection(changes: filtred) { _ in }

    }
    

    
    override public init(style: UITableView.Style) {
        super.init(style: style)
    }
    required public init?(coder: NSCoder) {fatalError("init(coder:) has not been implemented")}
    
    public override func viewDidLoad() {
        super.viewDidLoad()
    
        tableView.delegate = self
        tableView.separatorStyle = .none

        tableView.register(BaseDiffCell.self, forCellReuseIdentifier: BaseDiffCell().reuseID)
        tableView.register(BaseDiffHeader.self, forHeaderFooterViewReuseIdentifier: BaseDiffHeader().reuseID)
        
        tableView.rowHeight = UITableView.automaticDimension
        tableView.sectionHeaderHeight = UITableView.automaticDimension
        
        //tableView.estimatedRowHeight = 55.0
    }
    
    
    ///Cell render
    open override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let diffContainer = sections[indexPath.section].items[indexPath.item]
        
        if var cell = tableView.dequeueReusableCell(withIdentifier: diffContainer.reuseID, for: indexPath) as? DiffableCellOrSectionP{
            cell.diffContainer = diffContainer
            cell.diffCellOrSectionDelegate = self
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
        
        let auto = tableView.rowHeight
        return item(in: indexPath)?.height ?? auto//44
    }

    public override func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        //if !sections[section].isHeaderVisible {return UIView()}
        let diffSection = sections[section]

        var headerV = tableView.dequeueReusableHeaderFooterView(withIdentifier: diffSection.reuseID) as? DiffableCellOrSectionP

        headerV?.diffContainer = sections[section]
        return headerV as? UIView
    }
    public override func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        //return sections[section].height ?? 0.001
        let auto = tableView.rowHeight
        return sections[section].height ?? auto
    }

    public override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        let section = sections[indexPath.section]
        let item =  section.items[indexPath.item]
        var justSection = section
        justSection.items.removeAll()
        
        //baseTVCDelegate?.didSelect(section: justSection, item: item, indexPath: indexPath)
        
        viewModel?.baseTVMDelegate?.didSelect(
            section: justSection,
            item: item,
            indexPath: indexPath)
        
        
//        let arg = (justSection,item,indexPath)
//
//        viewModel?.didSelect(arg)
        
    }
    public override func tableView(_ tableView: UITableView, willSelectRowAt indexPath: IndexPath) -> IndexPath? {
        let section = sections[indexPath.section]
        let item =  section.items[indexPath.item]
        //print("⚠️ Implementing section:\(section), item:\(item) \(#function) in \(description)")
        var justSection = section
        justSection.items.removeAll()
        
            viewModel?.baseTVMDelegate?.willSelect(section: justSection, item: item, indexPath: indexPath)
        
        return item.isSelectable ? indexPath : nil
    }
    
    // MARK: - helper methods

    private func item(in indexPath:IndexPath)->DiffContainer?{

        let section = sections[indexPath.section]
        let item =  section.items[indexPath.item]
        return item
    }
  
    
}

extension BaseDiffTVC:DiffCellOrSectionDelegate{
    public func action(cellOrSection: DiffableCellOrSectionP, senderUI: UIView, senderType: Any?, event: UIControl.Event) {
//        print("""
//        ******************
//        ⚠️ Implement:
//        cellOrSection: \(cellOrSection)
//        senderUI:\(senderUI)
//        event:\(event)
//        diffContainer:\(cellOrSection.diffContainer)
//        \(#function) in \(description)")
//        ******************
//
//        """)
        var indexPath:IndexPath?
        if let cell = cellOrSection as? UITableViewCell,
            let ip:IndexPath = tableView.indexPath(for: cell) {
            indexPath = ip
        }
        
        viewModel?.baseTVMDelegate?.inCellAction(cellOrSection: cellOrSection, senderUI: senderUI, senderType: senderType, event: event, indexPath: indexPath)
    }
}
