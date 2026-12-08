import SwiftUI
import WidgetKit

/// Home Screen widget: today's calories, protein, workout and streak.
/// The app writes the numbers into the shared app group
/// (lib/core/providers/home_widget_sync.dart); this only reads them.
private let appGroup = "group.com.silveroaktech.thrive"

private let accent = Color(red: 0xD0 / 255, green: 0x66 / 255, blue: 0x43 / 255)
private let cream = Color(red: 0xF3 / 255, green: 0xEE / 255, blue: 0xE7 / 255)
private let muted = Color(red: 0xA3 / 255, green: 0x9A / 255, blue: 0x8F / 255)
private let track = Color(red: 0x33 / 255, green: 0x2E / 255, blue: 0x29 / 255)
private let charcoal = Color(red: 0x14 / 255, green: 0x12 / 255, blue: 0x10 / 255)

struct TodayEntry: TimelineEntry {
  let date: Date
  let kcalConsumed: Int?
  let kcalGoal: Int?
  let proteinConsumed: Int?
  let proteinGoal: Int?
  let workout: String
  let streak: Int
  let labelKcalLeft: String
  let labelProtein: String
  let labelStreak: String

  static let placeholder = TodayEntry(
    date: Date(), kcalConsumed: 1450, kcalGoal: 2300, proteinConsumed: 95, proteinGoal: 150,
    workout: "Push Day", streak: 4, labelKcalLeft: "kcal left", labelProtein: "Protein", labelStreak: "day streak")

  var kcalLeft: Int? {
    guard let goal = kcalGoal, let eaten = kcalConsumed else { return nil }
    return max(goal - eaten, 0)
  }

  var kcalProgress: Double {
    guard let goal = kcalGoal, goal > 0, let eaten = kcalConsumed else { return 0 }
    return min(Double(eaten) / Double(goal), 1)
  }

  var proteinProgress: Double {
    guard let goal = proteinGoal, goal > 0, let eaten = proteinConsumed else { return 0 }
    return min(Double(eaten) / Double(goal), 1)
  }
}

struct TodayProvider: TimelineProvider {
  func placeholder(in context: Context) -> TodayEntry { .placeholder }

  func getSnapshot(in context: Context, completion: @escaping (TodayEntry) -> Void) {
    completion(context.isPreview ? .placeholder : load())
  }

  func getTimeline(in context: Context, completion: @escaping (Timeline<TodayEntry>) -> Void) {
    // The app pushes updates as things change; refresh after midnight so
    // yesterday's numbers don't linger.
    let tomorrow = Calendar.current.startOfDay(for: Date().addingTimeInterval(86_400))
    completion(Timeline(entries: [load()], policy: .after(tomorrow)))
  }

  private func load() -> TodayEntry {
    let d = UserDefaults(suiteName: appGroup)
    func int(_ key: String) -> Int? { d?.object(forKey: key) as? Int }
    // Numbers saved on an earlier day are stale.
    let updatedMs = d?.object(forKey: "updated_at") as? Int ?? 0
    let updated = Date(timeIntervalSince1970: Double(updatedMs) / 1000)
    let fresh = Calendar.current.isDateInToday(updated)
    return TodayEntry(
      date: Date(),
      kcalConsumed: fresh ? int("kcal_consumed") ?? 0 : 0,
      kcalGoal: int("kcal_goal"),
      proteinConsumed: fresh ? int("protein_consumed") ?? 0 : 0,
      proteinGoal: int("protein_goal"),
      workout: d?.string(forKey: "workout_title") ?? "GainStack",
      streak: int("streak") ?? 0,
      labelKcalLeft: d?.string(forKey: "label_kcal_left") ?? "kcal left",
      labelProtein: d?.string(forKey: "label_protein") ?? "Protein",
      labelStreak: d?.string(forKey: "label_streak") ?? "day streak"
    )
  }
}

private struct Ring: View {
  let progress: Double
  var body: some View {
    ZStack {
      Circle().stroke(track, lineWidth: 7)
      Circle()
        .trim(from: 0, to: progress)
        .stroke(accent, style: StrokeStyle(lineWidth: 7, lineCap: .round))
        .rotationEffect(.degrees(-90))
    }
  }
}

private struct Bar: View {
  let progress: Double
  var body: some View {
    GeometryReader { geo in
      ZStack(alignment: .leading) {
        Capsule().fill(track)
        Capsule().fill(accent).frame(width: geo.size.width * progress)
      }
    }
    .frame(height: 5)
  }
}

struct TodayWidgetView: View {
  @Environment(\.widgetFamily) var family
  let entry: TodayEntry

  var body: some View {
    Group {
      if family == .systemMedium { medium } else { small }
    }
    .widgetBackground(charcoal)
  }

  private var calories: some View {
    ZStack {
      Ring(progress: entry.kcalProgress)
      VStack(spacing: 0) {
        Text(entry.kcalLeft.map(String.init) ?? "–")
          .font(.system(size: 20, weight: .bold).monospacedDigit())
          .foregroundColor(cream)
          .minimumScaleFactor(0.6)
        Text(entry.labelKcalLeft).font(.system(size: 9)).foregroundColor(muted).lineLimit(1)
      }
      .padding(8)
    }
  }

  private var protein: some View {
    VStack(alignment: .leading, spacing: 4) {
      HStack {
        Text(entry.labelProtein).font(.caption2).foregroundColor(muted)
        Spacer()
        Text("\(entry.proteinConsumed ?? 0)/\(entry.proteinGoal ?? 0) g")
          .font(.caption2.monospacedDigit())
          .foregroundColor(cream)
      }
      Bar(progress: entry.proteinProgress)
    }
  }

  private var small: some View {
    VStack(alignment: .leading, spacing: 8) {
      calories.frame(maxWidth: .infinity, maxHeight: .infinity)
      protein
    }
  }

  private var medium: some View {
    HStack(spacing: 16) {
      calories.frame(width: 110, height: 110)
      VStack(alignment: .leading, spacing: 10) {
        Text(entry.workout.uppercased())
          .font(.caption.weight(.semibold))
          .foregroundColor(accent)
          .lineLimit(1)
        protein
        HStack(alignment: .firstTextBaseline, spacing: 4) {
          Text("\(entry.streak)").font(.title3.weight(.bold).monospacedDigit()).foregroundColor(cream)
          Text(entry.labelStreak).font(.caption).foregroundColor(muted)
        }
      }
    }
  }
}

private extension View {
  /// containerBackground is required from iOS 17; earlier systems use the
  /// view's own background.
  @ViewBuilder func widgetBackground(_ color: Color) -> some View {
    if #available(iOS 17.0, *) {
      containerBackground(color, for: .widget)
    } else {
      padding().background(color)
    }
  }
}

struct TodayWidget: Widget {
  var body: some WidgetConfiguration {
    StaticConfiguration(kind: "TodayWidget", provider: TodayProvider()) { entry in
      TodayWidgetView(entry: entry)
    }
    .configurationDisplayName("GainStack")
    .supportedFamilies([.systemSmall, .systemMedium])
  }
}
