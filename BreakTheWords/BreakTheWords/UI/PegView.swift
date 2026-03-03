//
//  PegView.swift
//  BreakTheWords
//
//  Created by Pauline de Mortain on 21/02/2026.
//

import SwiftUI

// A view of a single peg
struct PegView: View {
    
    // MARK: Data In
    let peg: Peg

    // MARK: - Body
    
    let pegShape = RoundedRectangle(cornerRadius: 10)
    
    let geometryReaderOn: Bool

    
    var body: some View {
        
        pegShape
            .strokeBorder()
            .aspectRatio(3/4, contentMode: .fit)
            .overlay{
                if geometryReaderOn == false {
                    Text(peg)
                        .flexibleSystemFont(maximum: 28)
                        .padding(4)
                    //                    .font(.system(size: 44))
                    //                    .minimumScaleFactor(0.1)
                }
            }

            .background  {
                if geometryReaderOn == true {
                    GeometryReader { proxy in
                        ZStack(alignment: .center) {
                            Color.blue
                            size(width: proxy.size.width, height: proxy.size.height)
                        }
                    }
                }
            }
            //.flexibleSystemFont(minimum: 40)
            .contentShape(Rectangle())
            .foregroundStyle(.black)
//            .background {
//                GeometryReader { proxy in
//                    Color.yellow
//                    let _ = print(proxy.size)
//                }
//            }

//            .frame(width: keyWidth , height: keyHeight)

        /// Can't have a view inside, needs a variable
//            .onGeometryChange(for: CGSize.self) { geometry in geometry.size
//            } action: { newSize in
//                pegSize = "\(newSize.width.rounded().formatted())\n\(newSize.height.rounded().formatted())"}
    }
}

//@ViewBuilder
//func geometryReader() -> some View {
//    if geometryReaderOn {
//    GeometryReader { proxy in
//        ZStack(alignment: .center) {
//            Color.blue
//            size(width: proxy.size.width, height: proxy.size.height)
//        }
//    }
//    } e
//}

@ViewBuilder
func size(width: CGFloat, height: CGFloat) -> some View {
        VStack() {
//                ZStack(alignment: .center) {
                Text("\(String(format: "%.0f", width))")
                Text("\(String(format: "%.0f", height))")
            //}
            
            //.frame(maxWidth: .infinity, alignment: .center)
            
        }
    .foregroundStyle(.black)
    //.frame(maxWidth: .infinity, alignment: .center)
}

#Preview {
    PegView(peg: "L", geometryReaderOn: false/*, width: 33, height: 33 / 0.75*/)
        .padding()
}
