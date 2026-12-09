import Foundation
import Logging



// Класс будет отвечать за первоначальное принятие решение куда перенаправить пользователя
// на экран Онбординга (если первый раз) или на Главный экран приложения
final class SplashViewController {
    
    private let firstLaunchService: FirstLaunchServiceProtocol
    
    // MARK: - Lifecycle
    
    init(firstLaunchService: FirstLaunchServiceProtocol) {
        self.firstLaunchService = firstLaunchService
        super.init(nibName: nil, bundle: nil)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if firstLaunchService.thisIsFirst() {
            firstLaunchService.saveFirstLaunch()
            // TODO переход на Онборд
        } else {
            // TODO переход на TabBarViewController
        }
    }
    
    deinit {
        Applogger.info("\(self) уничтожен!")
    }
    
}
