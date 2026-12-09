import Foundation

// Класс хранит логику определения первого запуска
final class WhatLaunchService {
    
    // MARK: - Private Properties
    
    private let storage: UserDefaults = .standard
    
    var isUsed: Bool {
        get {
            return (storage.bool(forKey: "\(Keys.applaunch.rawValue)"))
        }
        set {
            return storage.set(newValue, forKey: "\(Keys.applaunch.rawValue)")
        }

    }
    
    // MARK: - Private enumeration
    
    private enum Keys: String {
        case applaunch
    }
    
}
    
extension WhatLaunchService: WhatLaunchServiceProtocol {
    
    // MARK: - Methods
    
    func markAsUsed() {
        isUsed = true
    }
    
    func makeUnUsed() {
        isUsed = false
    }
        
}
