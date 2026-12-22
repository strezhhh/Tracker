
import Foundation

enum LocalizedStrings {
    
    // MARK: - Trackers

    enum Trackers {
        static let title = String(localized: "trackers.title")
        static let emptyState = String(localized: "stub.label")
        static let filter = String(localized: "trackers.filter")
        static let searchPlaceholder = String(localized: "searchController.placeholder")
    }
    
    // MARK: - NewTracker

    enum NewTracker {
        static let category = String(localized: "newTracker.buttonCategory")
        static let schedule = String(localized: "newTracker.buttonSchedule")
        static let namePlaceholder = String(localized: "newTracker.stubName")
        static let title = String(localized: "newTracker.title")
        static let lengthError = String(localized: "newTracker.lengthError")
        static let cancel = String(localized: "newTracker.buttonCancel")
        static let create = String(localized: "newTracker.buttonCreate")

    }
    
    // MARK: - Schedule
    
    enum Schedule {
        static let monday = String(localized: "schedule.Monday")
        static let tuesday = String(localized: "schedule.Tuesday")
        static let wednesday = String(localized: "schedule.Wednesday")
        static let thursday = String(localized: "schedule.Thursday")
        static let friday = String(localized: "schedule.Friday")
        static let saturday = String(localized: "schedule.Saturday")
        static let sunday = String(localized: "schedule.Sunday")
        static let title = String(localized: "schedule.Title")
        static let success = String(localized: "schedule.Success")
    }
    
    // MARK: - Cases
    
    enum DayPluralForm {
        static let one = String(localized: "wordDay.1")
        static let few = String(localized: "wordDay.2")
        static let many = String(localized: "wordDay.5")
    }
        
    // MARK: - WeekDay
    
    enum WeekDay {
        static let mon = String(localized: "weekDay.mon")
        static let tue = String(localized: "weekDay.tue")
        static let wed = String(localized: "weekDay.wed")
        static let thu = String(localized: "weekDay.thu")
        static let fri = String(localized: "weekDay.fri")
        static let sat = String(localized: "weekDay.sat")
        static let sun = String(localized: "weekDay.sun")
        static let allDay = String(localized: "weekDay.allDay")
    }
        
    // MARK: - Categories
    
    enum Categories {
        static let title = String(localized: "categories.title")
        static let important = String(localized: "categories.important")
        static let job = String(localized: "categories.job")
        static let home = String(localized: "categories.home")
        static let hobby = String(localized: "categories.hobby")
    }
            
    // MARK: - TabBar
    
    enum TabBar {
        static let statistics = String(localized: "tabBar.statistics")
        static let trackers = String(localized: "tabBar.trackers")
    }
}
