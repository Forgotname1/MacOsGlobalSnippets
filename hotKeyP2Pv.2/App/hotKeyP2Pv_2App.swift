//
//  hotKeyP2Pv_2App.swift
//  hotKeyP2Pv.2
//
//  Created by Илья Моторов on 16/11/2568 BE.
//

import SwiftUI

@main
struct hotKeyP2Pv_2App: App {

    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        WindowGroup {
            TemplateListView()
        }
    }
}
