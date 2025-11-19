//
//  PasteboardService.swift
//  hotKeyP2Pv.2
//
//  Created by Илья Моторов on 16/11/2568 BE.
//

import AppKit

struct PasteboardService {

    static func copy(_ text: String) {
        let pb = NSPasteboard.general
        pb.clearContents()
        pb.setString(text, forType: .string)
    }
}
