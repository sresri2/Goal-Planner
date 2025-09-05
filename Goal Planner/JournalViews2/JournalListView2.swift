//
//  JournalListView2.swift
//  Goal Planner
//
//  Created by Sreesh Srinivasan on 12/28/22.
//

import SwiftUI
struct DismissingView2: View {
    @Binding var isPresented: Bool
    
    var body: some View {
        Button("Menu") {
            isPresented = false
        }
    }
}
extension [String]:Identifiable{
    public var id: Self {self}
}


struct JournalListView2: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.presentationMode) var presentation
    @State var journalData = getTempArr()
    @State var isJournalDetailPresented: Bool = false
    @State var detailIndex: [String]? = []
    @State var def = ["Title","Write Something..."]
    @State var journalUpdateExists = false
    
    func updateJournalData() {
        // Fetch updated data from database
        let updatedData = getTempArr()
        self.journalData = updatedData
        // Update state variable with updated data
    }
    
    var body: some View {

        VStack {
            HStack {
                Button("Menu") {
                    dismiss()
                }

                Spacer()
                    .frame(width: 25.0)
                Text("My Journal")
                    .font(.title)
                    .frame(width: 200.0, height: 50.0)
                Spacer()
                    .frame(width: 30.0)

                Button("+") {
                    isJournalDetailPresented = true
                }
                .sheet(isPresented: $isJournalDetailPresented) {
                    JournalView2(data: def, updateJournalData:updateJournalData,journalUpdateExists: $journalUpdateExists,new: true)
                }
                

            }
            
            if #available(iOS 16.0, *) {
                List {
                    ForEach(self.journalData,id: \.id) { pair in
                        if pair.count == 2 {
                            Button(pair[0]) {
                                detailIndex = [pair[0],pair[1]]
                            }
                            .foregroundColor(.gray)
                        }
                    }
                    .sheet(item: $detailIndex) { pair in
                        if pair.count == 2{
                            JournalView2(data:[pair[0],pair[1]],updateJournalData: updateJournalData,journalUpdateExists: $journalUpdateExists,new: false)
                        }
                        else {
                            HStack {
                                RoundedRectangle(cornerRadius: 50.0)
                                    .frame(width:50.0,height:7.0)
                                    .foregroundColor(.gray)
                                    
                            }
                            .padding()
                            Spacer()
                            Text("Welcome to Your Journal").font(.largeTitle)
                            Text("Swipe down to continue")
                            Spacer().frame(height: 425.0)
                        }
                    }
                }
                
                
                
                
                
            } else {
                // Fallback on earlier versions
            }
            
        }
        .onAppear {
            if self.journalUpdateExists {
                self.updateJournalData()
                self.journalUpdateExists = false
            }
        }

    }

    
}


struct JournalListView2_Previews: PreviewProvider {
    static var previews: some View {
        JournalListView2()
    }
}

