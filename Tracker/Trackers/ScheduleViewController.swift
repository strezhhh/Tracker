import UIKit

// Класс где можно задать расписания для трекера
final class ScheduleViewController: UIViewController {
 
    override func viewDidLoad() {
        super.viewDidLoad()
        setupColorBackground()
    }
    
    private func setupColorBackground() {
        view.backgroundColor = .ypRed
    }
    
}
