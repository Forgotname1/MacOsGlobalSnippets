import Foundation
import Combine   // <- добавили, тут живёт ObservableObject и @Published

/// Простое хранилище шаблонов.
/// Для MVP: храню массив Template в UserDefaults.
final class TemplateStorage: ObservableObject {   // <- именно class, не struct
    
    // @Published говорит SwiftUI/Combine:
    // "если массив templates поменяется — сообщи всем подписчикам"
    @Published private(set) var templates: [Template] = []
    
    private let key = "templates_storage_key_v1"
    
    init() {
        load()
    }
    
    /// Загружаю список шаблонов из UserDefaults
    func load() {
        guard let data = UserDefaults.standard.data(forKey: key) else {
            templates = []
            return
        }
        
        if let decoded = try? JSONDecoder().decode([Template].self, from: data) {
            self.templates = decoded
        } else {
            self.templates = []
        }
    }
    
    /// Сохраняю текущий список шаблонов в UserDefaults
    func save() {
        if let data = try? JSONEncoder().encode(templates) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
    /// Добавить новый шаблон
    func add(_ template: Template) {
        templates.append(template)
        save()
    }
    
    /// Удалить шаблон
    func remove(_ template: Template) {
        templates.removeAll { $0.id == template.id }
        save()
    }
    
    /// Обновить существующий шаблон
    func update(_ template: Template) {
        if let index = templates.firstIndex(where: { $0.id == template.id }) {
            templates[index] = template
            save()
        }
    }
}
