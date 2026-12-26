import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

import update


class ReleaseTest(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.path = Path(tmp.name) / "aitc.rb"
        self.path.write_text(Path("Formula/aitc.rb").read_text())
        self.release = {
            "tagName": "v10000.0.0",
            "isPrerelease": False,
            "isDraft": False,
            "tagCommit": {"oid": "a" * 40},
        }
        download = patch("update.checksum", return_value="b" * 64)
        self.checksum = download.start()
        self.addCleanup(download.stop)

    def test_formula(self):
        self.assertEqual(update.update(self.path, self.release), "aitc 10000.0.0")
        text = self.path.read_text()
        self.assertIn('version "10000.0.0"', text)
        self.assertIn("b" * 64, text)
        self.assertNotIn("  revision ", text)
        self.checksum.assert_called_once_with(
            "https://github.com/arian24b/aitc/archive/" + "a" * 40 + ".tar.gz"
        )
        self.assertIsNone(update.update(self.path, self.release))
        self.checksum.assert_called_once()

    def test_skip(self):
        original = self.path.read_text()
        for release in (
            None,
            dict(self.release, tagName="v0.0.1"),
            dict(self.release, isDraft=True),
            dict(self.release, isPrerelease=True),
        ):
            self.assertIsNone(update.update(self.path, release))
        self.assertEqual(self.path.read_text(), original)
        self.checksum.assert_not_called()

    def test_cask(self):
        path = self.path.with_name("cornerblack.rb")
        path.write_text(Path("Casks/cornerblack.rb").read_text())
        update.update(path, self.release)
        self.assertIn("v#{version}/CornerBlack-arm64.zip", path.read_text())
        self.checksum.assert_called_once_with(
            "https://github.com/arian24b/CornerBlack/releases/download/v10000.0.0/CornerBlack-arm64.zip"
        )

    def test_first_tag_after_date_version(self):
        path = self.path.with_name("mirrorknife.rb")
        path.write_text(Path("Formula/mirrorknife.rb").read_text())
        if 'version "2026.10.12"' not in path.read_text():
            self.skipTest("MirrorKnife already has a tagged release")
        update.update(path, dict(self.release, tagName="v1.0.0"))
        self.assertIn("version_scheme 1", path.read_text())
        self.assertIsNone(update.update(path, dict(self.release, tagName="v1.0.0")))

    def test_invalid_ref(self):
        with self.assertRaises(ValueError):
            update.update(self.path, dict(self.release, tagCommit={"oid": "main"}))
        self.checksum.assert_not_called()


if __name__ == "__main__":
    unittest.main()
