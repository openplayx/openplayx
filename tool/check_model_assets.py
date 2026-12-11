"""Reject model weights in application bundles and exported IPA/APK files."""
import argparse
from pathlib import Path, PurePosixPath
import zipfile


def is_model_asset(name):
    path = PurePosixPath(name)
    return ((path.name.startswith('ggml-') and path.suffix == '.bin') or
            any(part.endswith(('.mlmodelc', '.mlmodel', '.mlpackage'))
                for part in path.parts))


def check_model_assets(bundle):
    bundle = Path(bundle)
    if bundle.is_dir():
        names = (p.relative_to(bundle).as_posix() for p in bundle.rglob('*'))
        models = sorted(n for n in names if is_model_asset(n))
    else:
        with zipfile.ZipFile(bundle) as archive:
            models = sorted(n for n in archive.namelist() if is_model_asset(n))
    if models:
        raise ValueError('Model assets must be downloaded on demand: ' + ', '.join(models[:10]))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('bundle', type=Path)
    args = parser.parse_args()
    check_model_assets(args.bundle)
    print('No bundled model weights:', args.bundle)
