#!/usr/bin/env python3
"""Move a binary formula (Formula/<name>.rb) to its project's latest GitHub release.

The release's SHA256SUMS must carry a valid minisign signature from the project's release key (below), checked with
`minisign`; the sha256 of every archive the formula names comes from that file, so nothing is downloaded but the sums.
Prints what it did; exits 0 when the formula is already current. usage: bump-formula.py <name> [<name> ...]
"""
import os, re, subprocess, sys, tempfile

# The minisign public keys that sign each project's releases (the same keys are in each project's install.sh).
PROJECTS = {
    'gitgate': ('ailio-technologies-inc/gitgate', 'RWSZ8k7DvU/BRVhnHRGSQGfTm2WtfzJqLoYvJywpK45BTa9HyC1rJ7hE'),
    'agentferry': ('ailio-technologies-inc/agentferry', 'RWSECLfk6lMi6SK/3wZx91fBlS5s+Kvu9A8AWgOUma/IqtrGoN4EARfp'),
}
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def gh(*args):
    return subprocess.run(['gh', *args], check=True, capture_output=True, text=True).stdout


def bump(name):
    repo, key = PROJECTS[name]
    tag = gh('api', f'repos/{repo}/releases/latest', '-q', '.tag_name').strip()
    version = tag.removeprefix('v')
    path = os.path.join(ROOT, 'Formula', f'{name}.rb')
    rb = open(path).read()
    current = re.search(r'/releases/download/v([^/]+)/', rb).group(1)
    if current == version:
        print(f'{name}: already at {version}')
        return
    with tempfile.TemporaryDirectory() as tmp:
        gh('release', 'download', tag, '-R', repo, '-p', 'SHA256SUMS', '-p', 'SHA256SUMS.minisig', '-D', tmp)
        sums_path = os.path.join(tmp, 'SHA256SUMS')
        subprocess.run(['minisign', '-Vm', sums_path, '-P', key], check=True, capture_output=True)
        sums = dict(reversed(line.split()) for line in open(sums_path) if line.strip())
    lines, out, want = rb.splitlines(keepends=True), [], None
    for line in lines:
        m = re.search(r'url "(https://github\.com/[^"]+/releases/download/)v[^/]+/([^"]+)"', line)
        if m:
            asset = m.group(2)
            if asset not in sums:
                sys.exit(f'{name}: {asset} is not in {tag} SHA256SUMS; formula NOT updated')
            want = sums[asset]
            line = line.replace(m.group(0), f'url "{m.group(1)}{tag}/{asset}"')
        elif want and re.search(r'sha256 "[0-9a-f]{64}"', line):
            line = re.sub(r'sha256 "[0-9a-f]{64}"', f'sha256 "{want}"', line)
            want = None
        out.append(line)
    open(path, 'w').write(''.join(out))
    print(f'{name}: {current} -> {version}')


for n in sys.argv[1:] or list(PROJECTS):
    bump(n)
