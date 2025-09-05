//
//  GoalsListView.swift
//  Goal Planner
//
//  Created by Sreesh Srinivasan on 12/21/22.
//

import SwiftUI

struct GoalsListView: View {
    var body: some View {
        VStack {
            HStack {
                Spacer()
                    .frame(width: 20.0)
                
                
                
                NavigationView {
                        NavigationLink {
                            ContentView()
                                .fullScreenCover(isPresented: .constant(true))
                                {
                                ContentView()
                                }
                                    
                        } label: {
                            Text("< Menu")
                        }
                }
                .frame(height: 15.0)
                
                
                
                
                
                Spacer()
                Text("My Journal")
                    .font(.title)
                    .frame(width: 200.0, height: 50.0)
                Spacer()
                    .frame(width: 30.0)
                
                NavigationView {
                        NavigationLink {
                            JournalView(curDate: "New Journal", curDescription: "My Notes")
                                .fullScreenCover(isPresented: .constant(true))
                                {
                                JournalView(curDate: "New Journal", curDescription: "My Notes")
                                }
                                    
                        } label: {
                            Text("+")
                        }
                }
                .frame(height: 15.0)
            }
            NavigationView {
                List {
                    ForEach(journalDates, id: \.self) { data in
                        NavigationLink {
                            JournalView(curDate: data, curDescription: UserDefaults.standard.object(forKey: data) as! String)
                                .fullScreenCover(isPresented: .constant(true))
                            {
                                JournalView(curDate: data, curDescription: UserDefaults.standard.object(forKey: data) as! String)
                            
                            }
                        } label: {
                            GoalsRow(date:data,description:UserDefaults.standard.object(forKey: data) as! String)
                        }
                    }
                    
                }
            }
            
            

        }

    }
}

struct GoalsListView_Previews: PreviewProvider {
    static var previews: some View {
        GoalsListView()
    }
}
