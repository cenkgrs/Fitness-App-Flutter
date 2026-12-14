import ActivityKit
import SwiftUI
import WidgetKit

// Olive palette: deep olive banner, cream text, light olive accent.
private let accent = Color(red: 0xC3 / 255, green: 0xCF / 255, blue: 0x9E / 255)
private let cream = Color(red: 0xEB / 255, green: 0xEB / 255, blue: 0xD8 / 255)
private let muted = Color(red: 0xB4 / 255, green: 0xBA / 255, blue: 0x9E / 255)
private let deepOlive = Color(red: 0x2C / 255, green: 0x35 / 255, blue: 0x1E / 255)

/// Rest countdown on the Lock Screen and in the Dynamic Island. The timer
/// is date-based, so it stays right while the app is suspended.
struct RestTimerLiveActivity: Widget {
  var body: some WidgetConfiguration {
    ActivityConfiguration(for: RestActivityAttributes.self) { context in
      LockScreenView(context: context)
        .activityBackgroundTint(deepOlive)
        .activitySystemActionForegroundColor(cream)
    } dynamicIsland: { context in
      DynamicIsland {
        DynamicIslandExpandedRegion(.leading) {
          Image(systemName: "dumbbell.fill").foregroundColor(accent).padding(.leading, 4)
        }
        DynamicIslandExpandedRegion(.trailing) {
          CountdownText(endsAt: context.state.restEndsAt)
            .font(.title2.monospacedDigit().weight(.semibold))
            .foregroundColor(cream)
            .padding(.trailing, 4)
        }
        DynamicIslandExpandedRegion(.bottom) {
          VStack(alignment: .leading, spacing: 6) {
            Text(context.state.title).font(.headline).foregroundColor(cream).lineLimit(1)
            Text(context.state.subtitle).font(.subheadline).foregroundColor(muted).lineLimit(1)
            RestProgress(endsAt: context.state.restEndsAt)
          }
          .frame(maxWidth: .infinity, alignment: .leading)
        }
      } compactLeading: {
        Image(systemName: "dumbbell.fill").foregroundColor(accent)
      } compactTrailing: {
        CountdownText(endsAt: context.state.restEndsAt)
          .font(.caption.monospacedDigit().weight(.semibold))
          .foregroundColor(accent)
          .frame(maxWidth: 44)
      } minimal: {
        Image(systemName: "dumbbell.fill").foregroundColor(accent)
      }
      .keylineTint(accent)
    }
  }
}

private struct LockScreenView: View {
  let context: ActivityViewContext<RestActivityAttributes>

  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      HStack(alignment: .firstTextBaseline) {
        Text(context.attributes.workoutName.uppercased())
          .font(.caption2.weight(.semibold))
          .foregroundColor(muted)
        Spacer()
        Text("\(context.state.setsDone)/\(context.state.setsTotal)")
          .font(.caption.monospacedDigit())
          .foregroundColor(muted)
      }
      HStack(alignment: .center) {
        VStack(alignment: .leading, spacing: 2) {
          Text(context.state.title).font(.headline).foregroundColor(cream).lineLimit(1)
          Text(context.state.subtitle).font(.subheadline).foregroundColor(muted).lineLimit(1)
        }
        Spacer()
        CountdownText(endsAt: context.state.restEndsAt)
          .font(.system(size: 34, weight: .semibold).monospacedDigit())
          .foregroundColor(cream)
      }
      RestProgress(endsAt: context.state.restEndsAt)
    }
    .padding(16)
  }
}

private struct CountdownText: View {
  let endsAt: Date?

  var body: some View {
    if let endsAt, endsAt > Date() {
      Text(timerInterval: Date()...endsAt, countsDown: true)
        .multilineTextAlignment(.trailing)
    } else {
      Image(systemName: "figure.strengthtraining.traditional")
    }
  }
}

private struct RestProgress: View {
  let endsAt: Date?

  var body: some View {
    if let endsAt, endsAt > Date() {
      ProgressView(timerInterval: Date()...endsAt, countsDown: true, label: { EmptyView() }, currentValueLabel: { EmptyView() })
        .tint(accent)
    }
  }
}
