"""Read-only loopback SMB2 fixture; warm server enumeration is explicit."""
import argparse
import functools
import copy
import time
from impacket import smbserver, smb3structs, smb

parser=argparse.ArgumentParser()
parser.add_argument('directory')
parser.add_argument('--port',type=int,default=1445)
args=parser.parse_args()
# Impacket otherwise rebuilds every attribute structure for every protocol page.
# This immutable synthetic directory is warmed once, like a server directory cache.
cached_find=functools.lru_cache(maxsize=8)(smbserver.findFirst2)
class ResponseEntries:
    """Copy only entries requested by this packet; never mutate the snapshot."""
    def __init__(self, entries):
        self.entries, self.copies = entries, {}
    def __len__(self):
        return len(self.entries)
    def __getitem__(self, index):
        if isinstance(index, slice):
            return ResponseEntries(self.entries[index])
        if index not in self.copies:
            item = copy.copy(self.entries[index])
            item.fields = item.fields.copy()
            self.copies[index] = item
        return self.copies[index]
def find_first(*args, **kwargs):
    entries, count, status = cached_find(*args, **kwargs)
    return ResponseEntries(entries), count, status
smbserver.findFirst2=find_first
start=time.monotonic()
entries, count, status=smbserver.findFirst2(args.directory,'*',smb3structs.FILE_BOTH_DIRECTORY_INFORMATION,smb.ATTR_DIRECTORY,isSMB2=True)
print(f'fixture-ready count={count} prewarm_seconds={time.monotonic()-start:.3f}',flush=True)
server=smbserver.SimpleSMBServer(listenAddress='127.0.0.1',listenPort=args.port)
server.addShare('BENCHMARK',args.directory,readOnly='yes')
server.setSMB2Support(True)
server.start()
