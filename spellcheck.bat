@echo off
setlocal

:: Check if at least the first argument exists
if "%~1" == "" goto :usage

set "inputPath=%~1"
set "ext=%~2"

:: Verify the path actually exists on the system
if not exist "%inputPath%" (
    echo Error: "%inputPath%" not found.
    exit /b 1
)

:: Check if the input is a directory (has a trailing backslash in the check)
if exist "%inputPath%\" (
    :: It is a directory: require the second argument
    if "%ext%"=="" (
        echo Error: A directory was provided, but no extension was specified.
        goto :usage
    )

    for %%f in ("%inputPath%\*%ext%") do (
        echo --- %%f ---
        hunspell -d en_US -l -t "%%f"
    )
) else (
    :: It is a single file: process it directly and ignore the second argument
    echo --- %inputPath% ---
    hunspell -d en_US -l -t "%inputPath%"
)

goto :eof

:usage
echo.
echo Usage: %~n0 [file_path] OR [directory] [extension]
echo.
echo Examples:
echo   %~n0 notes.txt
echo   %~n0 . .txt
echo.
exit /b 1
