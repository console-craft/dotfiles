"""Write a Gruvcraft desktop import with its companion wallpaper embedded."""

import base64
import json
from pathlib import Path

theme_path = Path(__file__).with_name("t3code-gruvcraft.json")
theme = json.loads(theme_path.read_text(encoding="utf-8"))
wallpaper = base64.b64encode(theme_path.with_suffix(".webp").read_bytes()).decode("ascii")
background = "var(--theme-background-image)"
if theme["css"].count(background) != 1:
    raise SystemExit("Expected one wallpaper reference in the Gruvcraft CSS.")

theme["css"] = theme["css"].replace(background, f'url("data:image/webp;base64,{wallpaper}")')
print(json.dumps(theme, indent=2, ensure_ascii=False))
