import Foundation

protocol FirstLaunchServiceProtocol {
    
    // Проверит был ли запуск ранее
    func thisIsFirst() -> Bool
    
    // Сохранит факт запуска
    func saveFirstLaunch()
}
