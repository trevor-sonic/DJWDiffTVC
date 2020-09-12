//
//  File.swift
//  
//
//  Created by dejaWorks on 03/06/2020.
//

import UIKit
import DJWUIBuilder


/// Minimal setup with base classes
open class Example2VC:UIViewController{
    
    var tvc:BaseDiffTVC?
    var tvm:BaseDiffTVM?
    
    open override func viewDidLoad() {
        super.viewDidLoad()
        setupTVC()
        setData()
        
        // update data after 3 secs.
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            self.updateData()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 6) {
            self.updateData2()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 8) {
            //guard var data = ((self.tvm?.sections.value[0].items[0].diffData) as? BaseDiffData) else {return}
            
            self.tvm?.sections.value[0].items[1].diffData = BaseDiffData(title: "NICE!")
            
        }
    }
    
    func setupTVC(){
        tvc = BaseDiffTVC(style: .plain)
        tvm = BaseDiffTVM()
        //tvm?.canSwipeToDelete = true
        
        guard let tvc = tvc else {return}
        
        tvm?.baseTVMDelegate = self
        
        _ = UITableViewControllerBuilder(tvc: tvc)
            .addTVC(on: self)
            .addV(on: view)
            .snapOnSuperView(inset: 24)
        
        tvc.viewModel = tvm
        
        
    }
    
    func setData(){
        let s1 = BaseDiffData(title: "Section1")
        let d1 = BaseDiffData(title: "Item 1")
        let d2 = BaseDiffData(title: "Item 2")
        
        var section1 = DiffContainer(diffData: s1, reuseID: BaseDiffHeader().reuseID )
        section1.items = [
            DiffContainer(diffData: d1, reuseID: BaseDiffCell().reuseID),
            DiffContainer(diffData: d2, reuseID: BaseDiffCell().reuseID)
        ]
        
        
        tvm?.sections.value = [section1]
    }
    func updateData(){
        guard let sections  = tvm?.sections.value,
            var section = sections.first
            else {return}
        
        let item = section.items.remove(at: 0)
        section.items.append(item)
        
        tvm?.sections.value = [section,section]
    }
    func updateData2(){
        
        
        //        item.diffData = d
        //        sections[0].items[0].diffData = item
        
        tvm?.sections.value[0].items[0].diffData = BaseDiffData(title: "Rename")
        
        //tvm?.sections.value = [section,section]
    }
}
extension Example2VC:BaseDiffTVMDelegate{
    public func didDelete(item: DiffContainer, indexPath: IndexPath) {
        //
    }
    
    
    public func didSelect(section: DiffContainer, item: DiffContainer, indexPath: IndexPath) {
        
        print("""
            ******************
            ⚠️ Implement didSelect:
            section: \(section)
            item:\(item)
            indexPath:\(indexPath)
            
            \(#function) in \(description)")
            ******************
            
            """)
        
        
    }
    
    public func willSelect(section: DiffContainer, item: DiffContainer, indexPath: IndexPath) {
//        print("""
//            ******************
//            ⚠️ Implement willSelect:
//            section: \(section)
//            item:\(item)
//            indexPath:\(indexPath)
//            
//            \(#function) in \(description)")
//            ******************
//            
//            """)
    }
    
    public func inCellAction(cellOrSection: DiffableCellOrSectionP, senderUI: UIView, senderType: Any?, event: UIControl.Event, indexPath: IndexPath?){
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
    }
}
