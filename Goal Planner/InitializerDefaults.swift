//
//  StoredDates.swift
//  Goal Planner
//
//  Created by Sreesh Srinivasan on 12/23/22.
//
import Foundation
import SwiftUI
import CoreLocation

var journalDates : Array<String> = []


func saveStr(toSave: String, key: String) -> String {
    let userDefaults = UserDefaults.standard
    userDefaults.set(toSave,forKey: key)
    return "test"
}

func saveArr(toSave: Array<String>, key: String) -> String {
    let userDefaults = UserDefaults.standard
    userDefaults.set(toSave,forKey: key)
    return "test"
}

func loadStr(key: String) -> String {
    let userDefaults = UserDefaults.standard
    let t : String = userDefaults.string(forKey: key)!
    return t
}

func loadSArr(key: String) -> Array<String> {
    let userDefaults = UserDefaults.standard
    let t : Array<String> = userDefaults.stringArray(forKey: key)!
    return t
}


func saveStrWithoutRet(toSave: String, key: String) -> Void {
    let userDefaults = UserDefaults.standard
    userDefaults.set(toSave,forKey: key)
    return ()
}


