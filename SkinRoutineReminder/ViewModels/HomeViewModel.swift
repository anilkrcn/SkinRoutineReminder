import SwiftUI
internal import Combine

class HomeViewModel: ObservableObject {
    @Published var todayRoutines: [RoutineItem] = [
        RoutineItem(productName: "Nemlendirici Krem", timeOfDay: "Sabah", isCompleted: false),
        RoutineItem(productName: "Cilt Maskesi", timeOfDay: "Akşam", isCompleted: false)
    ]
    
    func toggleCompletion(for item: RoutineItem) {
        if let index = todayRoutines.firstIndex(where: { $0.id == item.id }) {
            todayRoutines[index].isCompleted.toggle()
        }
    }
}
