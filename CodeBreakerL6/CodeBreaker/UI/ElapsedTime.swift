//
//  ElapsedTime.swift
//  CodeBreaker
//
//  Created by Pauline de Mortain on 24/02/2026.
//

import SwiftUI

struct ElapsedTime: View {
    // MARK: Data In
    let startTime: Date?
    let endTime: Date?
    let elapsedTime: TimeInterval
    
    var format: SystemFormatStyle.DateOffset {
        .offset(to: startTime! - elapsedTime, allowedFields: [.minute, .second])
    }
    
    // MARK: - Body
    var body: some View {
        if startTime != nil {
            /// if endTime is not nil
            if let endTime{
                /// This format calculates the difference between endTime and startTime.
                Text(endTime, format: format)
            } else {
                ///TimeDataSource<Data>.currentDate allows the time to tick
                Text(TimeDataSource<Data>.currentDate, format: format)
            }
        } else {
            Image(systemName: "pause")
        }
    }
}

//#Preview {
//    ElapsedTime()
//}
