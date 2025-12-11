// Project: CoxElizabeth-Final
// EID: ehc648
// Course: CS329E

import Foundation
import CoreLocation

struct Church {
    let name: String
    let latitude: Double
    let longitude: Double
    let address: String
    let websiteURL: URL?
    let serviceTimes: String
}
// Hardcoded list of churches within ~1 mile of UT Austin
let nearbyChurches: [Church] = [

    Church(
        name: "University Catholic Center",
        latitude: 30.2855,
        longitude: -97.7391,
        address: "2010 University Ave, Austin, TX",
        websiteURL: URL(string: "https://utcatholic.org"),
        serviceTimes: "Sunday: 9:00 AM, 11:30 AM, 1:30 PM (Spanish), 7:00 PM. Weekday Mass: 12:05 PM or 12:30 PM"
    ),

    Church(
        name: "All Saints' Episcopal Church",
        latitude: 30.2935,
        longitude: -97.7423,
        address: "209 W 27th St, Austin, TX",
        websiteURL: URL(string: "https://allsaints-austin.org"),
        serviceTimes: "Sunday worship: 9:00 AM, 10:15 AM, 11:30 AM"
    ),

    Church(
        name: "University Christian Church",
        latitude: 30.2843,
        longitude: -97.7425,
        address: "2007 University Ave, Austin, TX",
        websiteURL: URL(string: "https://uchurchaustin.org"),
        serviceTimes: "Sunday worship: 11:00 AM"
    ),

    Church(
        name: "University Presbyterian Church",
        latitude: 30.2887,
        longitude: -97.7411,
        address: "2203 San Antonio St, Austin, TX",
        websiteURL: URL(string: "https://upcaustin.org"),
        serviceTimes: "Sunday worship: 10:00 AM"
    ),

    Church(
        name: "University Baptist Church",
        latitude: 30.2896,
        longitude: -97.7428,
        address: "2130 Guadalupe St, Austin, TX",
        websiteURL: URL(string: "https://ubcaustin.org"),
        serviceTimes: "Sunday worship: 11:00 AM"
    )
]

// onto Ministries

struct Ministry {
    let name: String
    let meetingTime: String
    let location: String
    let contactName: String
    let contactEmail: String?
    let websiteURL: URL?
}

// Hardcoded UT campus ministries
let ministries: [Ministry] = [

    Ministry(
        name: "Cru",
        meetingTime: "Thursdays at 8 PM",
        location: "UTC 2.112A",
        contactName: "Cru Staff",
        contactEmail: "texascru@gmail.com",
        websiteURL: URL(string: "https://cruatx.com")
    ),

    Ministry(
        name: "YoungLife College UT",
        meetingTime: "Tuesdays at 8 PM",
        location: "WCP Ballroom",
        contactName: "YL Leader Team",
        contactEmail: "utyounglife@gmail.com",
        websiteURL: URL(string: "https://austin.younglife.org")
    ),

    Ministry(
        name: "RUF",
        meetingTime: "Wednesdays at 7 PM",
        location: "Sanctuary Church (near campus)",
        contactName: "RUF Campus Minister",
        contactEmail: "ruftexas@gmail.com",
        websiteURL: URL(string: "https://www.ruf.org/ministry/university-of-texas")
    ),

    Ministry(
        name: "FCA",
        meetingTime: "Mondays at 8 PM",
        location: "Belmont 328",
        contactName: "FCA UT Leaders",
        contactEmail: "texasfca@gmail.com",
        websiteURL: URL(string: "https://fcaut.org")
    )

]

// Journal Entry!
struct JournalEntry: Codable {
    var id: UUID
    var date: Date
    var text: String
}

// User Profile
import Foundation

struct UserProfile: Codable {
    var name: String
    var preferredChurchName: String?
    var preferredMinistryName: String?
    var favoriteVerse: String?
    var profileImageFilename: String?  // where i'll store the photo on disk
}

//could add a verse of the day here
