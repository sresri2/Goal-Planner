//
//  InitializerCoreData.swift
//  Goal Planner
//
//  Created by Sreesh Srinivasan on 12/28/22.
//

import Foundation

/*
var journalDataSaved:[[String]] = []
var JSONDataJournals = try! JSONEncoder().encode(journalDataSaved)
var getJournalData = try! JSONDecoder().decode([[String]].self, from: JSONDataJournals)



func saveJournalData(toSave: String, key: String) -> String {
    if !journalDataSaved.contains([key,toSave]) {
        journalDataSaved.append([key,toSave])
    }
    var JSONDataJournals = try! JSONEncoder().encode(journalDataSaved)
    return "test"
}
*/
func getTempArr() ->[[String]] {
    var temp:[[String]] = []
    journalDataSaved = getJournalData()
    for data in journalDataSaved {
        if !temp.contains(data) {
            temp.append([data[0],data[1]])
        }
    }
    return temp
}

func getJournalData() -> [[String]] {
    if journalUpdateExists == false {
        return journalDataSaved
    }
    else {
        journalUpdateExists = false
        return load(filename:"journalData")
    }
}

func removeJournalData(toRemove:[String]) -> Void {    
    var file: URL
    if let documentDirectory = FileManager.default.urls(for: .documentDirectory,
                                                        in: .userDomainMask).first {
        file = documentDirectory.appendingPathComponent("journalData.json")
        do {
            if let index = journalDataSaved.firstIndex(where: {$0 == toRemove }) {
                journalDataSaved.remove(at: index)
            }
            var dataAsStrings: [String] = []
            for data in journalDataSaved {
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

var journalDataSaved:[[String]] = []

func load(filename: String) ->  [[String]]{
    var data: String
    
    let documentDirectory = FileManager.default.urls(for: .documentDirectory,
                                                        in: .userDomainMask).first!
    
    let file = documentDirectory.appendingPathComponent("journalData.json")

    do {
        
        data = try String(contentsOf: file)
    } catch {
        let w:String = ""
        do {
            try w.write(to: file,atomically: true,encoding: .utf8)
            data = ""
        }
        catch {
            fatalError("COuld not write to test file")
        }
        
        
    }
    do {
        //let getJournalData:[[String]] = [["testKey","journalData"]]
        let getDataOne:[String] = data.components(separatedBy: ",")
        
        var getDataTwo:[[String]] = []
        for d in getDataOne {
            let x = String(d.filter { !"\r\n\n\t\r".contains($0) })
            let split = x.components(separatedBy: "-")
            if split.count >= 2 {
                getDataTwo.append(x.components(separatedBy: "-"))
            }
        }
        return getDataTwo
    }
}

func saveJournalData(toSave: [String]) {
    var file: URL
    if let documentDirectory = FileManager.default.urls(for: .documentDirectory,
                                                        in: .userDomainMask).first {
        file = documentDirectory.appendingPathComponent("journalData.json")
        do {
            if !journalDataSaved.contains(toSave) {
                journalDataSaved.append(toSave)
            }
            var dataAsStrings: [String] = []
            for data in journalDataSaved {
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

var journalUpdateExists: Bool = true
