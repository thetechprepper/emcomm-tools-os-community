## VarAC Package Requirements

VarAC can't be downloaded automatically. The download requires filling out
a form on the VarAC website. Users wishing to install VarAC must download
the Linux package themselves. The native Linux version of VarAC is currently
a beta version.

To use VarAC with the EmComm Tools installer:

1. Fill out the download form at https://www.varac-hamradio.com/download
   and download the native Linux x64 package.
   The file is named `VarAC_VERSION_DATE_COMMIT_linux-x64.zip`
   (e.g., `VarAC_17.1.7_20261125_c2b242e_linux-x64.zip`). Do not rename it.

2. The archive must contain a single top-level directory named `VarAC`
   with the `VarAC` program inside it:

   ```text
   VarAC
   |-- License.txt
   |-- README.txt
   |-- THIRD-PARTY-LICENSES.txt
   |-- VarAC
   |-- VarAC_cat_commands.ini
   |-- VarAC_templates.ini
   `-- VarAC_UI_languages.ini
   ```

3. Place the package in `emcomm-tools-os-community/scripts/`.

VarAC uses the xara modem. It is only available in `et-mode` when xara is
also installed (see xara.md).
