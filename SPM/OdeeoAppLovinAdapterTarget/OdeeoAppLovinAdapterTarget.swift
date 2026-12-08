//
//  OdeeoAppLovinAdapterTarget.swift
//  OdeeoAppLovinAdapter
//
//  Copyright © 2026 Odeeo. All rights reserved.
//

// SwiftPM requires every non-binary target to own at least one source file. This target
// exists only to attach the OdeeoSDK dependency to the OdeeoAppLovinAdapter binary
// target, which SwiftPM does not allow on `.binaryTarget` itself. It vends no API: MAX
// loads the adapter through the Objective-C runtime, not through an import.
