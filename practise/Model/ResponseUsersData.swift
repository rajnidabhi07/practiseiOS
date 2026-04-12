import Foundation

// MARK: - Response
class ResponseUsersData: Codable {
    let users: [UserData]
    let total: Int
    let skip: Int
    let limit: Int

    init(users: [UserData], total: Int, skip: Int, limit: Int) {
        self.users = users
        self.total = total
        self.skip = skip
        self.limit = limit
    }
}

// MARK: - User
class UserData: Codable {
    let id: Int
    let firstName: String
    let lastName: String
    let email: String
    let phone: String?
    let image: String?
    let address: AddressData?
    let company: CompanyData?

    init(id: Int,
         firstName: String,
         lastName: String,
         email: String,
         phone: String?,
         image: String?,
         address: AddressData?,
         company: CompanyData?) {
        
        self.id = id
        self.firstName = firstName
        self.lastName = lastName
        self.email = email
        self.phone = phone
        self.image = image
        self.address = address
        self.company = company
    }
}

// MARK: - Address
class AddressData: Codable {
    let address: String?
    let city: String?
    let state: String?
    let stateCode: String?
    let postalCode: String?
    let coordinates: Coordinates?
    let country: String?

    init(address: String?,
         city: String?,
         state: String?,
         stateCode: String?,
         postalCode: String?,
         coordinates: Coordinates?,
         country: String?) {
        
        self.address = address
        self.city = city
        self.state = state
        self.stateCode = stateCode
        self.postalCode = postalCode
        self.coordinates = coordinates
        self.country = country
    }
}

// MARK: - Coordinates
class Coordinates: Codable {
    let lat: Double?
    let lng: Double?

    init(lat: Double?, lng: Double?) {
        self.lat = lat
        self.lng = lng
    }
}

// MARK: - Company
class CompanyData: Codable {
    let name: String?
    let department: String?
    let title: String?

    init(name: String?, department: String?, title: String?) {
        self.name = name
        self.department = department
        self.title = title
    }
}
