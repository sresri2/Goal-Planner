//
//  MyGoalsView.swift
//  Goal Planner
//
//  Created by Sreesh Srinivasan on 12/14/22.
//

import SwiftUI




struct GoalsRow: View {
    var date : String
    var description : String
    var body: some View {
        
        if UserDefaults.standard.object(forKey: "journalData") == nil {
            var _ = saveArr(toSave: journalDates, key: date)
        }
        var _ = saveStr(toSave: description, key: date)
        HStack {
            Text(date)
        }
    }
}

struct MyGoalsView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            GoalsRow(date:"test", description: "HELLO HELLO HELLO")
        }
        .previewLayout(.fixed(width: 300, height: 70))
       
    }
}
