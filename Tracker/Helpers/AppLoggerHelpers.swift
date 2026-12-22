import Foundation
import Logging

// Расширение функционала логирования ошибок

enum AppLogger {
    private static let logger = Logger(label: "ru.strezhhh.Tracker")
    
    static func error(
        _ message: String,
        _ error: Error? = nil,
        function: String = #function,
        file: String = #file,
        line: Int = #line
    ) {
        let info = whereWasCalled(file: file, function: function, line: line)
        logger.error(
"""
\(message). Error: \(error?.localizedDescription ?? "отсутствует"). \(info)

"""
        )
    }
    
    static func info(
        _ message: String,
        function: String = #function,
        file: String = #file,
        line: Int = #line
    ) {
        let info = whereWasCalled(file: file, function: function, line: line)
        logger.info(
"""
\(message). \(info)

"""
        )
    }
    
    private static func whereWasCalled(file: String, function: String, line: Int) -> String {
        let fileName = URL(fileURLWithPath: file).lastPathComponent
        return fileName + function + String(line)
    }
}
