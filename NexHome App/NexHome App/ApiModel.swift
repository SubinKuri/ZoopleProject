//
//  ApiModel.swift
//  NexHome App
//
//  Created by subin kurian on 28/10/25.
//

import SwiftUI

func fetchApi() async -> [Hostel] {
    let urlString = "http://localhost:5001/hostel"
    guard let url = URL(string: urlString) else {
        print("Invalid URL")
        return []
    }

    do {
        let (data, _) = try await URLSession.shared.data(from: url)
        
        do {
            let response = try JSONDecoder().decode(HostelResponse.self, from: data)
            return response.data.hostels
        } catch {
            // Print raw JSON for inspection
            print("Decoding failed: \(error)")
            print("Raw JSON: \(String(data: data, encoding: .utf8) ?? "No data")")
            return []
        }
    } catch {
        print("Network request failed: \(error.localizedDescription)")
        return []
    }
}
