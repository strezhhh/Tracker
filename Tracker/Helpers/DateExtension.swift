
import Foundation

extension Date {
    var short: Date {
        Calendar.current.startOfDay(for: self)
    }
}
