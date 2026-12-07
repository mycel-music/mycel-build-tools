"""Lists every file in a folder: its kind, whether it may be run, its SHA-256 (or where a link points) and its name.
   list-files.py <folder>"""
import hashlib, os, sys

root, rows = sys.argv[1], []
for folder, folders, files in os.walk(root):
    for name in files + [d for d in folders if os.path.islink(os.path.join(folder, d))]:
        path = os.path.join(folder, name)
        rel = os.path.relpath(path, root)
        if os.path.islink(path):
            rows.append((rel, 'link', '-', os.readlink(path)))
        else:
            with open(path, 'rb') as f:
                rows.append((rel, 'file', 'x' if os.stat(path).st_mode & 0o100 else '-', hashlib.sha256(f.read()).hexdigest()))
for rel, kind, run, what in sorted(rows):
    print(kind, run, what, rel)
