//
//  homeWidget.swift
//  homeWidget
//
//  Created by Gustav Brochmann on 2026-01-22.
//

import WidgetKit
import SwiftUI

// MARK: - Data Service
struct WidgetData {
    let completed: Int
    let total: Int
}

struct DataService {
    static let appGroupId = "group.altuHomeWidget"
    static let dataKey = "widgetData"
    
    static func fetchData() -> WidgetData {
        let defaults = UserDefaults(suiteName: appGroupId)
        if let dataString = defaults?.string(forKey: dataKey) {
            let components = dataString.split(separator: "/")
            if components.count == 2,
               let completed = Int(components[0]),
               let total = Int(components[1]) {
                return WidgetData(completed: completed, total: total)
            }
        }
        return WidgetData(completed: 0, total: 0)
    }

    static func fetchImage(named name: String) -> UIImage? {
        let fileManager = FileManager.default
        guard let container = fileManager.containerURL(forSecurityApplicationGroupIdentifier: appGroupId) else {
            return nil
        }
        
        // Check home_widget subdirectory first (default for plugin)
        let hwPath = container.appendingPathComponent("home_widget").appendingPathComponent("\(name).png")
        if let image = UIImage(contentsOfFile: hwPath.path) {
            return image
        }
        
        // Fallback to root
        let path = container.appendingPathComponent("\(name).png")
        return UIImage(contentsOfFile: path.path)
    }
}

struct Provider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), configuration: ConfigurationAppIntent(), data: WidgetData(completed: 3, total: 5))
    }

    func snapshot(for configuration: ConfigurationAppIntent, in context: Context) async -> SimpleEntry {
        let data = DataService.fetchData()
        return SimpleEntry(date: Date(), configuration: configuration, data: data)
    }
    
    func timeline(for configuration: ConfigurationAppIntent, in context: Context) async -> Timeline<SimpleEntry> {
        let data = DataService.fetchData()
        // Create a timeline that refreshes immediately if triggered, or stays current
        let entry = SimpleEntry(date: Date(), configuration: configuration, data: data)
        return Timeline(entries: [entry], policy: .atEnd)
    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
    let configuration: ConfigurationAppIntent
    let data: WidgetData
}

struct homeWidgetEntryView : View {
    var entry: Provider.Entry
    @Environment(\.widgetFamily) var family
    
    // Theme Colors
    let retroGreen = Color(red: 0/255, green: 255/255, blue: 0/255)
    let retroBlack = Color(red: 26/255, green: 26/255, blue: 26/255)
    let retroDarkGrey = Color(red: 34/255, green: 34/255, blue: 34/255)

    var body: some View {
        switch family {
        case .accessoryCircular:
            if let image = DataService.fetchImage(named: "lock_screen_chart") {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .widgetLabel {
                        Text("\(entry.data.completed)/\(entry.data.total)")
                    }
                    .containerBackground(.fill.tertiary, for: .widget)
            } else {
                Gauge(value: Double(entry.data.completed), in: 0...Double(max(entry.data.total, 1))) {
                    Text("Goals")
                } currentValueLabel: {
                    Text("\(entry.data.completed)")
                }
                .gaugeStyle(.accessoryCircular)
                .containerBackground(.fill.tertiary, for: .widget)
            }
            
        default:
            ZStack {
                // Background is handled by containerBackground
                
                VStack(spacing: 8) {
                    Text("DAILY GOALS")
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundColor(retroGreen)
                        .tracking(1.0)
                    
                    ZStack {
                        // Track
                        Circle()
                            .stroke(retroDarkGrey, lineWidth: 8)
                        
                        // Progress
                        Circle()
                            .trim(from: 0, to: entry.data.total > 0 ? CGFloat(entry.data.completed) / CGFloat(entry.data.total) : 0)
                            .stroke(
                                retroGreen,
                                style: StrokeStyle(lineWidth: 8, lineCap: .butt)
                            )
                            .rotationEffect(.degrees(-90))
                        
                        // Center Text
                        VStack(spacing: 0) {
                            if entry.data.total > 0 {
                                Text("\(Int((Double(entry.data.completed) / Double(entry.data.total)) * 100))%")
                                    .font(.system(size: 14, weight: .bold, design: .monospaced))
                                    .foregroundColor(.white)
                            } else {
                                Text("--")
                                    .font(.system(size: 14, weight: .bold, design: .monospaced))
                                    .foregroundColor(.white)
                            }
                            
                            Text("\(entry.data.completed)/\(entry.data.total)")
                                .font(.system(size: 9, design: .monospaced))
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(4)
                }
            }
            .containerBackground(retroBlack, for: .widget)
        }
    }
}

struct homeWidget: Widget {
    // IMPORTANT: Matching the name used in Dart's HomeWidget.updateWidget
    let kind: String = "GameLifeWidget"

    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: kind, intent: ConfigurationAppIntent.self, provider: Provider()) { entry in
            homeWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Your Progress")
        .description("Track your daily GameLife goals.")
        .supportedFamilies([.systemSmall, .accessoryCircular])
    }
}

extension ConfigurationAppIntent {
    fileprivate static var smiley: ConfigurationAppIntent {
        let intent = ConfigurationAppIntent()
        intent.favoriteEmoji = "😀"
        return intent
    }
    
    fileprivate static var starEyes: ConfigurationAppIntent {
        let intent = ConfigurationAppIntent()
        intent.favoriteEmoji = "🤩"
        return intent
    }
}

#Preview(as: .systemSmall) {
    homeWidget()
} timeline: {
    SimpleEntry(date: .now, configuration: .smiley, data: WidgetData(completed: 2, total: 5))
    SimpleEntry(date: .now, configuration: .starEyes, data: WidgetData(completed: 5, total: 5))
}
