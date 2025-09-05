//
//  GoalDetailView.swift
//  Goal Planner
//
//  Created by Sreesh Srinivasan on 1/5/23.
//

import SwiftUI

struct GoalDetailView: View {
    @Environment(\.dismiss) var dismiss
    
    var getName: String
    var getIndex: Int
    var getInfo: String
    var getDates: String
    
    var updateGoalData: () -> Void
    @Binding var goalUpdateExists: Bool
    @State var name : String = ""
    
    var options = ["Select Goal Timing","Long Term","Short Term"]
    @State var selectedIndex: Int = 0
    
    @State var goalInfo:String = ""
    @State var reminders:String = ""
    @State var new: Bool = false

    
    var body: some View {
            
            ScrollView {
                Spacer()
                HStack {
                    Button("Back") {
                        dismiss()
                        if name != "" || goalInfo != "" || reminders != "" {
                            var _  = saveGoalData(toSave: [name,String(selectedIndex),goalInfo,reminders])
                            goalUpdateExists = true
                            
                        }
                        if !new {
                            removeNewGoalData(toRemove: [getName,String(getIndex),getInfo,getDates])
                            new = true
                        }
                        updateGoalData()
                    }
                
                                        
                    .frame(height: 15.0)
                    Spacer()
                        .frame(width: 300.0)
                    

                    
                }
            
            Spacer()
                .frame(height: 30.0)
            if #available(iOS 16.0, *) {
                TextField(getName, text: $name, axis: .vertical)
                    .frame(width: 350.0)
                    .textFieldStyle(.roundedBorder)
                    .onAppear {
                        if getName != "New Goal" {
                            name = getName // set initial value of notes field to saved value
                        }
                    }
                    .lineLimit(nil)
                
            } else {
                TextField("My Notes (Unfortunately your IOS Version is not the latest version. Text will be displayed on a single line", text: $name)
                    .textFieldStyle(.roundedBorder)
                    .lineLimit(nil)
            }
            
            if #available(iOS 16.0, *) {
                TextField(getInfo, text: $goalInfo, axis: .vertical)
                    .frame(width: 350.0)
                    .textFieldStyle(.roundedBorder)
                    .onAppear {
                        if getInfo != "About Your Goal" {
                            goalInfo = getInfo // set initial value of notes field to saved value
                        }
                    }
                    .lineLimit(nil)
                
            } else {
                TextField("My Notes (Unfortunately your IOS Version is not the latest version. Text will be displayed on a single line", text: $name)
                    .textFieldStyle(.roundedBorder)
                    .lineLimit(nil)
            }
            
            if #available(iOS 16.0, *) {
                TextField(getDates, text: $reminders, axis: .vertical)
                    .frame(width: 350.0)
                    .textFieldStyle(.roundedBorder)
                    .onAppear {
                        if getDates != "Any Deadlines or Dates you want to meet?" {
                            reminders = getDates // set initial value of notes field to saved value
                        }
                    }
                    .lineLimit(nil)
                
            } else {
                TextField("My Notes (Unfortunately your IOS Version is not the latest version. Text will be displayed on a single line", text: $name)
                    .textFieldStyle(.roundedBorder)
                    .lineLimit(nil)

            }
            
            
            HStack{
                Spacer()
                    .frame(width: 25.0)
                Picker(selection: $selectedIndex, label: Text("")) {
                    ForEach(0 ..< options.count) {index in
                        if index == 0{
                            Text(self.options[getIndex])
                        }
                        else {
                            if index == getIndex{
                                Text(self.options[0])
                            }
                            else{
                                Text(self.options[index])
                            }
                        }

                    }
                }
                Spacer()
            }
            Spacer()
            
        }
    }
}

/*
struct GoalDetailView_Previews: PreviewProvider {
    static var previews: some View {
        GoalDetailView(getName: "Title", getIndex: 0, getInfo: "About Your Goal", getDates: "Reminders or Deadlines")
    }
}
*/
