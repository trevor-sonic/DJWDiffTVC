//
//  File.swift
//  
//
//  Created by dejaWorks on 03/06/2020.
//

import UIKit

// MARK: - Diff section
open class BaseDiffHeader: UITableViewHeaderFooterView, DiffableCellOrSectionP {
    public weak var diffCellOrSectionDelegate: DiffCellOrSectionDelegate?
    
    
    open var reuseID: String = "BaseDiffHeader"
    open var diffContainer:DiffContainer?{
        didSet{
            guard let data = diffContainer?.diffData as? BaseDiffData else {return}
            textLabel?.text = data.title
        }
    }
    
 
    public override init(reuseIdentifier: String?) {
        super.init(reuseIdentifier: reuseIdentifier)
        setupUI()
        setConstraints()
    }
    
    required public init?(coder: NSCoder) {fatalError("init(coder:) has not been implemented")}
    
    /// No need to call super
    open func setupUI(){
        if #available(iOS 13.0, *) {
            textLabel?.textColor = UIColor.label
            backgroundColor = .systemGray3
            
        } else {
            backgroundColor = .white
            
        }
    }
    
    /// No need to call super
    open func setConstraints(){}
}
