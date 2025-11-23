//
//  ContentView.swift
//  LOTRConverter
//
//  Created by Ben Zhou on 11/14/25.
//

import SwiftUI
import TipKit

struct ContentView: View {
    //struct is like a building's structure. It's immutable
    @State var showExchangeInfo = false
    @State var showSelectCurrency = false
    
    @State var leftAmount = ""
    @State var rightAmount = ""
    
    @FocusState var leftTyping
    @FocusState var rightTyping
    
    @State var leftCurrency = Currency.silverPiece
    @State var rightCurrency = Currency.goldPiece
    
    let currencyTip = CurrencyTip()
    
    var numberOfCurrencies = 5
    
    let scaryString = "Boo"
    //let means let this thing be whatever you say. let also makes it immutable
    //var means you can change it whenever you want
    //property wrapper wraps around properties like var and helps us change it. Ex. @State, means allow this property to change the state of our View
    
    var body: some View {
        ZStack {
            //background image
            Image(.background) //view modifier will help us resize the img
                .resizable()
                .ignoresSafeArea()
            
            VStack {
                //prancing pony image
                Image(.prancingpony)
                    .resizable()
                    .scaledToFit()
                    .frame(height:200)
                //cureency exhcange text
                Text("Currency Exchange")
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                //conversion section
                HStack {
                    //left conversion section
                    VStack {
                        //currency
                        HStack {
                            //currency image
                            Image(leftCurrency.image)
                                .resizable()
                                .scaledToFit()
                                .frame(height:33)
                            //currency text
                            Text(leftCurrency.name)
                                .font(.headline)
                                .foregroundStyle(.white)
                        }
                        .padding(.bottom, -5)
                        .onTapGesture {
                            showSelectCurrency.toggle()
                            currencyTip.invalidate(reason:
                                    .actionPerformed)
                        }
                        .popoverTip(currencyTip, arrowEdge:
                                .bottom) //you need to attach .popoverTip to the view where the tip will show up
                        
                        //Text field
                        TextField("Amount", text: $leftAmount)
                        .textFieldStyle(.roundedBorder)
                        .focused($leftTyping)
                    }
                    //equal sign
                    Image(systemName:"equal")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .symbolEffect(.pulse)
                    
                    //right conversion section
                    VStack {
                        //currency
                        HStack {
                            //currency text
                            Text(rightCurrency.name)
                                .font(.headline)
                                .foregroundStyle(.white)
                            //currency image
                            Image(rightCurrency.image)
                                .resizable()
                                .scaledToFit()
                                .frame(height:33)
                        }
                        .padding(.bottom, -5)
                        .onTapGesture {
                            showSelectCurrency.toggle()
                            currencyTip.invalidate(reason:
                                    .actionPerformed)
                        }
                        
                        //text field
                        TextField("Amount", text:$rightAmount)
                        .textFieldStyle(.roundedBorder)
                        .focused($rightTyping)
                        .multilineTextAlignment(
                            .trailing)
                    }
                }
                .padding()
                .background(.black.opacity(0.5))
                .clipShape(.capsule)
                
                Spacer()
                
                //                info button
                HStack{
                    Spacer()
                    Button {
                        showExchangeInfo.toggle()
                    } label : {
                        Image(systemName: "info.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                    }
                    .padding(.trailing)
                }
            }
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer() // Pushes the button to the right side
                    
                    Button("Done") {
                        // Setting these to false tells SwiftUI: "Stop focusing on these fields"
                        // This causes the keyboard to slide down.
                        leftTyping = false
                        rightTyping = false
                    }
                }
            }
            //            .border(.blue)
        }
        .task {
            try? Tips.configure()
        }
        .onChange(of: leftAmount) {
            if leftTyping {
                rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency)
            }
        }
        .onChange(of: rightAmount) {
            if rightTyping {
                leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency)
            }
        }
        .onChange(of: leftCurrency) {
            leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency)
        }
        .onChange(of: rightCurrency) {
            rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency)
        }
        .sheet(isPresented: $showExchangeInfo) {ExchangeInfo()}
        .sheet(isPresented: $showSelectCurrency) {
            SelectCurrency(topCurrency: $leftCurrency, bottomCurrency: $rightCurrency)
        }
        .onAppear {
            let savedLeftValue = UserDefaults.standard.double(forKey: "LeftCurrencyValue")
            let savedRightValue = UserDefaults.standard.double(forKey:
                "RightCurrencyValue")
            
            if let loadedLeft = Currency(rawValue: savedLeftValue) {
                leftCurrency = loadedLeft
            }
            
            if let loadedRight = Currency(rawValue : savedRightValue) {
                rightCurrency = loadedRight
            }
        }
        .onChange(of: leftCurrency) {
            oldValue, newValue in
            
            UserDefaults.standard.set(newValue.rawValue, forKey: "LeftCurrencyValue")
        }
        .onChange(of: rightCurrency) {
            oldValue, newValue in
            
            UserDefaults.standard.set(newValue.rawValue, forKey:
                "RightCurrencyValue")
        }
    }
}

#Preview {
    ContentView()
}
