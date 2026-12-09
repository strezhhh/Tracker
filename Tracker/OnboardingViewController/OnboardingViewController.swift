
import UIKit

// Класс отвечает за отображение онбординга
final class OnboardingViewController: UIViewController {
    
    override func viewDidLoad() {
            super.viewDidLoad()
        view.backgroundColor = .ypColorSelection2
        }
    
}


extension OnboardingViewController: OnboardingVCProtocol {
    
}
