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
}


public protocol BaseDiffTVMP: BaseDiffTVMDelegate{
    var baseTVMDelegate:BaseDiffTVMDelegate?{get set}
    var sections:DVar<[DiffContainer]>{get}
    var selectedItem:DVar<IndexPath?>{get}
}
open class BaseDiffTVM: NSObject, BaseDiffTVMP {
    
    // MARK: - Delegate
    public weak var baseTVMDelegate:BaseDiffTVMDelegate?
    
    
    // MARK: - VM -> V
    public var sections:DVar<[DiffContainer]> = DVar([])
    public var selectedItem: DVar<IndexPath?> = DVar(nil)
    
    
    // MARK: - V -> VM
    /// baseTVMDelegate is used in tvc
    
    open func didSelect(section: DiffContainer, item: DiffContainer, indexPath: IndexPath) {
        print("""
            ******************
            ⚠️ Implement didSelect:
            section: \(section)
            item:\(item)
            indexPath:\(indexPath)
            
            \(#function) in \(description)")
            ******************
            
            """)
        baseTVMDelegate?.didSelect(section: section, item: item, indexPath: indexPath)
        
    }
    
    open func willSelect(section: DiffContainer, item: DiffContainer, indexPath: IndexPath) {
        
        selectedItem.value = indexPath
        baseTVMDelegate?.willSelect(section: section, item: item, indexPath: indexPath)
    }
    
    open func inCellAction(cellOrSection: DiffableCellOrSectionP, senderUI: UIView, senderType: Any?, event: UIControl.Event, indexPath: IndexPath?){
        print("""
            ******************
            ⚠️ Implement inCellAction:
            cellOrSection: \(cellOrSection)
            senderUI:\(senderUI)
            senderType: \(senderType)
            event:\(event)
            diffContainer:\(cellOrSection.diffContainer)
            indexPath: \(indexPath)
            \(#function) in \(description)")
            ******************
            """)
        baseTVMDelegate?.inCellAction(cellOrSection: cellOrSection, senderUI: senderUI, senderType: senderType, event: event, indexPath: indexPath)
    }
}
