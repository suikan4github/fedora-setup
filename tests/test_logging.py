import os
from pathlib import Path
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[1]
FUNCTIONS = ROOT / "lib/configure-fedora-functions.sh"


class LoggingTest(unittest.TestCase):
    def test_functions_keep_logging_after_directory_changes(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            start = root / "starting directory"
            download = root / "downloads"
            project = download / "u9311-acpi-patch-fedora"
            start.mkdir()
            project.mkdir(parents=True)
            bin_dir = root / "bin"
            bin_dir.mkdir()
            xdg_user_dir = bin_dir / "xdg-user-dir"
            xdg_user_dir.write_text('#!/bin/sh\nprintf "%s\\n" "$DOWNLOAD_DIR"\n')
            xdg_user_dir.chmod(0o755)
            build = project / "build-and-install.sh"
            build.write_text("#!/bin/sh\nexit 0\n")
            build.chmod(0o755)
            log = start / "log.txt"
            result = subprocess.run(
                [
                    "sh",
                    "-c",
                    '''
                    . "$1"
                    wget() { return 0; }
                    sudo() { return 0; }
                    git() { return 0; }
                    FUJITSU_11TH_GEN_INTEL=true
                    install_fingerprint
                    apply_acpi_patch
                    ''',
                    "sh",
                    str(FUNCTIONS),
                ],
                cwd=start,
                env={
                    **os.environ,
                    "PATH": f"{bin_dir}:{os.environ['PATH']}",
                    "LOG_FILE": str(log),
                    "DOWNLOAD_DIR": str(download),
                },
                capture_output=True,
                text=True,
            )
            self.assertEqual(result.returncode, 0, result.stderr)
            contents = log.read_text()
            self.assertIn("Fingerprint driver installation completed", contents)
            self.assertIn("Fingerprint authentication feature enabled successfully", contents)
            self.assertIn("ACPI patch applied successfully", contents)
            self.assertFalse((download / "log.txt").exists())

    def test_setup_exports_original_directory_log_path(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            start = root / "starting directory"
            target = root / "changed directory"
            script_dir = root / "script"
            bin_dir = root / "bin"
            for directory in (start, target, script_dir / "lib", bin_dir):
                directory.mkdir(parents=True)
            script = script_dir / "setup-system.sh"
            script.write_text((ROOT / "setup-system.sh").read_text())
            (script_dir / "lib/configure-fedora-functions.sh").write_text(
                """
                install_fcitx5_and_mozc() { :; }
                install_firefox_for_kinoite() { :; }
                setup_swapfile_with_zswap() { :; }
                install_and_configure_bitwarden() { :; }
                install_vscode() { :; }
                install_tailscale() { :; }
                modify_user_places() { :; }
                extend_grub_timeout() { :; }
                install_charge_limit_service() { :; }
                install_fingerprint() {
                    cd "$TARGET_DIR" || return 1
                    sh -c 'printf "%s\\n" "$LOG_FILE"' >> "$LOG_FILE"
                }
                apply_acpi_patch() { :; }
                """
            )
            commands = {
                "awk": '#!/bin/sh\ncase "$*" in *"/proc/meminfo"*) echo 8 ;; *) exec /usr/bin/awk "$@" ;; esac\n',
                "flatpak": '#!/bin/sh\n[ "$1" != remotes ] || echo flathub\n',
                "sudo": "#!/bin/sh\nexit 0\n",
                "sleep": '#!/bin/sh\n[ "$1" != 60 ] || exec /bin/sleep 0.05\n',
                "xdg-user-dirs-update": "#!/bin/sh\nexit 0\n",
            }
            for name, contents in commands.items():
                command = bin_dir / name
                command.write_text(contents)
                command.chmod(0o755)
            log = start / "log.txt"
            log.write_text("old contents\n")
            result = subprocess.run(
                ["sh", str(script)],
                cwd=start,
                env={
                    **os.environ,
                    "PATH": f"{bin_dir}:{os.environ['PATH']}",
                    "TARGET_DIR": str(target),
                    "LOG_FILE": str(target / "ignored.txt"),
                },
                capture_output=True,
                text=True,
                timeout=10,
            )
            self.assertEqual(result.returncode, 0, result.stderr)
            contents = log.read_text()
            self.assertNotIn("old contents", contents)
            self.assertIn(f"{log}\n", contents)
            self.assertIn("All installation and modification steps completed", contents)
            self.assertIn(str(log), result.stdout)
            self.assertFalse((target / "log.txt").exists())
            self.assertFalse((target / "ignored.txt").exists())


if __name__ == "__main__":
    unittest.main()
