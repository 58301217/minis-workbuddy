//
//  ToolbarVisibilityPriority.swift
//  Minis
//
//  [UI-261024-01] Toolbar item priorities, applied where the OS has them.
//
//  NOTE (1.16 port): `ToolbarItemVisibilityPriority` and
//  `ToolbarContent.visibilityPriority(_:)` are iOS 27 SDK APIs. This build
//  uses the iOS 26 SDK, which does not declare them, so the availability
//  branch below cannot be type-checked. Priorities therefore degrade to a
//  no-op: every system keeps its usual toolbar behaviour. On iOS 27+ devices
//  the only difference is that overflow ordering falls back to the system's
//  default instead of the priorities passed at the call sites.
//

import SwiftUI

/// [UI-261024-01] Which toolbar items stay visible when the bar runs out of
/// room - iPhone Duo's narrow outer screen, where iOS moves the toolbar into a
/// vertical strip, a compact window, a long title. Items that do not fit go
/// to the system's own overflow menu (by their Label titles), lowest priority
/// first. iOS 27 and later; earlier systems keep their usual behaviour.
enum MinisToolbarPriority {
    case low, standard, high
    /// Above every other item: the last to leave the bar.
    case highest
}

extension ToolbarContent {
    /// See `MinisToolbarPriority`. A no-op on the iOS 26 SDK build (see the
    /// note at the top of this file).
    @ToolbarContentBuilder
    func minisVisibilityPriority(_ priority: MinisToolbarPriority) -> some ToolbarContent {
        self
    }
}
