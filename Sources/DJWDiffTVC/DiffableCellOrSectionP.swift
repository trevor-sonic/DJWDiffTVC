//
//  File.swift
//  
//
//  Created by dejaWorks on 03/06/2020.
//

import UIKit

// MARK: - Diff Cell + Section common data protocol
public protocol DiffableCellOrSectionP {
    var diffContainer:DiffContainer?{get set}
    var diffCellOrSectionDelegate:DiffCellOrSectionDelegate?{get set}
}


public protocol DiffCellOrSectionDelegate:class {
    func action(cellOrSection:DiffableCellOrSectionP,
                senderUI:UIView,
                senderType:Any?,
                event:UIControl.Event)
}
