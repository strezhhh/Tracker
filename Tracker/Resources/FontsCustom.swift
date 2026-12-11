
import UIKit

// Структура стиля шрифтов
struct LabelFontStyle {
    let font: UIFont
    let color: UIColor
}


// Кастомные шрифты
enum Fonts {
    static let YPBold34 = LabelFontStyle (
        font: .boldSystemFont(ofSize: 34),
        color: .ypBlack
    )
    
    static let YPBold32 = LabelFontStyle (
        font: .boldSystemFont(ofSize: 32),
        color: .ypBlack
    )
    
    static let YPBold19 = LabelFontStyle (
        font: .boldSystemFont(ofSize: 19),
        color: .ypBlack
    )
    
    static let YPRegular17 = LabelFontStyle (
        font: .systemFont(ofSize: 17),
        color: .ypBlack
    )
    
    static let YPRegular16 = LabelFontStyle (
        font: .systemFont(ofSize: 16),
        color: .ypBlack
    )
    
    static let YPRegular12 = LabelFontStyle (
        font: .systemFont(ofSize: 12),
        color: .ypBlack
    )
    
    static let YPRegular10 = LabelFontStyle (
        font: .systemFont(ofSize: 10),
        color: .ypBlack
    )
    
    
    
}

