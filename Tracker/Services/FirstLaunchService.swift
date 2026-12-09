import Foundation

// Класс хранит логику определения первого запуска
final class FirstLaunchService {
    
    // MARK: - Private Properties
    
    private let storage: UserDefaults = .standard
    
    private var isFirstLaunch: Bool {
        get {
            (storage.string(forKey: "\(Keys.isFirstLaunch.rawValue)")) ?? true
        }
        set {
            storage.set(newValue, forKey: "\(Keys.isFirstLaunch.rawValue)")
        }
    }
    
    // MARK: - Private enumeration
    
    private enum Keys: String {
        case isFirstLaunch
    }
    
}
    
extension FirstLaunchService: FirstLaunchServiceProtocol {
    
    // MARK: - Methods
    
    func checkFirstLaunch() -> Bool {
        isFirstLaunch
    }
    
    
    func saveFirstLaunch() {
        isFirstLaunch = false
    }
        
}
