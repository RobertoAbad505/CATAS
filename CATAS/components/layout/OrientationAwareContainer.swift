//
//  OrientationAwareContainer.swift
//  CATAS
//
//  Created by Roberto Ramirez on 12/9/26.
//

import SwiftUI

struct OrientationAwareContainer<Content: View>: View {

    @ViewBuilder let content: (LayoutInformation) -> Content

    var body: some View {

        GeometryReader { geometry in
            // Create layout information from the current geometry.
            let layout = LayoutInformation(
                size: geometry.size
            )

            content(layout)
        }
    }
}
