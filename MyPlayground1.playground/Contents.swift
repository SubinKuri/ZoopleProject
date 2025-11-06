import UIKit
//a string assigned
//var greeting = 66
//
////print(greeting)
//
//let value1: Int = 10
//
//
//let value2 = 30
//
//let sum = value1 + value2

//print(sum)

//let sum2 = value1 % value2

//let age = 20
//
//if age >= 18 {}
//if age <= 18 {}
//if age == 18 {}
//    
//} else if {
//    
//} else if {
//    
//}else{
//
//}
//
//
//
//if age != 18 {
//    hjdbchd
//} else {
//    cdjkcnjdsk
//}
//
//
//
//if condition {
//    
//}else if {
//}else
//

//
//func addTwoNumbers(_ num1: Int, _ num2: Int) -> Int{
//
//    let answer = num1 + num2
//    return answer
//}
//
//addTwoNumbers(10, 20)
//
//
//func subtractTwoNumbers(_ num1: Int, _ num2: Int) -> Int{
//
//    let answer = num1 - num2
//    return answer
//}
//
//subtractTwoNumbers(30, 20)
//
//
//
//let age = 80
//
//if age >= 18 && age <= 60{
//    print("you are an adult")
//}else if age > 60{
//    print("you are a senior citizen")
//}else {
//    print("you are not yet an adult")
//}
//
//
////if age >= 18 {
////    print("you are an adult")
////    if age >= 60 {
////        print("you are a senior citizen")
////    }esle
////}
//
//
//if age >= 18 && age <= 60 || age > 90 && age < 100 {
//    
//}
//
//let premiumUser = true
//
//if premiumUser{
//    print("you are a premium user")
//}else {
//    print("you are a not apremium user")
//}
//
//
////var i = 0
////for i in start...end {print(i)}
////
//var array = [1,2,3,4]
////
////for i in array {
////    print(i)
////}
//print()
//
//var name = "adarsh"
//print(name)
//name.uppercased()
//array.count
//let start = 0
//let end = array.count - 1
//class Solution {
//    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
//        let num=nums
//        let tar=target
//        let conut=num.count-1
//      
//        for i in 0...conut{
//            for j in i+1...conut{
//                if  num[i]+num[j]==tar{
//               return[i,j]
//                }
//            }
//            
//        }
//   return[]
//    }
//}
//let mySolution=Solution()
//
//let ans=mySolution.twoSum([19,67,90,90],180)
//print(ans)

//
//
//var num1 = 20
//var num3 = String(num1)
//var sum2 = num3 + num1



//class Solution {
//    func twoSum(_ num: [Int], _ tar: Int) -> [Int] {
//        
//        let num=num
//        let tar=tar
//        let count=num.count-2
//        for i in 0...count{
//            for j in i+2...count{
//                
//                if num[i]+num[j]==tar{
//                    return [i,j]
//                }
//            }
//        }
//        return[]
//        
//    }
//}
//let mySolution=Solution()
//let ans=mySolution.twoSum([2,3,5,6,10],11)
//print(ans)
//let num=[2,3,5,6,10]
//let tar=11
//let conut=num.count-1
//for i in 0..<conut{
////    print(i)
//    for j in i+1..<conut{
//        print("\(i),\(j)")
//        if num[i]+num[j]==tar{
////            print("op \(i),\(j)")
//        }
//    }
//}
//let ans=num[2]+num[3]
//if ans==tar{
//    print("2,3")
//}
//let l1=[2,4,3]
//let l2=[5,6,4]
//var newL1=0
//var newL2=0
//var sumLi:[Int]=[]
//let l1Count=l1.count-1
//let l2Count=l2.count-1
//var j=l2Count
//var i=l1Count
//
//while(0<=i){
//    print(i)
//    newL1=newL1*10+l1[i]
//  print(newL1)
//    i=i-1
//    
//}
//print(newL1)
//
//while(0<=j){
//    newL2=newL2*10+l2[j]
//    j=j-1
//}
//print(newL2)
//var sum1 = newL1+newL2
//print(sum1)
//while (sum1>0){
//    var digi=sum1%10
//    sumLi.append(digi)
//    sum1=sum1/10
//    print(sumLi)
//}
//342
//2
//42
//342
//2
//4*10+2
//3*100+42
//let num = 10
//if (num > 0){
//    print("positive number")
//}
//let num = 10
//if (num > 0){
//    print("the number is positive number")
//}
//else{
//    print("the number is negative number")
//}
//print("this statement is executed.")
// program to find the day of the week

//let dayOfWeek:Int = readLine()
//
//switch dayOfWeek {
//  case 1:
//    print("Sunday")
//        
//  case 2:
//    print("Monday")
//        
//  case 3:
//    print("Tuesday")
//        
//  case 4:
//    print("Wednesday")
//        
//  case 5:
//    print("Thursday")
//        
//  case 6:
//    print("Friday")
//        
//  case 7:
//    print("Saturday")
//        
//  default:
//    print("Invalid day")
//}

// access items of an array
//

//var num = 1...100
//for i in 1...100{
//    print(i)
//}
//for i in 1...5{//    if i == 4 {
//        break
//    }
//       
//        print(i)
//}
//func sumli(_ l1:[Int])->Int{
//    let li=l1
//    var sum=0
//   var conutOfIndex=li.count-1
//    while(conutOfIndex>=0){
//        sum=sum*10+li[conutOfIndex]
//        conutOfIndex-=1
//    }
//    return sum
//}
//func toList(_ num:Int)->[Int]{
//    var array:[Int]=[]
//    var num=num
//    while (num>0){
//       var digi=num%10
//        array.append(digi)
//        num=num/10
//        
//    }
//    return array
//}
//let list1=sumli([2,4,3])
//let list2=sumli([5,6,4])
//let sum=list1+list2
//let totalList=toList(sum)
//print(totalList)
//

//for i in 1...10 {
//    if i == 8
//       
//    {
//      break
//    }
//    print(i)
//}
