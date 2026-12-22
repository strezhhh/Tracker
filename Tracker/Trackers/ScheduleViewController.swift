import UIKit

// Класс где можно задать расписания для трекера
final class ScheduleViewController: UIViewController {
    
    // MARK: - Properties
    
    var closureDidTapSuccessButton: (([WeekDay]) -> Void)?
    
    // MARK: - Private Properties
    
    private var selectedDay: [WeekDay] = []
    
    // Лейбл с фразой "Пасписание"
    private lazy var titleScheduleLabel: UILabel = {
        let label = UILabel()
        label.text = LocalizedStrings.Schedule.title
        label.font = Fonts.YPRegular16.font
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // Кнопка Готово
    private lazy var successButton: UIButton = {
        let button = UIButton()
        button.setTitle(LocalizedStrings.Schedule.success, for: .normal)
        button.contentHorizontalAlignment = .center
        button.setTitleColor(.ypWhite, for: .normal)
        button.setTitleColor(.ypGray, for: .highlighted)
        button.titleLabel?.font = Fonts.YPRegular16.font
        button.backgroundColor = .ypBlack
        button.layer.masksToBounds = true
        button.layer.cornerRadius = 16
        button.addTarget(self, action: #selector(didTapSuccessButton), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    // Лейбл Понедельник
    private lazy var mondayLabel: UILabel = {
        let label = UILabel()
        label.text = LocalizedStrings.Schedule.monday
        label.font = Fonts.YPRegular17.font
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var tuesdayLabel: UILabel = {
        let label = UILabel()
        label.text = LocalizedStrings.Schedule.tuesday
        label.font = Fonts.YPRegular17.font
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var wednesdayLabel: UILabel = {
        let label = UILabel()
        label.text = LocalizedStrings.Schedule.wednesday
        label.font = Fonts.YPRegular17.font
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var thursdayLabel: UILabel = {
        let label = UILabel()
        label.text = LocalizedStrings.Schedule.thursday
        label.font = Fonts.YPRegular17.font
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var fridayLabel: UILabel = {
        let label = UILabel()
        label.text = LocalizedStrings.Schedule.friday
        label.font = Fonts.YPRegular17.font
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var saturdayLabel: UILabel = {
        let label = UILabel()
        label.text = LocalizedStrings.Schedule.saturday
        label.font = Fonts.YPRegular17.font
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var sundayLabel: UILabel = {
        let label = UILabel()
        label.text = LocalizedStrings.Schedule.sunday
        label.font = Fonts.YPRegular17.font
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // Линия разделителя между кнопками днями недели
    private func separatorLineView() -> UIView {
        let view = UIView()
        view.backgroundColor = .ypGray
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }
    
    // Свичер на понедельник
    private lazy var mondaySwitch: UISwitch = {
        let switcher = UISwitch()
        switcher.onTintColor = .ypBlue
        switcher.addTarget(self, action: #selector(mondaySwitchDidChange(_:)), for: .valueChanged)
        switcher.translatesAutoresizingMaskIntoConstraints = false
        return switcher
    }()
    
    private lazy var tuesdaySwitch: UISwitch = {
        let switcher = UISwitch()
        switcher.onTintColor = .ypBlue
        switcher.addTarget(self, action: #selector(tuesdaySwitchDidChange(_:)), for: .valueChanged)
        switcher.translatesAutoresizingMaskIntoConstraints = false
        return switcher
    }()
    
    private lazy var wednesdaySwitch: UISwitch = {
        let switcher = UISwitch()
        switcher.onTintColor = .ypBlue
        switcher.addTarget(self, action: #selector(wednesdaySwitchDidChange(_:)), for: .valueChanged)
        switcher.translatesAutoresizingMaskIntoConstraints = false
        return switcher
    }()
    
    private lazy var thursdaySwitch: UISwitch = {
        let switcher = UISwitch()
        switcher.onTintColor = .ypBlue
        switcher.addTarget(self, action: #selector(thursdaySwitchDidChange(_:)), for: .valueChanged)
        switcher.translatesAutoresizingMaskIntoConstraints = false
        return switcher
    }()
    
    private lazy var fridaySwitch: UISwitch = {
        let switcher = UISwitch()
        switcher.onTintColor = .ypBlue
        switcher.addTarget(self, action: #selector(fridaySwitchDidChange(_:)), for: .valueChanged)
        switcher.translatesAutoresizingMaskIntoConstraints = false
        return switcher
    }()
    
    private lazy var saturdaySwitch: UISwitch = {
        let switcher = UISwitch()
        switcher.onTintColor = .ypBlue
        switcher.addTarget(self, action: #selector(saturdaySwitchDidChange(_:)), for: .valueChanged)
        switcher.translatesAutoresizingMaskIntoConstraints = false
        return switcher
    }()
    
    private lazy var sundaySwitch: UISwitch = {
        let switcher = UISwitch()
        switcher.onTintColor = .ypBlue
        switcher.addTarget(self, action: #selector(sundaySwitchDidChange(_:)), for: .valueChanged)
        switcher.translatesAutoresizingMaskIntoConstraints = false
        return switcher
    }()
    
    // Контейнер для понедельника и свитчера
    private lazy var mondayContainer: UIView = {
        let container = UIView()
        let separatorLine = separatorLineView()
        container.addSubview(separatorLine)
        container.addSubview(mondayLabel)
        container.addSubview(mondaySwitch)
        container.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            container.heightAnchor.constraint(equalToConstant: 75),
            mondayLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            mondayLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            mondaySwitch.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            mondaySwitch.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            
            separatorLine.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            separatorLine.heightAnchor.constraint(equalToConstant: 1 / UIScreen.main.scale),
            separatorLine.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            separatorLine.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
        ])
        return container
    }()
    
    private lazy var tuesdayContainer: UIView = {
        let container = UIView()
        let separatorLine = separatorLineView()
        container.addSubview(separatorLine)
        container.addSubview(tuesdayLabel)
        container.addSubview(tuesdaySwitch)
        container.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            container.heightAnchor.constraint(equalToConstant: 75),
            tuesdayLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            tuesdayLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            tuesdaySwitch.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            tuesdaySwitch.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            
            separatorLine.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            separatorLine.heightAnchor.constraint(equalToConstant: 1 / UIScreen.main.scale),
            separatorLine.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            separatorLine.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
        ])
        return container
    }()
    
    private lazy var wednesdayContainer: UIView = {
        let container = UIView()
        let separatorLine = separatorLineView()
        container.addSubview(separatorLine)
        container.addSubview(wednesdayLabel)
        container.addSubview(wednesdaySwitch)
        container.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            container.heightAnchor.constraint(equalToConstant: 75),
            wednesdayLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            wednesdayLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            wednesdaySwitch.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            wednesdaySwitch.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            
            separatorLine.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            separatorLine.heightAnchor.constraint(equalToConstant: 1 / UIScreen.main.scale),
            separatorLine.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            separatorLine.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            
        ])
        return container
    }()
    
    private lazy var thursdayContainer: UIView = {
        let container = UIView()
        let separatorLine = separatorLineView()
        container.addSubview(separatorLine)
        container.addSubview(thursdayLabel)
        container.addSubview(thursdaySwitch)
        container.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            container.heightAnchor.constraint(equalToConstant: 75),
            thursdayLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            thursdayLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            thursdaySwitch.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            thursdaySwitch.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            
            separatorLine.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            separatorLine.heightAnchor.constraint(equalToConstant: 1 / UIScreen.main.scale),
            separatorLine.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            separatorLine.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
        ])
        return container
    }()
    
    private lazy var fridayContainer: UIView = {
        let container = UIView()
        let separatorLine = separatorLineView()
        container.addSubview(separatorLine)
        container.addSubview(fridayLabel)
        container.addSubview(fridaySwitch)
        container.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            container.heightAnchor.constraint(equalToConstant: 75),
            fridayLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            fridayLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            fridaySwitch.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            fridaySwitch.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            
            separatorLine.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            separatorLine.heightAnchor.constraint(equalToConstant: 1 / UIScreen.main.scale),
            separatorLine.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            separatorLine.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            
        ])
        return container
    }()
    
    private lazy var saturdayContainer: UIView = {
        let container = UIView()
        let separatorLine = separatorLineView()
        container.addSubview(separatorLine)
        container.addSubview(saturdayLabel)
        container.addSubview(saturdaySwitch)
        container.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            container.heightAnchor.constraint(equalToConstant: 75),
            saturdayLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            saturdayLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            saturdaySwitch.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            saturdaySwitch.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            
            separatorLine.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            separatorLine.heightAnchor.constraint(equalToConstant: 1 / UIScreen.main.scale),
            separatorLine.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            separatorLine.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            
        ])
        return container
    }()
    
    private lazy var sundayContainer: UIView = {
        let container = UIView()
        container.addSubview(sundayLabel)
        container.addSubview(sundaySwitch)
        container.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            container.heightAnchor.constraint(equalToConstant: 75),
            sundayLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            sundayLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            sundaySwitch.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            sundaySwitch.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            
        ])
        return container
    }()
    
    // Контейнер для контейнеров недели
    private lazy var weekСotainer: UIView = {
        let container = UIView()
        container.backgroundColor = .ypBackground
        container.layer.cornerRadius = 16
        container.addSubview(mondayContainer)
        container.addSubview(tuesdayContainer)
        container.addSubview(wednesdayContainer)
        container.addSubview(thursdayContainer)
        container.addSubview(fridayContainer)
        container.addSubview(saturdayContainer)
        container.addSubview(sundayContainer)
        container.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            
            mondayContainer.topAnchor.constraint(equalTo: container.topAnchor),
            tuesdayContainer.topAnchor.constraint(equalTo: mondayContainer.bottomAnchor),
            wednesdayContainer.topAnchor.constraint(equalTo: tuesdayContainer.bottomAnchor),
            thursdayContainer.topAnchor.constraint(equalTo: wednesdayContainer.bottomAnchor),
            fridayContainer.topAnchor.constraint(equalTo: thursdayContainer.bottomAnchor),
            saturdayContainer.topAnchor.constraint(equalTo: fridayContainer.bottomAnchor),
            sundayContainer.topAnchor.constraint(equalTo: saturdayContainer.bottomAnchor),
            
            mondayContainer.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            tuesdayContainer.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            wednesdayContainer.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            thursdayContainer.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            fridayContainer.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            saturdayContainer.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            sundayContainer.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            
            mondayContainer.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            tuesdayContainer.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            wednesdayContainer.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            thursdayContainer.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            fridayContainer.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            saturdayContainer.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            sundayContainer.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            
            container.bottomAnchor.constraint(equalTo: sundayContainer.bottomAnchor),
        ])
        return container
    }()
    
    // MARK: -  Lifecycle
    
    init(closureDidTapSuccessButton: (([WeekDay]) -> Void)?,
         selectedDay: [WeekDay]) {
        self.closureDidTapSuccessButton = closureDidTapSuccessButton
        self.selectedDay = selectedDay
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupColorBackground()
        setupAddSubviews()
        setupConstraints()
        setupSwitches()
    }
    
    // MARK: - Private Methods
    
    // добавляем элементы в view
    private func setupAddSubviews() {
        view.addSubview(titleScheduleLabel)
        view.addSubview(weekСotainer)
        view.addSubview(successButton)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            titleScheduleLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: 24),
            titleScheduleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            weekСotainer.topAnchor.constraint(equalTo: titleScheduleLabel.bottomAnchor, constant: 24),
            weekСotainer.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            weekСotainer.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            successButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            successButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            successButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            successButton.heightAnchor.constraint(equalToConstant: 60),
            
            
        ])
    }
    
    private func setupColorBackground() {
        view.backgroundColor = .ypWhite
    }
    
    private func setupSwitches() {
        mondaySwitch.isOn = selectedDay.contains(.monday)
        tuesdaySwitch.isOn = selectedDay.contains(.tuesday)
        wednesdaySwitch.isOn = selectedDay.contains(.wednesday)
        thursdaySwitch.isOn = selectedDay.contains(.thursday)
        fridaySwitch.isOn = selectedDay.contains(.friday)
        saturdaySwitch.isOn = selectedDay.contains(.saturday)
        sundaySwitch.isOn = selectedDay.contains(.sunday)
    }
    
    @objc private func didTapSuccessButton() {
        closureDidTapSuccessButton?(selectedDay)
        print(selectedDay)
        dismiss(animated: true)
    }
    
    
    @objc private func mondaySwitchDidChange(_ sender: UISwitch) {
        if sender.isOn {
            selectedDay.append(.monday)
        } else {
            selectedDay.removeAll { $0 == .monday }
        }
    }
    
    @objc private func tuesdaySwitchDidChange(_ sender: UISwitch) {
        if sender.isOn {
            selectedDay.append(.tuesday)
        } else {
            selectedDay.removeAll { $0 == .tuesday }
        }
    }
    
    @objc private func wednesdaySwitchDidChange(_ sender: UISwitch) {
        if sender.isOn {
            selectedDay.append(.wednesday)
        } else {
            selectedDay.removeAll { $0 == .wednesday }
        }
    }
    
    @objc private func thursdaySwitchDidChange(_ sender: UISwitch) {
        if sender.isOn {
            selectedDay.append(.thursday)
        } else {
            selectedDay.removeAll { $0 == .thursday }
        }
    }
    
    @objc private func fridaySwitchDidChange(_ sender: UISwitch) {
        if sender.isOn {
            selectedDay.append(.friday)
        } else {
            selectedDay.removeAll { $0 == .friday }
        }
    }
    
    @objc private func saturdaySwitchDidChange(_ sender: UISwitch) {
        if sender.isOn {
            selectedDay.append(.saturday)
        } else {
            selectedDay.removeAll { $0 == .saturday }
        }
    }
    
    @objc private func sundaySwitchDidChange(_ sender: UISwitch) {
        if sender.isOn {
            selectedDay.append(.sunday)
        } else {
            selectedDay.removeAll { $0 == .sunday }
        }
    }
    
}
