//
//  File.swift
//  
//
//  Created by dejaWorks on 05/06/2020.
//

import UIKit
import DJWUIBuilder
import DJWBuilderNS
import DJWBaseVC
import DJWBindableNS
import DJWBindableVar




// MARK: - Diff OptionsCell
open class FruitCell: BaseTVCell, DiffableCellOrSectionP {
    
    public weak var diffCellOrSectionDelegate: DiffCellOrSectionDelegate?
    
    // MARK: - ID
    open var reuseID: String = "FruitCell"
    
    // MARK: - Enum typing
    public enum ButtonType {
        case buy, like
        public var title:String{
            switch self {
            case .buy: return "🛍"
            case .like: return "♥️"
            }
        }
    }
    
    // MARK: - Data
    open var diffContainer:DiffContainer?{
        didSet{
            guard
                let data = diffContainer?.diffData as? FruitData,
                let index = FruitData.Fruit.all.firstIndex(of: data.fruit)
                else {return}
            
            segment.selectedSegmentIndex = index
        }
    }
    
    // MARK: - UIs
    lazy var segment:UISegmentedControl = {
        let s = UISegmentedControl(items: FruitData.Fruit.all.map{$0.title})
        s.addTarget(self, action: #selector(fruitChange), for: UIControl.Event.valueChanged)
        return s
    }()
    
        lazy var buyButton: DBindable.Button = DJWBuilder.BButton(title: ButtonType.buy.title)
        .bgColor(.lightGray)
        .textColor(with: .white)
        .tint(.white)
        .bind({ sender in
            self.buyButtonTap(sender)
        })
        .buildAndAdd(on: contentView)
    
        lazy var likeButton: DBindable.Button = DJWBuilder.BButton(title: ButtonType.like.title)
    .bgColor(.yellow)
    .textColor(with: .white)
    .tint(.white)
    .bind({ sender in
        self.likeButtonTap(sender)
    })
    .buildAndAdd(on: contentView)
    
    // MARK: - init
    /// No need to call super
    open override func setupUI(){
        contentView.addSubview(segment)
    }
    
    /// No need to call super
    open override func setConstraints(){
        
        buyButton.snp.remakeConstraints { make in
            make.width.equalTo(60)
            make.height.equalTo(60)
            make.height.equalToSuperview()
            make.leading.equalToSuperview()
            make.top.equalToSuperview()
        }
        
        likeButton.snp.remakeConstraints { make in
            make.width.equalTo(60)
            make.height.equalToSuperview()
            make.leading.equalToSuperview().offset(70)
            make.top.equalToSuperview()
        }
        
        segment.snp.remakeConstraints { make in
            make.leading.equalTo(140)
            make.width.equalTo(200)
//            make.trailing.equalToSuperview()
            make.top.bottom.equalToSuperview()
        }
    }
    
    // MARK: - Actions
    func buyButtonTap(_ sender:UIButton){
        
        diffCellOrSectionDelegate?.action(
            cellOrSection: self,
            senderUI: sender,
            senderType: ButtonType.buy,
            event: .touchUpInside)
    }
    func likeButtonTap(_ sender:UIButton){
        
        diffCellOrSectionDelegate?.action(
            cellOrSection: self,
            senderUI: sender,
            senderType: ButtonType.like,
            event: .touchUpInside)
    }
    @objc func fruitChange(e:UIControl.Event){
        var data = (diffContainer?.diffData as? FruitData)
        data?.fruit = FruitData.Fruit.all[segment.selectedSegmentIndex]
        diffContainer?.diffData = data
        
        diffCellOrSectionDelegate?.action(
            cellOrSection: self,
            senderUI: segment,
            senderType: data?.fruit,
            event: .touchUpInside)
    }
}

// MARK: - Diff Data for OptionsCell
struct FruitData:Hashable{
    enum Fruit:Int{
        case apple, orange, kiwi
        
        var title:String{
            switch self{
            case .apple: return "🍎"
            case .orange: return "🍊"
            case .kiwi: return "🥝"
            }
        }
        
