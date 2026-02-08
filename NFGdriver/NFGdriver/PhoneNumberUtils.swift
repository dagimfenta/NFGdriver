import Foundation

enum PhoneNumberError: Error {
    case invalidFormat
    case invalidLength
    case invalidCharacters
}

struct PhoneNumberUtils {
    /// Validates and normalizes a phone number string
    /// - Parameter phoneNumber: The phone number string to validate
    /// - Returns: The normalized phone number in E.164 format (e.g., +16151234567)
    /// - Throws: PhoneNumberError if the number is invalid
    static func validateAndNormalize(_ phoneNumber: String) throws -> String {
        // Remove all non-numeric characters except leading +
        let cleaned = phoneNumber.replacingOccurrences(of: "[^0-9+]", with: "", options: .regularExpression)
        
        // Check if the number has a leading + and remove it for validation
        let hasLeadingPlus = cleaned.hasPrefix("+")
        let digitsOnly = hasLeadingPlus ? String(cleaned.dropFirst()) : cleaned
        
        // Validate that we have exactly 10 digits
        guard digitsOnly.count == 10 else {
            throw PhoneNumberError.invalidLength
        }
        
        // Validate that all characters are digits
        guard digitsOnly.allSatisfy({ $0.isNumber }) else {
            throw PhoneNumberError.invalidCharacters
        }
        
        // Return in E.164 format
        return hasLeadingPlus ? cleaned : "+1\(digitsOnly)"
    }
    
    /// Formats a phone number for display
    /// - Parameter phoneNumber: The phone number in E.164 format
    /// - Returns: A formatted string like "(615) 123-4567"
    static func formatForDisplay(_ phoneNumber: String) -> String {
        // Remove the +1 prefix if present
        let digits = phoneNumber.hasPrefix("+1") ? String(phoneNumber.dropFirst()) : phoneNumber
        
        // Format as (XXX) XXX-XXXX
        let areaCode = String(digits.prefix(3))
        let prefix = String(digits.dropFirst(3).prefix(3))
        let number = String(digits.dropFirst(6))
        
        return "(\(areaCode)) \(prefix)-\(number)"
    }
} 