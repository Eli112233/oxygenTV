name: Build OxygenTV Windows x64
on:
  workflow_dispatch:
  push:
    branches: [main]
    paths: ['.github/workflows/build-oxygentv-windows.yml']
jobs:
  build-windows:
    name: Build OxygenTV Windows (x64)
    runs-on: windows-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: "22.22.3"
      - uses: subosito/flutter-action@v2
        with:
          channel: "stable"
          flutter-version: "3.38.9"
      - name: Decode binary assets
        run: python scripts/decode_binary_assets.py
      - name: Build Windows release
        working-directory: flutter
        shell: pwsh
        run: |
          python prepare_platform.py
          flutter config --enable-windows-desktop
          flutter create --platforms=windows --project-name=marco_movie .
          python prepare_platform.py
          flutter pub get
          if ($LASTEXITCODE -ne 0) { exit 1 }
          cmake -S packages/quickjs_engine/native -B packages/quickjs_engine/native/build -A x64
          if ($LASTEXITCODE -ne 0) { exit 1 }
          cmake --build packages/quickjs_engine/native/build --config Release --parallel 4
          if ($LASTEXITCODE -ne 0) { exit 1 }
          $editions = Get-Content edition-versions.json -Raw | ConvertFrom-Json
          $version = $editions.windows.versionName
          $buildNum = $editions.windows.buildNumber
          flutter build windows --release --build-name="$version" --build-number="$buildNum"
          if ($LASTEXITCODE -ne 0) { exit 1 }
          $releaseDir = "build/windows/x64/runner/Release"
          python ../scripts/prepare_catpaw_runtime.py --platform windows --destination "$releaseDir/data/node"
          if ($LASTEXITCODE -ne 0) { exit 1 }
          python ../scripts/prepare_windows_python_runtime.py --destination "$releaseDir/data/python" --verify
          if ($LASTEXITCODE -ne 0) { exit 1 }
          foreach ($dll in @("vcruntime140.dll", "vcruntime140_1.dll", "msvcp140.dll", "concrt140.dll")) {
            $sysDll = Join-Path $env:SystemRoot "System32\$dll"
            if (Test-Path $sysDll) { Copy-Item $sysDll -Destination $releaseDir -Force }
          }
          if (Test-Path "$releaseDir/marco_movie.exe") {
            Rename-Item "$releaseDir/marco_movie.exe" "OxygenTV.exe"
          }
          New-Item -ItemType Directory -Force dist | Out-Null
          $zipName = "OxygenTV-$version-windows-x64.zip"
          Compress-Archive -Path "$releaseDir/*" -DestinationPath "dist/$zipName" -Force
          $hash = (Get-FileHash "dist/$zipName" -Algorithm SHA256).Hash.ToLower()
          [System.IO.File]::WriteAllText("$PWD/dist/$zipName.sha256", "$hash  $zipName`n", [System.Text.Encoding]::ASCII)
      - uses: actions/upload-artifact@v4
        with:
          name: OxygenTV-Windows-x64
          path: |
            flutter/dist/*.zip
            flutter/dist/*.sha256
