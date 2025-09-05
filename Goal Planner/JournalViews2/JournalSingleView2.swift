//
//  TestingSavivng.swift
//  Goal Planner
//
//  Created by Sreesh Srinivasan on 12/28/22.
//

import SwiftUI


struct GoalsRow2: View {
    var date : String
    var description : String
    var body: some View {
        
        var _ = saveJournalData(toSave: [date,description])
        HStack {
            Text(date)
        }
    }
}

struct MyGoalsView_Previews2: PreviewProvider {
    static var previews: some View {
        Group {
            GoalsRow2(date:"test", description: "HELLO HELLO HELLO")
        }
        .previewLayout(.fixed(width: 300, height: 70))
       
    }
}
