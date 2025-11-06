import UIKit

var greeting = "Hello, playground"
//MARK: For Loop(Entry control Loop)
//for i in 1...10 {
//        print(i)
//}


//MARK: while Loop(Entry control Loop)
//var count=3
//while(count>=0){
//    print (count)
//    count-=1
//}



//MARK: REPEAT while Loop(Exit control Loop)
//var num=1
//repeat{
//    print(num)
//    num+=1
//}while num<=10


//MARK: QUS 1
//1 to 50 even number
//var i = 1
//while i<=50{
//    if(i%2==0){
//        print(i)
//    }
//    i+=1
//}


//
//var capital=["Example":"example"]
//
//struct Car{
//    let name : String?
//    var color : String?
//    init(name:String?, color:String?){
//        self.name = name
//        self.color = color
//    }
//}
//let myCar=Car(name:"BMW", color:"Red")
//var newCar = myCar
//
//print(myCar)
//print(newCar)
//newCar.color = "Blue"
//print(myCar)
//print(newCar)
//class Car2{
//    let name:String?
//    var color:String?
//    init(name:String?,color:String?){
//        self.name=name
//        self.color=color
//    }
//    
//}
//
//let myCar=Car2(name: "bmw", color: "red")
//var newCar=myCar
//print(myCar)
//newCar.color="blue"
//print (myCar.name)
//print(myCar.color)


//THREE ROTATIONS WERE MAD


//A = [3, 8, 9, 7, 6]
//K = 3

//func solution (A: [Int], K:Int) -> [Int] {
//    return [Int]()
//}
//
//solution(A: [3, 8, 9, 7, 6] , K: 3)

public func solution(_ A: [String], _ B: [String], _ P: String) -> String {
    var result = [String]()
    
    for i in 0..<B.count {
        if B[i].contains(P) {
            result.append(A[i])
        }
    }

    if result.isEmpty {
        return "NO CONTACT"
    } else {
        return result.sorted()[0]
    }
}
//public func solution(_ A : [String], _B : [String], _p : String) -> String {
//    var result = [String]()
//    for i in 0..<B.count{
//
//    }
//}
