# CCLab12 (v0, probe only)

Rootful tweak for iOS 12. Does not change Control Center yet.

It runs only in SpringBoard. About 20 seconds after launch it writes the
names of Control Center classes and their methods to
`/var/tmp/cclab12_probe.txt`.

## Build
Push this folder to a GitHub repo. The workflow in `.github/workflows/build.yml`
builds the .deb. Download it from the run's Artifacts section.

## Install and read the probe
1. Install the .deb (tap it in Filza, or `dpkg -i` over SSH).
2. Respring. Wait 30 seconds.
3. Read the output: `cat /var/tmp/cclab12_probe.txt`

If the file is missing, the boot guard probably skipped the probe on this launch.
Respring once more and wait again.

## Disable
`touch /var/tmp/cclab12.disable`, then respring.

## Remove
`dpkg -r com.example.cclab12`, or delete
`/Library/MobileSubstrate/DynamicLibraries/CCLab12.*` in Filza.
