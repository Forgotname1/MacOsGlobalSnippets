//
//  TemplateListView.swift.swift
//  hotKeyP2Pv.2
//
//  Created by Илья Моторов on 16/11/2568 BE.
//

import SwiftUI
import AppKit


/// Главный экран — список всех шаблонов.
/// Здесь мы показываем все сниппеты, которые есть в хранилище,
/// и кнопку "плюс" — чтобы добавить новый.
struct TemplateListView: View {
    
    /// Хранилище шаблонов
    @StateObject private var storage = TemplateStorage()
    @State private var selectedTemplate: Template? = nil
    @State private var isShowingEditSheet: Bool = false
    
    /// Показывать ли модальное окно добавления
    @State private var isShowingAddSheet = false
    
    var body: some View {
        NavigationView {
            List {
                // Если нет шаблонов — показываем подсказку
                if storage.templates.isEmpty {
                    Text("Нет шаблонов. Нажми + чтобы добавить.")
                        .foregroundColor(.secondary)
                } else {
                    ForEach(storage.templates) { template in
                        Button(action: {
                            PasteboardService.copy(template.text)   // ← КОПИРУЕМ
                            selectedTemplate = template  // ← ОТКРЫВАЕМ РЕДАКТИРОВАНИЕ
                            isShowingEditSheet = true
                        }) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(template.text)
                                    .font(.headline)
                                if !template.comment.isEmpty {
                                    Text(template.comment)
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                        .buttonStyle(.plain)
                    }
                    .onDelete(perform: deleteTemplates)
                }
            }
            .navigationTitle("Мои шаблоны")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button(action: { isShowingAddSheet = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $isShowingAddSheet) {
                AddTemplateView(storage: storage)
            }
            .sheet(item: $selectedTemplate) { template in
                EditTemplateView(storage: storage, template: template)
            }
        }
    }
    
    /// Удаление шаблонов свайпом или кнопкой Delete
    private func deleteTemplates(at offsets: IndexSet) {
        offsets.map { storage.templates[$0] }
            .forEach { storage.remove($0) }
    }
    private func copyToPasteboard(_ template: Template) {
        let pb = NSPasteboard.general
        pb.clearContents()
        pb.setString(template.text, forType: .string)
    }
}

#Preview {
    TemplateListView()
}
/// Копирую текст выбранного шаблона в буфер обмена.
/// Представь: взяли нужный карандаш, переписали текст на стикер, прилепили куда надо.


