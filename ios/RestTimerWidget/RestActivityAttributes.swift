import ActivityKit
import Foundation

/// Shared by the app (which starts and updates the activity) and the widget
/// extension (which draws it). All copy arrives already localized from
/// Flutter, so the extension needs no strings of its own.
@available(iOS 16.1, *)
struct RestActivityAttributes: ActivityAttributes {
  public struct ContentState: Codable, Hashable {
    /// When the rest ends; nil while lifting (or paused).
    var restEndsAt: Date?
    var title: String
    var subtitle: String
    var setsDone: Int
    var setsTotal: Int
  }

  var workoutName: String
}
