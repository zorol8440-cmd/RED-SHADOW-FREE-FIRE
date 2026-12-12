import Foundation

struct TrainingStats {
    var sessions: Int
    var attempts: Int
    var hits: Int

    var accuracy: Int {
        guard attempts > 0 else { return 0 }
        return Int((Double(hits) / Double(attempts) * 100).rounded())
    }
}
