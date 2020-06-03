//
//  File.swift
//  
//
//  Created by dejaWorks on 03/06/2020.
//

import Foundation

// MARK: - Diff Cell + Section common data protocol
public protocol DiffableCellOrSectionP {
    var diffContainer:DiffContainer?{get set}
}
