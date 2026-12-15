"""Creates a new app from apps/_Template.

Usage: python scripts/new_app.py <AppName> "<Home-screen name>" [--ci]

  AppName           CamelCase folder/target name, e.g. CountdownDays
  Home-screen name  short display name (about 12 characters max), e.g. "Countdown"
  --ci              don't register the app in the CI files (used by the template check)

It copies the template, renames __APP__/__DISPLAY__/__BUNDLE__, generates the
translations, and (without --ci) adds the app to .github/workflows/build.yml and
codemagic.yaml. The template already has a placeholder icon, so Pillow is optional.
"""

import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TEMPLATE = ROOT / "apps" / "_Template"
TEXT_SUFFIXES = {".swift", ".yml", ".py", ".md"}


def fail(message: str) -> None:
    sys.exit(f"new_app: {message}")


def copy_template(app: str, display: str, target: Path) -> None:
    tokens = {"__APP__": app, "__DISPLAY__": display, "__BUNDLE__": app.lower()}
    shutil.copytree(TEMPLATE, target, ignore=shutil.ignore_patterns("Resources", "icon-preview.png"))
    # Rename files and folders that contain tokens (deepest first).
    for path in sorted(target.rglob("*"), key=lambda p: len(p.parts), reverse=True):
        if "__APP__" in path.name:
            path.rename(path.with_name(path.name.replace("__APP__", app)))
    for path in target.rglob("*"):
        if path.is_file() and path.suffix in TEXT_SUFFIXES:
            text = path.read_text(encoding="utf-8")
            for token, value in tokens.items():
                text = text.replace(token, value)
            path.write_text(text, encoding="utf-8")


def register_in_ci(app: str) -> None:
    workflow = ROOT / ".github" / "workflows" / "build.yml"
    text = workflow.read_text(encoding="utf-8")
    match = re.search(r"app: \[(.*?)\]", text)
    if not match:
        fail("couldn't find the app matrix in build.yml")
    apps = [a.strip() for a in match.group(1).split(",") if a.strip()]
    if app not in apps:
        apps.append(app)
        text = text[:match.start()] + f"app: [{', '.join(apps)}]" + text[match.end():]
        workflow.write_text(text, encoding="utf-8")

    codemagic = ROOT / "codemagic.yaml"
    text = codemagic.read_text(encoding="utf-8")
    if f"bash scripts/ci-build.sh {app}\n" not in text:
        block = (
            f"  {app.lower()}:\n"
            f"    name: {app} (iPhone + Mac + tests)\n"
            f"    <<: *mac\n"
            f"    scripts:\n"
            f"      - name: Build, test and package {app}\n"
            f"        script: bash scripts/ci-build.sh {app}\n"
            f"    artifacts:\n"
            f"      - apps/{app}/{app}-iOS-simulator.zip\n\n"
        )
        marker = "  starter:\n"
        text = text.replace(marker, block + marker) if marker in text else text.rstrip() + "\n\n" + block
        codemagic.write_text(text, encoding="utf-8")


def main() -> None:
    args = [a for a in sys.argv[1:] if a != "--ci"]
    ci_only = "--ci" in sys.argv[1:]
    if len(args) != 2:
        fail('usage: python scripts/new_app.py <AppName> "<Home-screen name>" [--ci]')
    app, display = args
    if not re.fullmatch(r"[A-Z][A-Za-z0-9]{2,40}", app):
        fail("AppName must be CamelCase letters/digits, e.g. CountdownDays")
    if not display.strip() or len(display) > 20:
        fail("home-screen name must be 1-20 characters (about 12 fits without being cut off)")
    target = ROOT / "apps" / app
    if target.exists():
        fail(f"apps/{app} already exists")

    copy_template(app, display, target)
    subprocess.run([sys.executable, str(ROOT / "scripts" / "gen_strings.py"), app], check=True)
    if not ci_only:
        register_in_ci(app)

    print(f"Created apps/{app} ({display}).")
    if not ci_only:
        print("Next: write SPEC.md, rename Item to the app's own model, replace the placeholder icon,")
        print("add strings to l10n/strings.py and rerun gen_strings.py, then push: CI builds it.")


if __name__ == "__main__":
    main()
