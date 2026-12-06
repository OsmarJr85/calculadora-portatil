#![cfg_attr(
  all(not(debug_assertions), target_os = "windows"),
  windows_subsystem = "windows"
)]

use tauri::Manager;

fn main() {
  tauri::Builder::default()
    .setup(|app| {
      let window = app.get_webview_window("main").unwrap();

      #[cfg(target_os = "windows")]
      {
        // Tenta estilo moderno, ignora erro no Windows 10
        use tauri::TitleBarStyle;
        let _ = window.set_title_bar_style(TitleBarStyle::Visible);
      }

      window.set_resizable(false).ok();
      window.set_maximizable(false).ok();
      window.center().ok();

      Ok(())
    })
    .run(tauri::generate_context!())
    .expect("Erro ao executar a calculadora portátil");
}