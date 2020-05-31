import XCTest
import DeepDiff
@testable import DJWDiffTVC

final class DJWDiffTVCTests: XCTestCase {
//    func testExample() {
//        // This is an example of a functional test case.
//        // Use XCTAssert and related functions to verify your tests produce the correct
//        // results.
//        XCTAssertEqual(DJWDiffTVC().text, "Hello, World!")
//    }

//    static var allTests = [
//        ("testExample", testExample),
//    ]
    
    
    func testDiffBasics(){
        let changes = diff(old: [1,2], new: [1,3])
        
        //XCTAssertEqual(d, d.changes[0].delete?.item, "a")
        
        XCTAssertEqual(changes[0].delete?.item, 2)
        XCTAssertEqual(changes[1].insert?.item, 3)
    }
    
    func testDiffItem(){
        let item1 = DiffItem(title: "ABC")
        let item2 = DiffItem(title: "DEF")
        
        let item3 = DiffItem(title: "123")
        let item4 = DiffItem(title: "456")
        
        let itemsA = [item1, item2]
        let itemsB = [item3, item4]
        
        let changes = diff(old: itemsA, new: itemsB)
        
        print("changes: \(changes)")
    }
}
