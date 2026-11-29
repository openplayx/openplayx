"""Create only synthetic empty media files in a marked, isolated SMB fixture."""
import argparse
import json
from pathlib import Path

parser = argparse.ArgumentParser()
parser.add_argument('directory', type=Path)
parser.add_argument('--count', type=int, default=100000)
args = parser.parse_args()
marker = args.directory / '.openplayx-perf-fixture.json'
if args.directory.exists() and not marker.exists():
    raise SystemExit('Refusing an unmarked existing directory')
args.directory.mkdir(parents=True, exist_ok=True)
marker.write_text(json.dumps({'synthetic': True, 'count': args.count}))
for index in range(args.count):
    path = args.directory / f'Benchmark Film {index:06d}.mkv'
    path.touch(exist_ok=True)
print(json.dumps({'files': args.count, 'directory': str(args.directory)}))