        static var all:[Fruit]{return [.apple, orange, .kiwi]}
    }
    
    var fruit:Fruit
    
    init(fruit:Fruit) {
        self.fruit = fruit
    }
    
    // MARK: - compare
    public static func == (lhs: FruitData, rhs: FruitData) -> Bool {
        return lhs.hashValue == rhs.hashValue
    }
    public func hash(into hasher: inout Hasher) {
        hasher.combine(fruit)
    }
}

/// Minimal setup with base classes
open class Example3VC:UIViewController{
    
    var tvc:BaseDiffTVC?
    var tvm:BaseDiffTVM?
    
    
    open override func viewDidLoad() {
        super.viewDidLoad()
        setupTVC()
        setData()
        
    }
    
    func setupTVC(){
        tvc = BaseDiffTVC(style: .plain)
        tvm = BaseDiffTVM()
        tvc?.viewModel = tvm
        tvm?.baseTVMDelegate = self
        
        guard let tvc = tvc else {return}
        
        _ = UITableViewControllerBuilder(tvc: tvc)
            .addTVC(on: self)
            .addV(on: view)
            .snapOnSuperView(inset: 24)
            .register(cell: FruitCell.self, with: FruitCell().reuseID)
    }
    
    func setData(){
        let s1 = BaseDiffData(title: "Fruit Section")
        let d1 = FruitData(fruit: .apple)
        let d2 = FruitData(fruit: .orange)
        let d3 = FruitData(fruit: .kiwi)
        
        
        var section1 = DiffContainer(diffData: s1, reuseID: BaseDiffHeader().reuseID )
        var item1 = DiffContainer(diffData: d1, reuseID: FruitCell().reuseID)
        item1.isSelectable = false
        section1.items = [
            item1,
            DiffContainer(diffData: d2, reuseID: FruitCell().reuseID),
            DiffContainer(diffData: d3, reuseID: FruitCell().reuseID)
        ]
        
        
        let s2 = BaseDiffData(title: "Basket Section")
        let section2 = DiffContainer(diffData: s2, reuseID: BaseDiffHeader().reuseID )
        
        tvm?.sections.value = [section1, section2]
    }
    func updateData(){
        guard let sections  = tvm?.sections,
            var section = sections.value.first
            else {return}
        
        let item = section.items.remove(at: 0)
        section.items.append(item)
        
        tvm?.sections.value = [section,section]
    }
}
extension Example3VC:BaseDiffTVMDelegate{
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
//        ******************
//        ⚠️ Implement willSelect:
//        section: \(section)
//        item:\(item)
//        indexPath:\(indexPath)
//
//        \(#function) in \(description)")
//        ******************
//
//        """)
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
        
        guard
            let tvc = tvc,
            let tvm = tvm,
            let ip = indexPath
            else {return}
        
        // change tvc section data with segment action
        if let _ = senderUI as? UISegmentedControl {
            var fruitData = tvm.sections.value[ip.section].items[ip.item].diffData as? FruitData
            let newData = cellOrSection.diffContainer?.diffData as? FruitData
            fruitData = newData
            
            //tvc.sections[ip.section].items[ip.item].diffData = fruitData
            
            tvm.sections.value[ip.section].items[ip.item].diffData = fruitData
        }
        
        // add with buy button
        if let buttonType = senderType as? FruitCell.ButtonType,
            buttonType == .buy,
            let newItem = cellOrSection.diffContainer{
            
            let sections = tvm.sections
            
            //add data in basket
            sections.value[1].items.append(newItem)
            
            //tvc.update(sections: sections)
            tvm.sections.value = sections.value
        }
        
        // remove
        if let buttonType = senderType as? FruitCell.ButtonType,
            buttonType == .like{
            
            var sections = tvm.sections
            //let newData = newItem.diffData as? FruitData
            
            //add data in basket
            sections.value[ip.section].items.remove(at: ip.item)
            
//            tvc.update(sections: sections)
            tvm.sections.value = sections.value
            
        }
        
        
        
        
    }
    
    
}
