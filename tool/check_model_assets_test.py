import tempfile
from pathlib import Path
import unittest
import zipfile

from check_model_assets import check_model_assets


class ModelAssetsTest(unittest.TestCase):
    def test_rejects_nested_weights_and_coreml_in_bundles_and_archives(self):
        for name in [
            'Frameworks/tvos_services.framework/OpenPlayXModels.bundle/ggml-tiny.bin',
            'flutter_assets/ggml-base-q5_1.bin',
            'Models/tiny-encoder.mlmodelc/weights/weight.bin',
        ]:
            with self.subTest(name=name), tempfile.TemporaryDirectory() as folder:
                root = Path(folder)
                app = root / 'Runner.app'
                asset = app / name
                asset.parent.mkdir(parents=True)
                asset.write_bytes(b'model')
                with self.assertRaisesRegex(ValueError, 'downloaded on demand'):
                    check_model_assets(app)
                ipa = root / 'app.ipa'
                with zipfile.ZipFile(ipa, 'w') as archive:
                    archive.write(asset, f'Payload/Runner.app/{name}')
                with self.assertRaisesRegex(ValueError, 'downloaded on demand'):
                    check_model_assets(ipa)

    def test_accepts_engines_licenses_and_audio_fixtures(self):
        with tempfile.TemporaryDirectory() as folder:
            app = Path(folder) / 'Runner.app'
            for name in ['Frameworks/openplayx_whisper.framework/openplayx_whisper',
                         'Licenses/whisper.cpp-LICENSE.txt', 'flutter_assets/asr_en.wav']:
                file = app / name
                file.parent.mkdir(parents=True, exist_ok=True)
                file.touch()
            check_model_assets(app)


if __name__ == '__main__':
    unittest.main()
