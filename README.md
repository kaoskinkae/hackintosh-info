# Hackintosh system report

> **Original work and credits**
>
> **Kaoskinkae** created the report script for **Hackintosh España**. Version 1.2 explicitly credits **breuhan and Acidanthera** for VDA Decoder and thanks the community for its contributions. The report format was inspired by **About This Hack** and **neofetch**.

[![focus · Bash](https://img.shields.io/badge/focus-Bash-166b72?style=flat)](https://github.com/kaoskinkae/hackintosh-info/releases) [![GitHub release downloads](https://img.shields.io/github/downloads/kaoskinkae/hackintosh-info/total?label=downloads&color=385878)](https://github.com/kaoskinkae/hackintosh-info/releases)

A customizable script for collecting macOS and hardware details in one report, inspired by **About This Hack** and **neofetch**.

![Screenshot](https://github.com/user-attachments/assets/59937b06-4392-41f6-ab17-77e886ea61df)

## English report

Download [hack-info.sh](./hack-info.sh), review it and run it from its directory with `bash hack-info.sh`. No administrator privileges are required. The report continues when audio information is missing and preserves the Metal status reported by macOS. A missing value means the information was unavailable.

To check the parsing with simulated data, download [test.sh](./test.sh) alongside the script and run `bash test.sh`. These tests do not exercise physical hardware.

## Original Spanish release

Open [hack-info-kaoskinkae.command.zip (1.2)](https://github.com/kaoskinkae/hackintosh-info/releases/tag/1.2) and extract the command file. Review it in a text editor before running it. Version 1.2 adds bootloader information for Clover and OpenCore. Check the output for personal identifiers before sharing it.

## Reading the report

| Section | Fields |
| --- | --- |
| macOS | Product name, version and build |
| SMBIOS | Reported system version |
| Processor | Model, physical cores and logical processors |
| Graphics | Model, VRAM, vendor, resolution and primary display |
| Audio codec | Vendor ID and device ID |
| Acceleration | Metal support |

The audio codec was the hardest part to identify. If macOS omits the chip name, keep both IDs in your report so you can compare them with the hardware documentation.

## Customization

I used Xcode and ChatGPT to develop the script. You can extend the report with more fields or color formatting. Please retain the original credits when sharing your modifications.

[Verify the ZIP checksum](https://github.com/kaoskinkae/kaoskinkae/blob/main/CHECKSUMS.md#hackintosh-info) · [Creator directory](https://github.com/kaoskinkae/kaoskinkae/blob/main/CREDITS.md)

[![GitHub · kaoskinkae | YouTube · Hackintosh España — More than a club...](https://raw.githubusercontent.com/kaoskinkae/kaoskinkae/main/assets/signature.svg)](https://www.youtube.com/channel/UC9ZWGmlQehkUruNIhNRYwBw)
