"""Packs a folder without anything about the computer it was packed on.
   python3 -I pack.py <folder> <new .tar.xz file>
Owner 0, no names, one fixed date, sorted: never use the Mac's own tar for this. It adds hidden "._" files, which
show up on Linux, and the user name. Checks the finished file too."""
import lzma, os, sys, tarfile

root, out = sys.argv[1:3]
DATE = 1600000000
BAD = ('.DS_Store', '__pycache__')


def clean(info):
    base = os.path.basename(info.name)
    if base.startswith('._') or base in BAD:
        sys.exit(f'{info.name} must not be in the package')
    if not (info.isreg() or info.isdir() or info.issym()):
        sys.exit(f'{info.name} is neither a file, a folder nor a link')
    info.uid = info.gid = 0
    info.uname = info.gname = ''
    info.mtime = DATE
    info.mode = 0o755 if info.isdir() or info.issym() or info.mode & 0o100 else 0o644
    info.pax_headers = {}
    return info


if not os.path.isdir(root):
    sys.exit(f'{root} is not a folder')
paths = []
for folder, folders, files in os.walk(root):
    folders.sort()
    paths += [os.path.join(folder, n) for n in folders + files]
if not paths:
    sys.exit(f'{root} is empty')
with lzma.open(out, 'wb', preset=6) as xz, tarfile.open(fileobj=xz, mode='w', format=tarfile.PAX_FORMAT) as tar:
    tar.dereference = False
    for path in sorted(paths):
        info = clean(tar.gettarinfo(path, os.path.relpath(path, root)))
        if info.islnk():
            sys.exit(f'{info.name} is a hard link')
        if info.isreg():
            with open(path, 'rb') as f:
                tar.addfile(info, f)
        else:
            tar.addfile(info)

with tarfile.open(out) as tar:
    members = tar.getmembers()
if len(members) != len(paths):
    sys.exit(f'{len(paths)} things to pack, but {len(members)} in the package')
for m in members:
    base = os.path.basename(m.name)
    if (m.uid, m.gid, m.uname, m.gname, m.mtime) != (0, 0, '', '', DATE) or set(m.pax_headers) - {'path', 'linkpath'} \
            or base.startswith('._') or base in BAD:
        sys.exit(f'{m.name}: something about this computer is in the package')
print(f'{os.path.basename(out)}: {len(members)} entries, {os.path.getsize(out):,} bytes, nothing about this computer')
