//
//  ContentView.swift
//  MyPdfReader
//
//  Created by Iqbal Alhadad on 20/10/25.
//

import SwiftUI
import PDFKit

struct PDFKitView: UIViewRepresentable {
    
    let url: URL
    func updateUIView(_ uiView: PDFView, context: Context) {
        
    }
    
    func makeUIView(context: Context) -> PDFView {
       
        let pdfView = PDFView()
        
        pdfView.autoScales = true
        pdfView.displayDirection = .vertical
        pdfView.document = PDFDocument(url: url)
        return pdfView
    }
}

struct ContentView: View {
    var body: some View {
        if let url = Bundle.main.url(forResource: "sample", withExtension: "pdf"){
            PDFKitView(url: url)
                .edgesIgnoringSafeArea(.all)
        } else {
            Text("PDF file not found")
                .foregroundStyle(Color.red)
        }
     
    }
}

#Preview {
    ContentView()
}
