import XCTest
import DeepDiff
@testable import DJWDiffTVC

final class DJWDiffTVCTests: XCTestCase {

    
    func testDiffBasics(){
        let changes = diff(old: [1,2], new: [1,3])
        
        //XCTAssertEqual(d, d.changes[0].delete?.item, "a")
        
        XCTAssertEqual(changes[0].delete?.item, 2)
        XCTAssertEqual(changes[1].insert?.item, 3)
    }
    
    func testDiffItem(){
//        let item1 = DiffDataP()
//            item1.reuseID = "ABC"
//        
//        let item2 = DiffDataP()
//            item2.reuseID = "DEF"
//        
//        let item3 = DiffDataP()
//            item3.reuseID = "123"
//        
//        let item4 = DiffDataP()
//            item4.reuseID = "456"
//        
//        let itemsA = [item1, item2]
//        let itemsB = [item3, item4]
//        
//        let changes = diff(old: itemsA, new: itemsB)
//        
//        print("changes: \(changes)")
    }
}
