
import UIKit

enum WeekDay: UInt, CaseIterable {
    
    // MARK: - Cases

    case monday = 2
    case tuesday
    case wednesday
    case thursday
    case friday
    case saturday
    case sunday = 1
    
    // MARK: - Properties

    /// Сокращенные варианты дней недели
    var shortTitle: String {
        switch self {
        case .monday: return LocalizedStrings.WeekDay.mon
        case .tuesday: return LocalizedStrings.WeekDay.tue
        case .wednesday: return LocalizedStrings.WeekDay.wed
        case .thursday: return LocalizedStrings.WeekDay.thu
        case .friday: return LocalizedStrings.WeekDay.fri
        case .saturday: return LocalizedStrings.WeekDay.sat
        case .sunday: return LocalizedStrings.WeekDay.sun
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
