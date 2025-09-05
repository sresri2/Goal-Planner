//
//  ContentView.swift
//  Goal Planner
//
//  Created by Sreesh Srinivasan on 12/14/22.
//

import SwiftUI
struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(5)
            .foregroundColor(configuration.isPressed ? Color.red.opacity(0.5) : .black)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(configuration.isPressed ? Color.red.opacity(0.5) : .gray, lineWidth: 1.5)
            )
     }
}

struct ContentView: View {
    @Environment(\.presentationMode) var presentation
    @State var isJournalPresent: Bool = false
    @State var isGoalsPresent:Bool = false
    var body: some View {
        VStack {
            Spacer()
                .frame(height: 500.0)
            Text("Goal Master")
                .font(Font.custom("TitleFont", size: 70.0))
                .foregroundColor(.white)
            Spacer()
                .frame(height: 10)
            HStack(){
                Spacer()
                Button("My Journals") {
                    isJournalPresent = true
                }
                .buttonStyle(PrimaryButtonStyle())
                .frame(maxWidth: .infinity)
                .fullScreenCover(isPresented: $isJournalPresent, content: JournalListView2.init)
                    .padding()
                    .background(Rectangle().fill(Color.white).shadow(radius: 10))
                    .background(Rectangle().fill(Color.gray).shadow(radius: 10))
                    .frame(width:200,height:100)
                    .sheet(isPresented: $isJournalPresent) {
                        JournalListView2()
                    }
                    

                Spacer()
                Button("My Goals") {
                    isGoalsPresent = true
                }
                .buttonStyle(PrimaryButtonStyle())
                .frame(maxWidth: .infinity)
                
                .fullScreenCover(isPresented: $isGoalsPresent, content: GoalsMainView.init)
                    .padding()
                    .background(Rectangle().fill(Color.white).shadow(radius: 10))
                    .background(Rectangle().fill(Color.gray).shadow(radius: 10))
                    .frame(width:200,height:100)
                    .sheet(isPresented: $isGoalsPresent) {
                        GoalsMainView()
                    }
                .frame(height: 100.0)
                .clipShape(RoundedRectangle(cornerRadius: 20.0))

                Spacer()
            }
            
            
            Spacer()
                .frame(height: 500.0)
        }
        .background(RoundedRectangle(cornerRadius: 200 ).fill(Color.black).shadow(radius: 10)).ignoresSafeArea()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .previewDevice("iPhone 11 Pro")
    }
}
