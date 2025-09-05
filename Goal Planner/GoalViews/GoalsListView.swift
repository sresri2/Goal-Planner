//
//  GoalsListView.swift
//  Goal Planner
//
//  Created by Sreesh Srinivasan on 12/22/22.
//

import SwiftUI

struct GoalListView: View {
    @State private var detailIndex: [String]? = []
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
                Text("Goals")
                    .font(.title)
                    .frame(width: 200.0, height: 50.0)
                Spacer()
                    .frame(width: 107.0)
            }
            let temp = getTempArr2()
            if #available(iOS 16.0, *) {
                NavigationStack {
                    ScrollView {
                        ForEach(temp,id: \.id) { pair in
                            if pair.count == 4 {
                                Button(pair[0]) {
                                    detailIndex = [pair[0],pair[1],pair[2],pair[3]]
                                }
                            }
                            Divider()
                        }
                        .sheet(item: $detailIndex) { pair in
                            if pair.count == 2{
                                GoalView()
                            }
                            else {
                                HStack {
                                    RoundedRectangle(cornerRadius: 50.0)
                                        .frame(width:50.0,height:7.0)
                                        .foregroundColor(.gray)
                                        
                                }
                                .padding()
                                Spacer()
                                Text("Your Goals").font(.largeTitle)
                                Text("Swipe down to continue")
                                Spacer().frame(height: 425.0)
                            }
                        }
                    }
                }
                
                
                
                
            } else {
                // Fallback on earlier versions
            }
            
            
            

        }

    }
}

struct GoalListView_Previews: PreviewProvider {
    static var previews: some View {
        GoalListView()
    }
}
