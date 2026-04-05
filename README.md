# nfsqa-cthon04

Debian packaging for [cthon04](https://github.com/phdeniel/cthon04) — the Connectathon NFS test suite.

Tests basic NFS filesystem operations via kernel mount: file create, read, write, readdir, locking, special cases.

## Build

```bash
./build.sh
```

## Usage

```bash
sudo apt install ./nfsqa-cthon04_*.deb

# Mount your NFS server first
mount -t nfs4 <SERVER>:/export /mnt/test

# Run all tests
nfsqa-cthon04-run -a -t /mnt/test

# Individual categories
nfsqa-cthon04-run -b -t /mnt/test    # basic
nfsqa-cthon04-run -g -t /mnt/test    # general
nfsqa-cthon04-run -s -t /mnt/test    # special
nfsqa-cthon04-run -l -t /mnt/test    # lock
```
