import SwiftUI

struct ContentView: View {
    
    @State private var selectedState = "normal"

    var body: some View {
            
            
        
        sticker(image: "normal", text: "noraml")
            .grayscale(selectedState=="normal" ? 0.0 : 1.0)
        
        sticker(image: "tired", text: "tired")
            .grayscale(selectedState=="tired" ? 0.0 : 1.0)

        sticker(image: "nap", text: "nap")
            .grayscale(selectedState=="nap" ? 0.0 : 1.0)

       
        
        Button{
            if selectedState == "normal" {
                selectedState = "tired"
            } else if selectedState == "tired" {
                selectedState = "nap"
            } else if selectedState == "nap" {
                selectedState = "normal"
            }
            
        }label: {
            Text("Switch Mode")
                .padding(12)
                .foregroundStyle(.white)
                .background(Color.gray)
                .clipShape(Capsule())
        }.padding(.vertical,20)
        
      

    }

}

struct sticker: View {
    let image: String
    let text: String
    var body: some View {
        
        Image(image)
            .resizable()
            .scaledToFit()
            .frame(width: 100)
        Text(text)
            .font(.system(size: 20, design: .rounded).bold())

    }
}

#Preview {
    ContentView()
}
