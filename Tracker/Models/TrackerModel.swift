
import UIKit

// сущность для хранения информации про трекер
struct Tracker {
    let id: UUID
    let name: String
    let color: UIColor?
    let emoji: String?
    let schedule: [WeekDay]?
//    let category: Category
}
