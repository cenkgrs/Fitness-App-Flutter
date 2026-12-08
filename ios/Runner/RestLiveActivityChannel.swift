import ActivityKit
import Flutter
import Foundation

/// Method channel behind lib/core/services/live_activity_service.dart:
/// start / update / end the rest-timer Live Activity. Quietly does nothing
/// below iOS 16.2 or when the user has Live Activities turned off.
enum RestLiveActivityChannel {
  static func register(with messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "gainstack/live_activity", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      guard #available(iOS 16.2, *) else {
        result(nil)
        return
      }
      let args = call.arguments as? [String: Any] ?? [:]
      switch call.method {
      case "start":
        RestLiveActivityController.start(workoutName: args["workoutName"] as? String ?? "", state: state(from: args))
      case "update":
        RestLiveActivityController.update(state(from: args))
      case "end":
        RestLiveActivityController.end()
      default:
        result(FlutterMethodNotImplemented)
        return
      }
      result(nil)
    }
  }

  @available(iOS 16.2, *)
  private static func state(from args: [String: Any]) -> RestActivityAttributes.ContentState {
    let endsAtMs = args["restEndsAtMs"] as? Double
    return RestActivityAttributes.ContentState(
      restEndsAt: endsAtMs.map { Date(timeIntervalSince1970: $0 / 1000) },
      title: args["title"] as? String ?? "",
      subtitle: args["subtitle"] as? String ?? "",
      setsDone: args["setsDone"] as? Int ?? 0,
      setsTotal: args["setsTotal"] as? Int ?? 0
    )
  }
}

@available(iOS 16.2, *)
private enum RestLiveActivityController {
  static var current: Activity<RestActivityAttributes>?

  static func start(workoutName: String, state: RestActivityAttributes.ContentState) {
    guard ActivityAuthorizationInfo().areActivitiesEnabled else { return }
    // One workout at a time: drop leftovers from a previous run.
    for activity in Activity<RestActivityAttributes>.activities {
      Task { await activity.end(nil, dismissalPolicy: .immediate) }
    }
    current = try? Activity.request(
      attributes: RestActivityAttributes(workoutName: workoutName),
      content: ActivityContent(state: state, staleDate: nil)
    )
  }

  static func update(_ state: RestActivityAttributes.ContentState) {
    guard let activity = current else { return }
    Task { await activity.update(ActivityContent(state: state, staleDate: nil)) }
  }

  static func end() {
    guard let activity = current else { return }
    current = nil
    Task { await activity.end(nil, dismissalPolicy: .immediate) }
  }
}
