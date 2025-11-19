//
//  Template.swift
//  hotKeyP2Pv.2
//
//  Created by Илья Моторов on 16/11/2568 BE.
//

import Foundation

/// Модель одного шаблона текста.
/// Каждый шаблон будет иметь:
/// - уникальный id
/// - сам текст
/// - описание (например, куда используется)
/// - хоткей (опционально)
struct Template: Identifiable, Codable, Equatable {
    let id: UUID
    var text: String
    var comment: String
    var hotkey: String? // например "⌘⇧1"
    
    init(id: UUID = UUID(), text: String, comment: String = "", hotkey: String? = nil) {
        self.id = id
        self.text = text
        self.comment = comment
        self.hotkey = hotkey
    }
}



