# et-miniaudio

A utility program intended for script use to convert a supported
EmComm Tools ALSA audio device (i.e. `ET_AUDIO`) to miniaudio input
and output device indices.

## Usage

Returns a JSON object with the miniaudio device details on success.

```bash
./et-miniaudio 2>/dev/null
{
  "input_index": 11,
  "output_index": 19
}
```

If no supported input or output device is found or on error, the utility
exits with an exit status of 1.

## Build

```bash
make
```

## Install

```bash
sudo make install
```

## Test

Compare the JSON output with the indices from `data2g-host` using the
ALSA backend.

```bash
DATA2G_AUDIO_BACKEND=ALSA data2g-host --list-audio-devices
```
