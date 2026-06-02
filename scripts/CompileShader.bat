@echo off
setlocal EnableExtensions EnableDelayedExpansion

set "SCRIPT_DIR=%~dp0"
set "PROJECT_ROOT=%SCRIPT_DIR%.."
set "SHADER_DIR=%PROJECT_ROOT%\shaders"

set "GLSLC="
if defined VULKAN_SDK if exist "%VULKAN_SDK%\Bin\glslc.exe" (
    set "GLSLC=%VULKAN_SDK%\Bin\glslc.exe"
)

if not defined GLSLC (
    for /f "delims=" %%I in ('where glslc.exe 2^>nul') do (
        set "GLSLC=%%I"
        goto :glslc_found
    )
)

if not defined GLSLC (
    for /f "delims=" %%I in ('dir /b /ad "C:\VulkanSDK" 2^>nul ^| sort /r') do (
        if exist "C:\VulkanSDK\%%I\Bin\glslc.exe" (
            set "GLSLC=C:\VulkanSDK\%%I\Bin\glslc.exe"
            goto :glslc_found
        )
    )
)

:glslc_found
if not defined GLSLC (
    echo [ERROR] glslc not found. Install Vulkan SDK or set VULKAN_SDK.
    exit /b 1
)

echo [INFO] Using glslc: "%GLSLC%"

if not exist "%SHADER_DIR%" (
    echo [ERROR] Shader directory not found: "%SHADER_DIR%"
    exit /b 1
)

set "FAILED=0"

for %%F in ("%SHADER_DIR%\*.vert" "%SHADER_DIR%\*.frag" "%SHADER_DIR%\*.comp") do (
    if exist "%%~fF" (
        echo [INFO] Compiling %%~nxF
        "%GLSLC%" "%%~fF" -o "%%~fF.spv"
        if errorlevel 1 (
            echo [ERROR] Failed to compile %%~nxF
            set "FAILED=1"
        )
    )
)

if "%FAILED%"=="1" (
    echo [ERROR] One or more shaders failed to compile.
    exit /b 1
)

echo [INFO] Shader compilation completed successfully.
exit /b 0