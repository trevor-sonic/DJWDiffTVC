//
//  BaseDiffTVM.swift
//  
//
//  Created by dejaWorks on 11/06/2020.
//

import UIKit
import DeepDiff
import DJWBindableVar
import DJWCommon

public protocol BaseDiffTVMDelegate:class{
    func didSelect(section:DiffContainer, item:DiffContainer, indexPath:IndexPath)
    func willSelect(section:DiffContainer, item:DiffContainer, indexPath:IndexPath)
    func inCellAction(cellOrSection: DiffableCellOrSectionP, senderUI: UIView, senderType: Any?, event: UIControl.Event, indexPath:IndexPath?)
    func didDelete(item:DiffContainer, indexPath: IndexPath)
}


public protocol BaseDiffTVMP: BaseDiffTVMDelegate{
    var baseTVMDelegate:BaseDiffTVMDelegate?{get set}
    var sections:DVar<[DiffContainer]>{get}
    var selectedItem:DVar<IndexPath?>{get}
}
open class BaseDiffTVM: NSObject, BaseDiffTVMP {
    public func didDelete(item: DiffContainer, indexPath: IndexPath) {
        //
    }
    
    
    // MARK: - Delegate
    public weak var baseTVMDelegate:BaseDiffTVMDelegate?
    
    // MARK: - Config
    open var canSwipeToDelete:Bool {return false}
    open var canReorder:Bool {return false}
    
    // MARK: - VM -> V
    public var sections:DVar<[DiffContainer]> = DVar([])
    public var selectedItem: DVar<IndexPath?> = DVar(nil)
    
    
    // MARK: - V -> VM
    /// baseTVMDelegate is used in tvc
    
    open func didSelect(section: DiffContainer, item: DiffContainer, indexPath: IndexPath) {
//        print("""
//            ******************
//            ⚠️ Implement didSelect:
//            section: \(section)
//            item:\(item)
//            indexPath:\(indexPath)
//            
//            \(#function) in \(description)")
//            ******************
//            
//            """)
        baseTVMDelegate?.didSelect(section: section, item: item, indexPath: indexPath)
        
    }
    
    open func willSelect(section: DiffContainer, item: DiffContainer, indexPath: IndexPath) {
        
        selectedItem.value = indexPath
        baseTVMDelegate?.willSelect(section: section, item: item, indexPath: indexPath)
    }
    
    open func inCellAction(cellOrSection: DiffableCellOrSectionP, senderUI: UIView, senderType: Any?, event: UIControl.Event, indexPath: IndexPath?){
//        print("""
//            ******************
//            ⚠️ Implement inCellAction:
//            cellOrSection: \(cellOrSection)
//            senderUI:\(senderUI)
//            senderType: \(senderType)
//            event:\(event)
//            diffContainer:\(cellOrSection.diffContainer)
//            indexPath: \(indexPath)
//            \(#function) in \(description)")
//            ******************
//            """)
        baseTVMDelegate?.inCellAction(cellOrSection: cellOrSection, senderUI: senderUI, senderType: senderType, event: event, indexPath: indexPath)
    }
    
    public func setDemoData(){
        let s1 = BaseDiffData(title: "Section1")
        let d1 = BaseDiffData(title: "Item 1")
        let d2 = BaseDiffData(title: "Item 2")
        
        var section1 = DiffContainer(diffData: s1, reuseID: BaseDiffHeader().reuseID )
        section1.items = [
            DiffContainer(diffData: d1, reuseID: BaseDiffCell().reuseID),
            DiffContainer(diffData: d2, reuseID: BaseDiffCell().reuseID)
        ]
        
        
        sections.value = [section1]
    }
    public func delete(at indexPath:IndexPath){
        guard canSwipeToDelete else {
            print("⚠️ canSwipeToDelete is false \(#function) in \(description)")
            return}
        
        //let section = sections.value[indexPath.section]
        let item = sections.value[indexPath.section].items[indexPath.item]
    
        sections.value[indexPath.section].items.remove(at: indexPath.item)
        
        baseTVMDelegate?.didDelete(item: item, indexPath: indexPath)
    }
    public func reloadCompletion(){
        
    }
}
