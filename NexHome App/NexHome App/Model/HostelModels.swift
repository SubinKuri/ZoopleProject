//
//  File.swift
//  NexHome App
//
//  Created by subin kurian on 28/10/25.
//


import Foundation

// MARK: - Welcome
struct HostelResponse: Codable {
    let status: String
    let data: DataClass
}

// MARK: - DataClass
struct DataClass: Codable {
    let hostels: [Hostel]
}

// MARK: - Hostel
struct Hostel: Codable, Identifiable {
    let id, name, tagline, hostelType: String
    let description: String
    let address: Address
    let location: Location
    let contact: Contact
    let logo: Logo
    let facilities: [String]
    let roomTypes: [RoomType]
    let rules: [String]
    let checkIn, checkOut: String
    let nearby: [String]
    let rating: Double
    let isActive: Bool
    let owner: Owner
    let images, coverImages: [Logo]
    let ranking: Int
    let reviews: [Review]
    let createdAt, updatedAt: String
    let v: Int

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case name, tagline, hostelType, description, address, location, contact, logo, facilities, roomTypes, rules, checkIn, checkOut, nearby, rating, isActive, owner, images, coverImages, ranking, reviews, createdAt, updatedAt
        case v = "__v"
    }
}

struct Address: Codable {
    let id: String
    let street, city, state, zipCode, country: String
    enum CodingKeys: String, CodingKey { case id = "_id", street, city, state, zipCode, country }
}

struct Contact: Codable {
    let id: String
    let phone, email, whatsapp: String
    enum CodingKeys: String, CodingKey { case id = "_id", phone, email, whatsapp }
}

struct Logo: Codable {
    let id: String
    let url, alt: String
    enum CodingKeys: String, CodingKey { case id = "_id", url, alt }
}

struct Location: Codable {
    let id: String
    let latitude, longitude: Double
    enum CodingKeys: String, CodingKey { case id = "_id", latitude, longitude }
}

struct Owner: Codable {
    let id: String
    let name, contact: String
    enum CodingKeys: String, CodingKey { case id = "_id", name, contact }
}

struct Review: Codable {
    let id: String
    let user, comment: String
    let stars: Int
    let date: String
    enum CodingKeys: String, CodingKey { case id = "_id", user, comment, stars, date }
}

struct RoomType: Codable, Hashable, Identifiable {
    let id: String
    let type: String
    let price, capacity: Int
    enum CodingKeys: String, CodingKey { case id = "_id", type, price, capacity }
}
