# AERA Recovery for POCO X3 Pro (vayu)

AERA Recovery (Android 16) device tree for the POCO X3 Pro (`vayu` / `bhima`), with a GitHub Actions build workflow.

## Device

- SoC: Qualcomm SM8150 (msmnile), Adreno 640
- Architecture: arm64 + arm (cortex-a76 / cortex-a55)
- A-only, dynamic partitions
- FBE v2 (fscrypt policy 2), keymaster 4.1
- Kernel: E404 `RE404-POCO_X3_PRO-260804-0537.zip`, installed as `prebuilt/Image.gz-dtb`, `prebuilt/dtbs/vayu.dtb` and `prebuilt/dtbo.img`

## Build

Run the `Build AERA for vayu` workflow manually from the Actions tab. Defaults use the latest E404 R3 non-BPF kernel; override `kernel_zip_url` and `kernel_zip_sha256` for another release.

## Output

- Image: `AERA-R1.0-Alpha-Unofficial-vayu.img`
- Artifact: `AERA-vayu-<run_number>`
- Flash to the recovery partition with fastboot.
