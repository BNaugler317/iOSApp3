import Foundation

func formattedTime(from seconds: Int) -> String {
    let hours = seconds / 3600
    let minutes = (seconds % 3600) / 60
    let remainingSeconds = seconds % 60
    
    if hours > 0 {
        return "\(hours)h \(minutes)m \(remainingSeconds)s"
    } else if minutes > 0 {
        return "\(minutes)m \(remainingSeconds)s"
    } else {
        return "\(remainingSeconds)s"
    }
}
