//
//  JournalView.swift
//  Goal Planner
//
//  Created by Sreesh Srinivasan on 12/15/22.
//

import SwiftUI

struct JournalView: View {
    var curDate : String
    var curDescription : String
    
    @State var notes = ""
    @State var date = ""
    var body: some View {
        VStack {
            HStack {
                NavigationView {
                        NavigationLink {
                            GoalsListView()
                                .fullScreenCover(isPresented: .constant(true))
                                {
                                GoalsListView()
                                        .onTapGesture {
                                            if !journalDates.contains(date) {
                                                let _ = journalDates.append(date)
                                            }
                                            var _  = saveStr(toSave: notes, key: date)
                                            
                                        }
                                }
                                    
                        } label: {
                            Text("< Back")
                        }
                }
                .frame(height: 15.0)
                Spacer()
                    .frame(width: 300.0)

                
            }
            
            Spacer()
                .frame(height: 40.0)

            TextField(curDate, text: $date)
                .frame(width: 350.0)
                .textFieldStyle(.roundedBorder)
                .font(/*@START_MENU_TOKEN@*/.title/*@END_MENU_TOKEN@*/)
                
            Spacer()
                .frame(width: 100.0, height: 10.0)
            if #available(iOS 16.0, *) {
                TextField(curDescription, text: $notes, axis: .vertical)
                    .frame(width: 350.0)
                    .textFieldStyle(.roundedBorder)
            } else {
                TextField("My Notes (Unfortunately your IOS Version is not the latest version. Text will be displayed on a single line", text: $notes)
                    .textFieldStyle(.roundedBorder)
            }
            Spacer()

        }
        

    }
}

struct JournalView_Previews: PreviewProvider {
    static var previews: some View {
        JournalView(curDate: "Journal Title", curDescription: "My Notes")
    }
}
