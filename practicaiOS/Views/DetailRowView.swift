import SwiftUI

struct DetailRowView: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack (spacing: 12){
            Text(label)
                .font(.body)
                .fontWeight(.semibold)
                .foregroundStyle(Color("PrimaryFontColor"))

            Spacer()
            
            Text(value)
                .font(.body)
                .multilineTextAlignment(.trailing)
                .foregroundStyle(Color("SecondaryFontColor"))
        }
        .padding(.vertical, 4)
        
    }
}
