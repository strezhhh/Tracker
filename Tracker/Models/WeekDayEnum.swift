
import UIKit

enum WeekDay: UInt, CaseIterable {
    
    // MARK: - Cases

    case monday = 2
    case tuesday = 3
    case wednesday = 4
    case thursday = 5
    case friday = 6
    case saturday = 7
    case sunday = 1
    
    // MARK: - Properties

    /// Сокращенные варианты дней недели
    var title: String {
        switch self {
        case .monday: return String(localized: "weekDay.mon")
        case .tuesday: return String(localized: "weekDay.tue")
        case .wednesday: return String(localized: "weekDay.wed")
        case .thursday: return String(localized: "weekDay.thu")
        case .friday: return String(localized: "weekDay.fri")
        case .saturday: return String(localized: "weekDay.sat")
        case .sunday: return String(localized: "weekDay.sun")
        }
    }
    
    ///  Изменение нумерации для привычной сортировки дней недели
    var sorted: Int {
        switch self {
        case .monday: 1
        case .tuesday: 2
        case .wednesday: 3
        case .thursday: 4
        case .friday: 5
        case .saturday: 6
        case .sunday: 7
        }
    }
}
