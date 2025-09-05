//
//  JournalView2.swift
//  Goal Planner
//
//  Created by Sreesh Srinivasan on 12/28/22.
//

import SwiftUI

struct JournalView2: View {
    @State var data: [String]
    var updateJournalData: () -> Void
    @Binding var journalUpdateExists: Bool
    @State var new = true
    @State var notes = ""
    @State var date = ""
    
    @Environment(\.dismiss) var dismiss
    var body: some View {
        let curDate: String = data[0]
        let curDescription: String = data[1]
        VStack {
            Spacer()
                .frame(height:5.0)
            HStack {
                RoundedRectangle(cornerRadius: 50.0)
                    .frame(width:50.0,height:7.0)
                    .foregroundColor(.gray)
                    
            }
            Spacer()
                .frame(height:40.0)
            HStack {
                Button("< Back") {
                    dismiss()
                    if date != "" || notes != "" {
                        saveJournalData(toSave: [date,notes])
                        journalUpdateExists = true
                    }
                    if !new {
                        removeJournalData(toRemove: [curDate,curDescription])
                        new = true
                    }
                    updateJournalData()

                }
                Spacer()
                    .frame(width: 300.0)
            }
            
            Spacer()
                .frame(height: 40.0)

            TextField(curDate, text: $date)
                .frame(width: 350.0)
                .textFieldStyle(.roundedBorder)
                .font(/*@START_MENU_TOKEN@*/.title/*@END_MENU_TOKEN@*/)
                .onAppear {
                    if curDate != "Title" {
                        date = curDate // set initial value of notes field to saved value
                    }
                }
                .lineLimit(nil)
                .frame(width: 100.0, height: 10.0)
                .padding()
            if #available(iOS 16.0, *) {
                TextField(curDescription, text: $notes, axis: .vertical)
                    .frame(width: 350.0)
                    .textFieldStyle(.roundedBorder)
                    .onAppear {
                        if curDescription != "Write Something..." {
                            notes = curDescription // set initial value of notes field to saved value
                        }
                    }
                    .lineLimit(nil)
            } else {
                TextField("My Notes (Unfortunately your IOS Version is not the latest version. Text will be displayed on a single line", text: $notes)
                    .textFieldStyle(.roundedBorder)
                    .lineLimit(nil)
            }
            Spacer()

        }


        
    }
}

/*
struct JournalView2_Previews: PreviewProvider {
    static var previews: some View {     JournalView2(data:["Test","Test"])
    }
}
 */
 
