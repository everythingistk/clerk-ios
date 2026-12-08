# Spacious's copy of clerk-ios

This fork exists for one change: the app can set the heading and the line under
it on the first auth screen, which upstream Clerk draws from its own strings.

- `Sources/ClerkKitUI/Extensions/View+AuthStartHeading.swift` adds
  `clerkAuthStartHeading(title:subtitle:)`.
- `Sources/ClerkKitUI/Components/Auth/AuthStartView.swift` reads it in
  `titleString` and `subtitleString`, falling back to Clerk's own lines, and
  leaves the second line out when the app passes an empty one.

Branch `spacious/1.3.7` is Clerk's tag 1.3.7 plus that change. To move to a newer
Clerk release, branch from its tag, cherry-pick the change, push, and point the
app's package pin at the new commit.
