//
//  homeWidgetBundle.swift
//  homeWidget
//
//  Created by Gustav Brochmann on 2026-01-22.
//

import WidgetKit
import SwiftUI

@main
struct homeWidgetBundle: WidgetBundle {
    var body: some Widget {
        homeWidget()
        homeWidgetControl()
        homeWidgetLiveActivity()
    }
}
