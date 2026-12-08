import ActivityKit
import SwiftUI
import WidgetKit

private let accent = Color(red: 0xD0 / 255, green: 0x66 / 255, blue: 0x43 / 255)
private let cream = Color(red: 0xF3 / 255, green: 0xEE / 255, blue: 0xE7 / 255)
private let muted = Color(red: 0xA3 / 255, green: 0x9A / 255, blue: 0x8F / 255)
private let charcoal = Color(red: 0x14 / 255, green: 0x12 / 255, blue: 0x10 / 255)

/// Rest countdown on the Lock Screen and in the Dynamic Island. The timer
/// is date-based, so it stays right while the app is suspended.
struct RestTimerLiveActivity: Widget {
  var body: some WidgetConfiguration {
    ActivityConfiguration(for: RestActivityAttributes.self) { context in
      LockScreenView(context: context)
        .activityBackgroundTint(charcoal)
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
