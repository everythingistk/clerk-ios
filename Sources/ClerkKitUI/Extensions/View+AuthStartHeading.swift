//
//  View+AuthStartHeading.swift
//  Clerk
//
//  Spacious's copy of clerk-ios (everythingistk/clerk-ios) adds this file and
//  two properties in AuthStartView. Clerk itself has no way to set these lines
//  (checked up to 1.8.0). See SPACIOUS.md.
//

#if os(iOS) || os(macOS)

import SwiftUI

extension EnvironmentValues {
  @Entry var clerkAuthStartTitle: String?
  @Entry var clerkAuthStartSubtitle: String?
}

extension View {
  /// Replaces the heading and the line under it on the first auth screen.
  ///
  /// Without it, the screen says "Continue to" plus the app's name and
  /// "Welcome! Sign in to continue" (or sign-up mode's own lines). Pass nil
  /// for either to keep Clerk's own line, or an empty subtitle to leave the
  /// line under the heading out.
  ///
  /// - Parameters:
  ///   - title: The heading.
  ///   - subtitle: The line under the heading; empty leaves it out.
  /// - Returns: A view whose first auth screen shows these lines.
  public func clerkAuthStartHeading(title: String?, subtitle: String?) -> some View {
    environment(\.clerkAuthStartTitle, title)
      .environment(\.clerkAuthStartSubtitle, subtitle)
  }
}

#endif
