import { mountConsole } from "./console_shell_boot";
import "../../styles.css";

const el = document.getElementById("root");
if (!el) {
  throw new Error("BootError: #root missing");
}
mountConsole(el);
