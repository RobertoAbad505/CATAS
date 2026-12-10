//
//  LayoutInformation.swift
//  CATAS
//
//  Created by Roberto Ramirez on 12/9/26.
//

import SwiftUI

struct LayoutInformation {

    enum Orientation {
        case portrait
        case landscape
    }

    let size: CGSize

    // Determine orientation using the available view dimensions.
    var orientation: Orientation {
        size.width > size.height ? .landscape : .portrait
    }

    var isPortrait: Bool {
        orientation == .portrait
    }

    var isLandscape: Bool {
        orientation == .landscape
    }

    var width: CGFloat {
        size.width
    }

    var height: CGFloat {
        size.height
    }
}
