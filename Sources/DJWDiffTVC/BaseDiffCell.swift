//
//  File.swift
//  
//
//  Created by dejaWorks on 03/06/2020.
//

import UIKit

// MARK: - Diff Cell
open class BaseDiffCell: UITableViewCell, DiffableCellOrSectionP {
    public weak var diffCellOrSectionDelegate: DiffCellOrSectionDelegate?

    open var reuseID: String = "BaseDiffCell"
    open var diffContainer:DiffContainer?{
        didSet{
            guard let data = diffContainer?.diffData as? BaseDiffData else {return}
            textLabel?.text = data.title
        }
    }
    
    public override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
        setConstraints()
    }
    
    

    /// No need to call super
    open func setupUI(){
        let v = UIView()
        
        
        
        if #available(iOS 13.0, *) {
            textLabel?.textColor = UIColor.label
            backgroundColor = .systemGray4
            v.backgroundColor = .systemGray2
        } else {
            textLabel?.textColor = .darkGray
            backgroundColor = .white
            v.backgroundColor = .darkGray
        }
        
        
        contentView.backgroundColor = .clear
        
        
        selectedBackgroundView = v
    }
    
    /// No need to call super
    open func setConstraints(){}
    
    required public init?(coder: NSCoder) {fatalError("init(coder:) has not been implemented")}
}
