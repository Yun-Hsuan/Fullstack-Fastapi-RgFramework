import "../../styles.css";
import { mountAdmin } from "./admin_shell_boot";

const el = document.getElementById("root");
if (el) {
  mountAdmin(el);
}
