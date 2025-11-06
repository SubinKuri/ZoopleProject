//
//  ContentView.swift
//  MapView 1
//
//  Created by subin kurian on 14/10/25.
//

import SwiftUI
import MapKit

struct ContentView: View {
    @State private var searchText = ""
    @StateObject private var locationService = LocationService()
    @State private var showprofile: Bool = false
    @State private var hostels: [Hostel] = []
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 9.9312, longitude: 76.2673),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )

    var body: some View {
        
            ZStack(alignment: .top) {
                
                Map(coordinateRegion: $region, annotationItems: hostels) { hostel in
                    MapAnnotation(
                        coordinate: CLLocationCoordinate2D(
                            latitude: hostel.location.latitude,
                            longitude: hostel.location.longitude
                        )
                    ) {
                        if let index = hostels.firstIndex(where: {$0.id == hostel.id}){
                            Image(systemName: "mappin.circle.fill")
                                .font(.title)
                                .foregroundStyle(index > 2 ? Color.pink:.blue)
                                .background(
                                    Circle().fill(.white).frame(width: 6, height: 6)
                                        .opacity(0.0)
                                )
                            //                            .shadow(radius: 10)
                            
                            Text(hostel.name)
                                .font(.caption2)
                            
                        }
                    }
                }
                .ignoresSafeArea()
                
                HStack {
                    TextField("Search for a location...", text: $searchText)
                        .textInputAutocapitalization(.never)
                        .disableAutocorrection(true)
                        .padding(.leading, 34)
                        .padding(.vertical, 12)
                        .font(.subheadline)
                        .background(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .fill(.ultraThinMaterial)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                                        .strokeBorder(.white.opacity(0.35), lineWidth: 0.5)
                                )
                        )
                        .overlay(
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.gray)
                                    .padding(.leading, 10)
                                Spacer()
                                
                                
                                
                                Button {
                                    showprofile = true
                                } label: {
                                    Image(systemName: "person.circle.fill")
                                        .font(.system(size: 35))
                                        .foregroundStyle(.gray)
                                        .padding(.trailing, 10)
                                }
                                
                                
                            }
                        )
                        .shadow(color: .black.opacity(0.15), radius: 8, x: 0, y: 4)
                }
                .padding(.horizontal)
                .padding(.top)
                
                
            }
            .task {
                hostels = await fetchApi()
                print("Loaded hostels count:", hostels.count)
                for hostel in hostels {
                    print("Hostel:", hostel.location.latitude, hostel.location.longitude)
                }
            }
            .fullScreenCover(isPresented:$showprofile){
                ProfileView(showProfile: $showprofile)
            }
        
    }
}




#Preview {
    ContentView()
}
