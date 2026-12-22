
import UIKit

// сущность для хранения информации про трекер
struct Tracker {

    // MARK: - Properties

    let id: UUID
    let name: String
    let color: UIColor?
    let emoji: String?
    let schedule: [WeekDay]?
}
