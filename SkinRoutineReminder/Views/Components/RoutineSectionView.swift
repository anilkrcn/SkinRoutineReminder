import SwiftUI

struct RoutineSectionView: View {
    let title: String
    let items: [RoutineItem]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.headline)
                .foregroundColor(.secondaryAccent)
                .padding(.horizontal)

            VStack(spacing: 10) {
                ForEach(items.indices, id: \.self) { index in
                        HStack {
                            VStack(alignment: .leading){
                                Text(items[index].productName)
                                    .foregroundColor(Color.primaryText)
                                
                                Text(items[index].timeOfDay)
                                    .font(Font.caption.weight(.light))
                                    .foregroundColor(Color.secondaryText)
                            }
                            Spacer()
                            Image(systemName: items[index].isCompleted ? "plus.circle.fill" : "plus.circle")
                                .foregroundColor(Color.secondaryAccent)
                                .bold(true)
                            
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                    
                }
            }.shadow(radius: 5, y: 5)
            //.background(Color.blue)
            //.clipShape(RoundedRectangle(cornerRadius: 12))
            //.padding()
        }
    }
}

#Preview {
    RoutineSectionView(title: "Test", items: [RoutineItem(productName: "Peeling", timeOfDay: "Sabah", isCompleted: false)])
}
