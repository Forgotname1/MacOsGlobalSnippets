//
//  AppDelegate.swift
//  hotKeyP2Pv.2
//
//  Created by Илья Моторов on 18/11/2568 BE.
//

import Cocoa
import SwiftUI

class AppDelegate: NSObject, NSApplicationDelegate {
    
    var statusItem: NSStatusItem!
    var storage = TemplateStorage()   // наше хранилище
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        
        // Создаём иконку в статус-баре
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        
        if let button = statusItem.button {
            button.image = NSImage(systemSymbolName: "square.on.square", accessibilityDescription: nil)
        }
        
        updateMenu()
    }
    
    /// Создание меню при клике на иконку
    func updateMenu() {
        let menu = NSMenu()
        
        if storage.templates.isEmpty {
            let empty = NSMenuItem(title: "Нет шаблонов", action: nil, keyEquivalent: "")
            empty.isEnabled = false
            menu.addItem(empty)
        } else {
            for template in storage.templates {
                let item = NSMenuItem(
                    title: template.text,
                    action: #selector(copyTemplate(_:)),
                    keyEquivalent: ""
                )
                item.representedObject = template
                menu.addItem(item)
            }
        }
        
        menu.addItem(NSMenuItem.separator())
        
        menu.addItem(NSMenuItem(
            title: "Открыть приложение",
            action: #selector(openMainWindow),
            keyEquivalent: "")
        )
        
        statusItem.menu = menu
    }
    
    /// Копируем текст шаблона
    @objc func copyTemplate(_ sender: NSMenuItem) {
        if let template = sender.representedObject as? Template {
            PasteboardService.copy(template.text)
        }
    }
    
    /// Открыть главное окно SwiftUI
    @objc func openMainWindow() {
        NSApplication.shared.activate(ignoringOtherApps: true)
    }
}
