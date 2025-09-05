//
//  goalInitializer.swift
//  Goal Planner
//
//  Created by Sreesh Srinivasan on 1/2/23.
//

import Foundation

struct GoalsData: Hashable, Codable {
    var title: String
    var description: String
    var notes: String
}

var goalDataArr: [[String]] = []

func removeNewGoalData(toRemove: [String]) {
    var file: URL
    if let documentDirectory = FileManager.default.urls(for: .documentDirectory,
                                                        in: .userDomainMask).first {
        file = documentDirectory.appendingPathComponent("goalsData.json")
        do {
            if let index = goalDataArr.firstIndex(where: {$0 == toRemove}) {
                goalDataArr.remove(at: index)
            }
            var dataAsStrings: [String] = []
            for data in goalDataArr {
                let stringRepresentation = data.joined(separator: "-")
                dataAsStrings.append(stringRepresentation)
            }
            let stringRepresentation = dataAsStrings.joined(separator: ",")
            try stringRepresentation.write(to: file,
                                 atomically: true,
                                 encoding: .utf8)

        } catch {
            print("Error writing to JSON file: \(error)")
        }
    }
    else {
        print("documentDirectory Not Found")
    }
}

func saveGoalData(toSave: [String]) {
    var file: URL
    if let documentDirectory = FileManager.default.urls(for: .documentDirectory,
                                                        in: .userDomainMask).first {
        file = documentDirectory.appendingPathComponent("goalsData.json")
        do {
            if !goalDataArr.contains(toSave) {
                goalDataArr.append(toSave)
            }
            var dataAsStrings: [String] = []
            for data in goalDataArr {
                let stringRepresentation = data.joined(separator: "-")
                dataAsStrings.append(stringRepresentation)
            }
            let stringRepresentation = dataAsStrings.joined(separator: ",")
            try stringRepresentation.write(to: file,
                                 atomically: true,
                                 encoding: .utf8)

        } catch {
            print("Error writing to JSON file: \(error)")
        }
    }
    else {
        print("documentDirectory Not Found")
    }
}

func loadGoalData(filename: String) ->  [[String]]{
    let data: String
    
    let documentDirectory = FileManager.default.urls(for: .documentDirectory,
                                                        in: .userDomainMask).first!
    
    let file = documentDirectory.appendingPathComponent("goalsData.json")

    do {
        data = try String(contentsOf: file)
    } catch {
        let w:String = ""
        do {
            try w.write(to: file,atomically: true,encoding: .utf8)
            data = ""
        }
        catch {
            fatalError("Could not write to test file")
        }
        
        
    }
    do {
        //let getJournalData:[[String]] = [["testKey","journalData"]]
        let getDataOne:[String] = data.components(separatedBy: ",")
        
        var getDataTwo:[[String]] = []
        for d in getDataOne {
            let x = String(d.filter { !"\r\n\n\t\r".contains($0) })
            let split = x.components(separatedBy: "-")
            if split.count >= 4 {
                getDataTwo.append(x.components(separatedBy: "-"))
            }
            
        }
        return getDataTwo
    }
}

func getTempArr2() ->[[String]] {
    var temp2:[[String]] = []
    goalDataArr = getGoalData()
    for data in goalDataArr {
        if !temp2.contains(data) {
            temp2.append([data[0],data[1],data[2],data[3]])
        }
    }
    return temp2
}

func getGoalData() -> [[String]] {
    if goalUpdateExists == false {
        return goalDataArr
    }
    else {
        goalUpdateExists = false
        return loadGoalData(filename:"goalData")
    }
}

var goalUpdateExists: Bool = true



