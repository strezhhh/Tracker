import Foundation

protocol FirstLaunchServiceProtocol {
    
    // Проверит был ли запуск ранее
    func checkFirstLaunch() -> Bool
    
    // Сохранит факт запуска
    func saveFirstLaunch()
}
