//
//  File.swift
//  
//
//  Created by dejaWorks on 03/06/2020.
//

import UIKit
import DJWUIBuilder

open class Example2VC:UIViewController{
    
    var tvc:BaseTVC?
    
    open override func viewDidLoad() {
        super.viewDidLoad()
        setupTVC()
        setData()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            self.updateData()
        }
    }
    
    func setupTVC(){
        tvc = BaseTVC(style: .plain)
        guard let tvc = tvc else {return}
        
        _ = UITableViewControllerBuilder(tvc: tvc)
            .addTVC(on: self)
            .addV(on: view)
            .snapOnSuperView(inset: 24)
            
        
        tvc.tableView.snp.remakeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.bottom.equalToSuperview().offset(-80)
        }
    }
    
    func setData(){
        let s1 = BaseDiffData(title: "Section1")
        let d1 = BaseDiffData(title: "Item 1")
        let d2 = BaseDiffData(title: "Item 2")
        
        var section1 = DiffContainer(diffData: s1, reuseID: BaseHeader().reuseID )
        section1.items = [
            DiffContainer(diffData: d1, reuseID: BaseCell().reuseID),
            DiffContainer(diffData: d2, reuseID: BaseCell().reuseID)
        ]
        
        
        tvc?.sections = [section1]
    }
    func updateData(){
        guard let sections  = tvc?.sections,
        var section = sections.first
            else {return}
        
        let item = section.items.remove(at: 0)
        section.items.append(item)
        
        tvc?.update(sections: [section,section])
    }
}
