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


public protocol BaseDiffTVMP{
    var baseTVMDelegate:BaseDiffTVMDelegate?{get set}
    var sections:DVar<[DiffContainer]>{get}
}
open class BaseDiffTVM: NSObject, BaseDiffTVMP {
    
    // MARK: - Delegate
    public weak var baseTVMDelegate:BaseDiffTVMDelegate?
    
    
    // MARK: - VM -> V
    public var sections:DVar<[DiffContainer]> = DVar([])
    
    // MARK: - V -> VM
    /// baseTVMDelegate is used in tvc
    
}
