//
//  GoalsMainView.swift
//  Goal Planner
//
//  Created by Sreesh Srinivasan on 12/30/22.
//

import SwiftUI
struct DismissingView3: View {
    @Binding var isPresented: Bool
    

    var body: some View {
        Button("Menu") {
            isPresented = false
        }
    }
}

struct GoalsMainView: View {
    @Environment(\.presentationMode) var presentation
    @Environment(\.dismiss) var dismiss
    @State var goalData = getTempArr2()
    @State var isGoalDetailPresented:Bool = false
    @State private var detailIndex: [String]? = []
    @State var goalUpdateExists = false
    
    func updateGoalsData() {
        // Fetch updated data from database
        let updatedData = getTempArr2()
        self.goalData = updatedData
        // Update state variable with updated data
    }
    
    var body: some View {
        VStack {
            HStack {
                Spacer()
                
                
                
                Button("Menu") {
                    dismiss()
                }
                .frame(height: 15.0)
                
                Spacer()
                Text("Goals")
                    .font(.title)
                    .frame(width: 200.0, height: 50.0)
                Spacer()
                    .frame(width: 30.0)
                
                Button("New") {
                    isGoalDetailPresented = true
                }
                .sheet(isPresented: $isGoalDetailPresented) {
                    GoalDetailView(getName: "New Goal", getIndex: 0, getInfo: "About Your Goal", getDates: "Any Deadlines or Dates you want to meet?", updateGoalData: updateGoalsData, goalUpdateExists: $goalUpdateExists)
                }
                Spacer()
            }
            if #available(iOS 16.0, *) {
                ScrollView {
                    VStack {
                        ForEach(goalData, id: \.id) { pair in
                            if pair.count == 4{
                                ZStack {
                                    ColorSquare(color: .black)
                                    Button(pair[0]) {
                                        if pair.count == 4 {
                                            detailIndex = [pair[0],pair[1],pair[2],pair[3]]
                                        }
                                    }
                                    .foregroundColor(.white)
                                    
                                }
                            }
                        }
                        .sheet(item: $detailIndex) { pair in
                            if pair.count == 4{
                                GoalDetailView(getName: pair[0], getIndex: Int(pair[1]) ?? 0, getInfo: pair[2], getDates: pair[3], updateGoalData: updateGoalsData, goalUpdateExists: $goalUpdateExists,new:false)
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
                .frame(height: 600)
                Spacer()
                
                
                
                
                
            } else {
                // Fallback on earlier versions
            }
        }
        .onAppear {
            if self.goalUpdateExists {
                self.updateGoalsData()
                self.goalUpdateExists = false
            }
        }
        

    }
}

struct GoalsMainView_Previews: PreviewProvider {
    static var previews: some View {
        GoalsMainView()
    }
}

