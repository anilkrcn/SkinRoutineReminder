import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: HomeViewModel
    
    var body: some View {
        NavigationView {
            ZStack{
                Color.secondaryAccent
                    .opacity(0.1)
                    .ignoresSafeArea(edges: .all)
                ScrollView{
                    VStack(alignment: .leading) {
                        Text("Care about your skin 💧")
                            .font(.title2)
                            .foregroundColor(.primaryText)
                            .fontWeight(.semibold)
                            .padding(.horizontal)
                            .padding(.bottom)
                        //Spacer()
                        
                        RoutineSectionView(title: "Sabah", items: viewModel.todayRoutines)
                            .padding(.horizontal)
                            .padding(.bottom)
                        
                        RoutineSectionView(title: "Öğle", items: viewModel.todayRoutines)
                            .padding(.horizontal)
                        
                        RoutineSectionView(title: "Akşam", items: viewModel.todayRoutines)
                            .padding(.horizontal)
                        Spacer()
                    }
                }
                
                
            }
            .navigationTitle("Today's Routine")
            .foregroundColor(Color.primaryText)
        }
    }
}

#Preview {
    HomeView(viewModel: HomeViewModel())
}
