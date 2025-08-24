//
//  SystemInformationService.swift
//  FirstTest
//
//  Created by NgaVT on 24/8/25.
//

import Foundation

protocol SystemInformationServiceProtocol {
    func sendToServer(data: [String])
}

class SystemInformationService: SystemInformationServiceProtocol {
    /// send system information to dummy server
    func sendToServer(data: [String]) {
        guard let url = URL(string: "https://dummy") else { return }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = try? JSONSerialization.data(withJSONObject: ["logs": data], options: [])
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        URLSession.shared.dataTask(with: request) { _, _, _ in
            print("Successed")
        }.resume()
    }
}
