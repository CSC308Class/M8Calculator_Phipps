import UIKit

let arr = [1,2,3,4,5,6,7,8,9,10]

var result = arr.filter({(num: Int) -> Bool in
    return num.isMultiple(of: 2)
})
print(result)

result = arr.filter({(num) in
    return num.isMultiple(of: 2)
})
print(result)

result = arr.filter({
    return $0.isMultiple(of: 2)
})
print(result)

result = arr.filter({$0.isMultiple(of: 2)}) //implicit return, incline closure
print(result)

result = arr.filter{$0.isMultiple(of: 2)} //trailing closure
print(result)

let cast = ["Vivien", "Marion", "Kim", "Karl"]

var result2: [String] = []

for i in cast{
    if i.count <= 4 {result2.append(i)}
}

result2 = cast.filter({(name: String) -> Bool in
    return name.count <= 4
})

print(result2)

result2 = cast.filter({(name) in
    return name.count <= 4
})

print(result2)

result2 = cast.filter({
    return $0.count <= 4
})
print(result2)

result2 = cast.filter({$0.count <= 4})
print(result2)

result2 = cast.filter{$0.count <= 4}
print(result2)


//Task 2

var result3 = cast.contains(where: {(name: String) -> Bool in
    return name.hasPrefix("V")
})
print(result3)

result3 = cast.contains(where: {(name) in
    return name.hasPrefix("V")
})
print(result3)

result3 = cast.contains(where: {
    return $0.hasPrefix("V")
})
print(result3)

result3 = cast.contains(where:){ $0.hasPrefix("V")}
print(result3)

result3 = cast.contains{ $0.hasPrefix("V")}
print(result3)
