//
//  PhotoScreen.swift
//  MyApp
//
//  Created by Nyeisha Page on 11/24/26.
//

import SwiftUI
import SwiftData

struct PhotoGridView: View {
    let photo: String
    let heading: String
    let subtitle: String
    
    var scale:CGFloat = 1
    
    private var photos: [SavedPhoto]
    @State private var showingSheet = false
    @State private var showingAdd = false
    
    
    
    
        .sheet(isPresented: $showingSheet)
}
