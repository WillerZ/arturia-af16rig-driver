# Arturia AudioFuse 16Rig Linux Driver

This is an unofficial linux driver for the Arturia AudioFuse 16Rig.

This driver is known to be limited in functionality and probably has other bugs. It is not endorsed by the Linux kernel maintainers, the Linux sound subsystem maintainers, or by Arturia.

This driver was made by copying the main Linux USB Audio driver, applying a patch the maintainers shared with me to increase the maximum number of PCM channels, hacking out the support for all other USB audio devices, and making the changes needed to get the AF16Rig to work. The changes are marked with `/* Begin AF16Rig Patch */` etc. with the hope that this makes it easier to contribute the changes back to kernel mainline later.

## Known limitations

This driver is limited to sample rates of 44.1kHz and 48kHz. This is because:
1. Changing the sample rate changes the number of PCM channels, and I did not want to deal with that complexity.
2. The higher sample rates limit some mixer features that I use.

## Intended use

I use pipewire.

I use the Pro Audio profile.

I use [the pipewire config in the examples directory](pipewire-config-examples/99-af16rig.conf) to get easier labels for my IOs.

I send everything that isn't my DAW to the PCM outputs 1/2 (device numbers).

I send my DAW audio out to PCM outputs 27/28 (device numbers).

For general use I have a preset on the device which plays only PCM outputs 1/2 through the main mixer to my monitor speakers.

For music production or video editing I have a preset on the device which plays only PCM outputs 27/28 through the main mixer to my monitor speakers.

For jamming I have a preset on the device which plays PCM outputs 27/28 and all my real instrument analog ins through the main mixer to my monitor speakers.

## Build instructions

```
make
```

## Install temporarily

Build first, then:

```
sudo insmod build/snd-arturia-af16rig.ko
```

## Install permanently

Build first, then:

```
sudo make install
sudo depmod
sudo modprobe snd-arturia-af16rig
```

## Contributing

Patches are welcome with the following guidelines:

1. Don't break my use-case: it must be possible to boot the device in such a way that it will not be switched to a sample rate greater than 48kHz or an alternate configuration at any point.
2. Mark any changes with `/* Begin AF16Rig Patch */` etc.
3. You must have tested your changes with real hardware.