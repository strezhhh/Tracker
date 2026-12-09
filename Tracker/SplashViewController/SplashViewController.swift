import UIKit
import Logging



// Класс будет отвечать за первоначальное принятие решение куда перенаправить пользователя
// на экран Онбординга (если первый раз) или на Главный экран приложения
final class SplashViewController: UIViewController {
    
    private let whatLaunchService: WhatLaunchServiceProtocol
    
    // MARK: - Lifecycle
    
    init(whatLaunchService: WhatLaunchServiceProtocol) {
        self.whatLaunchService = whatLaunchService
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        selectNextVC()
    }
    
    deinit {
         Applogger.info("\(self) уничтожен!")
    }
    
    // MARK: - Private Methods
    
    // Метод выберет следующий ВьюКонтроллер
    // !!! на время разработки метод будет по очереди запускать то Онбординг то ТабБар
    private func selectNextVC() {
        if whatLaunchService.isUsed {
            whatLaunchService.makeUnUsed()
            switchToTabBarVC()
        } else {
            whatLaunchService.markAsUsed()
            switchToOnboardingVC()
        }
    }
    
    
    // Метод передаст управление OnboardingVC
    private func switchToOnboardingVC() {
        guard
            let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
            let window = windowScene.windows.first
                else {
            return
        }
        let onboardingViewController = OnboardingViewController()
        window.rootViewController = onboardingViewController
    }
    
    // Метод передаст управление TabBarVC
    private func switchToTabBarVC() {
        guard
            let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
            let window = windowScene.windows.first
                else {
            return
        }
        let tabBarViewController = TabBarViewController()
        window.rootViewController = tabBarViewController
    }
    
}

//#Preview {
//    SplashViewController(firstLaunchService: FirstLaunchService())
//}
