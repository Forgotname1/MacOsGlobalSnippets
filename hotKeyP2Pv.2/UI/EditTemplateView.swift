//
//  EditTemplateView.swift
//  hotKeyP2Pv.2
//
//  Created by Илья Моторов on 16/11/2568 BE.
//

import SwiftUI

/// Экран редактирования существующего шаблона.
/// Очень похож на AddTemplateView, но тут ошибки заменить существующий объект.
struct EditTemplateView: View {

    @ObservedObject var storage: TemplateStorage
    
    /// Конкретный шаблон, который мы редактируем
    @State var template: Template
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            Text("Редактировать шаблон")
                .font(.title)
                .bold()
            
            TextField("Текст шаблона", text: $template.text, axis: .vertical)
                .textFieldStyle(.roundedBorder)
                .lineLimit(5...10)
            
            TextField("Комментарий", text: $template.comment)
                .textFieldStyle(.roundedBorder)
            
            Spacer()
            
            Button(action: saveChanges) {
                Text("Сохранить изменения")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
        }
        .padding(24)
        .frame(minWidth: 400, minHeight: 300)
    }
    
    /// Обновляем выбранный шаблон в хранилище
    private func saveChanges() {
        storage.update(template)
        dismiss()
    }
}

#Preview {
    EditTemplateView(storage: TemplateStorage(), template: Template(text: "Пример", comment: "Комментарий"))
}
