# Demo host integration

Add the built `TQTMod.framework` to the demo app's **Frameworks, Libraries, and Embedded Content** and select **Embed & Sign**. Import `TQTMod` in Swift and call `TQTBootstrap.shared().install(in: window)` after the window is visible.

The framework is not injected into another app. The host app explicitly links and loads it.
