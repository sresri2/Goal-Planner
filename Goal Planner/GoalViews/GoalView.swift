//
//  GoalView.swift
//  Goal Planner
//
//  Created by Sreesh Srinivasan on 12/22/22.
//

import SwiftUI

struct GoalView: View {
    @State var info = ""
    @State var title = ""
    var body: some View {
        VStack {
            Spacer()
                .frame(height: 40.0)

            TextField("Goal", text: $title)
                .frame(width: 350.0)
                .textFieldStyle(.roundedBorder)
                .font(/*@START_MENU_TOKEN@*/.title/*@END_MENU_TOKEN@*/)
                
            Spacer()
                .frame(width: 100.0, height: 10.0)
            if #available(iOS 16.0, *) {
                TextField("Describe your goal...", text: $info, axis: .vertical)
                    .frame(width: 350.0)
                    .textFieldStyle(.roundedBorder)
            } else {
                TextField("My Notes (Unfortunately your IOS Version is not the latest version. Text will be displayed on a single line", text: $info)
                    .textFieldStyle(.roundedBorder)
            }
            Spacer()
        }
    }
}

struct GoalView_Previews: PreviewProvider {
    static var previews: some View {
        GoalView()
    }
}
