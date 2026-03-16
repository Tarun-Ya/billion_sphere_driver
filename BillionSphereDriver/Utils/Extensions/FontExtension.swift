//
//  FontExtension.swift
//  SwiftUI_project_setup
//
//  Created by KSMACMINI-019 on 02/09/25.
//

import SwiftUI

extension Font {
    // MARK: - Inter Fonts
    static func appLight(_ size: CGFloat) -> Font {
        .custom("Inter-Light", size: size)
    }
    static func appRegular(_ size: CGFloat) -> Font {
        .custom("Inter-Regular", size: size)
    }
    static func appMedium(_ size: CGFloat) -> Font {
        .custom("Inter-Medium", size: size)
    }
    static func appSemiBold(_ size: CGFloat) -> Font {
        .custom("Inter-SemiBold", size: size)
    }
    static func appBold(_ size: CGFloat) -> Font {
        .custom("Inter-Bold", size: size)
    }
    static func appExtraBold(_ size: CGFloat) -> Font {
        .custom("Inter-Extrabold", size: size)
    }
    static func appLightItalic(_ size: CGFloat) -> Font {
        .custom("Inter-Italic", size: size)
    }
    static func appItalic(_ size: CGFloat) -> Font {
        .custom("Inter-Italic", size: size)
    }
    static func appSemiBoldItalic(_ size: CGFloat) -> Font {
        .custom("Inter-SemiboldItalic", size: size)
    }
    static func appBoldItalic(_ size: CGFloat) -> Font {
        .custom("Inter-BoldItalic", size: size)
    }
    static func appExtraBoldItalic(_ size: CGFloat) -> Font {
        .custom("Inter-ExtraboldItalic", size: size)
    }
}
