import Foundation

protocol WhatLaunchServiceProtocol {
    
    // Проверит был ли запуск ранее
    var isUsed: Bool { get}
    
    // Сохранит факт запуска
    func markAsUsed()
    
    // Удалит пометку о запуске. На время разработки.
    func makeUnUsed()
}
