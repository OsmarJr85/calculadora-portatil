use tauri::Manager;

#[cfg_attr(mobile, tauri::mobile_entry_point)]
pub fn run() {
  tauri::Builder::default()
    .setup(|app| {
      if cfg!(debug_assertions) {
        app.handle().plugin(
          tauri_plugin_log::Builder::default()
            .level(log::LevelFilter::Info)
            .build(),
        )?;
      }

      // Configure window based on platform
      let window = app.get_webview_window("main").unwrap();

      #[cfg(target_os = "android")]
      {
        // Mobile: fullscreen handled by config, just ensure resizable
        window.set_resizable(true).ok();
      }

      #[cfg(target_os = "windows")]
      {
        // Desktop: fixed size 320x700, centered, with decorations
        window.set_size(tauri::Size::Physical(tauri::PhysicalSize::new(320, 700))).ok();
        window.set_resizable(false).ok();
        window.set_center().ok();
        window.set_minimizable(true).ok();
        window.set_maximizable(false).ok();
      }

      Ok(())
    })
    .run(tauri::generate_context!())
    .expect("error while building tauri application");
}