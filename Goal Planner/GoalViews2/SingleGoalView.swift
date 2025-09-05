//
//  GoalsSingleView.swift
//  Goal Planner
//
//  Created by Sreesh Srinivasan on 12/30/22.
//

import SwiftUI
struct ColorSquare: View {
    let color: Color
    
    var body: some View {
        RoundedRectangle(cornerRadius: 20.0)
            .frame(width: 225.0, height: 150.0)
            .foregroundColor(color)
            
    }
}
/*
 struct SingleGoalView: View {
 var left: String = ""
 var right: String = ""
 var lIndex: Int = 0
 var rIndex: Int = 0
 @Environment(\.presentationMode) var presentation
 var body: some View {
 if #available(iOS 16.0, *) {
 HStack {
 ZStack {
 ColorSquare(color: .gray)
 NavigationLink {
 GoalDetailView(getName: goalDataArr[lIndex][0], getIndex: Int(goalDataArr[lIndex][1]) ?? 0, getInfo: goalDataArr[lIndex][2], getDates: goalDataArr[lIndex][3])
 .fullScreenCover(isPresented: .constant(true))
 {
 GoalDetailView(getName: goalDataArr[lIndex][0], getIndex: Int(goalDataArr[lIndex][1]) ?? 0, getInfo: goalDataArr[lIndex][2], getDates: goalDataArr[lIndex][3])
 .onTapGesture {
 self.presentation.wrappedValue.dismiss()
 }
 
 }
 } label: {
 Text(goalDataArr[lIndex][0])
 .foregroundColor(.black)
 
 }
 }
 Spacer()
 .frame(width: 10.0)
 }
 } else {
 // Fallback on earlier versions
 }
 }
 }
 
 struct SingleGoalView_Previews: PreviewProvider {
 static var previews: some View {
 SingleGoalView(left:"Goal",right:"Goal",lIndex: 0,rIndex: 0)
 }
 }
 */
