//
//  AddTemplateView.swift
//  hotKeyP2Pv.2
//
//  Created by Илья Моторов on 16/11/2568 BE.
//

import SwiftUI

/// Экран добавления нового шаблона.
/// Открывается как sheet из TemplateListView.
struct AddTemplateView: View {
    
    /// Хранилище, куда мы добавим новый шаблон
    @ObservedObject var storage: TemplateStorage
    
    /// Поля, которые пользователь вводит
    @State private var text: String = ""
    @State private var comment: String = ""
    
    /// Доступ к системному dismiss (закрытие sheet)
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            Text("Новый шаблон")
                .font(.title)
                .bold()
            
            TextField("Текст шаблона", text: $text, axis: .vertical)
                .textFieldStyle(.roundedBorder)
                .lineLimit(5...10)
            
            TextField("Комментарий (необязательно)", text: $comment)
                .textFieldStyle(.roundedBorder)
            
            Spacer()
            
            Button(action: saveTemplate) {
                Text("Сохранить")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(text.isEmpty ? Color.gray : Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
            .disabled(text.isEmpty) // нельзя сохранить пустой шаблон
        }
        .padding(24)
        .frame(minWidth: 400, minHeight: 300)
    }
    
    /// Обрабатываем сохранение
    private func saveTemplate() {
        let template = Template(
            text: text,
            comment: comment
        )
        
        storage.add(template)
        dismiss() // закрываем окно
    }
}

#Preview {
    AddTemplateView(storage: TemplateStorage())
}
