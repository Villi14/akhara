#include <gtk/gtk.h>

#include "my_application.h"

int main(int argc, char** argv) {
  // Prefer X11 (XWayland on a Wayland desktop). On GNOME Wayland with the
  // NVIDIA driver the native Wayland window intermittently stops presenting
  // frames — the app keeps running but the picture freezes until the window
  // is minimised and restored. Wayland stays as the fallback where there is
  // no X server, and GDK_BACKEND in the environment still overrides this.
  gdk_set_allowed_backends("x11,wayland");

  g_autoptr(MyApplication) app = my_application_new();
  return g_application_run(G_APPLICATION(app), argc, argv);
}
