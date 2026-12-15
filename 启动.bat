@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

rem 选一个带 tkinter 的 pythonw（有的精简版 Python 没有 tkinter）
set "PYW="
for /f "delims=" %%P in ('where pythonw 2^>nul') do (
    if not defined PYW (
        "%%P" -c "import tkinter" >nul 2>nul
        if not errorlevel 1 set "PYW=%%P"
    )
)
if not defined PYW (
    echo 没有找到可用的 pythonw.exe（需要带 tkinter 的 Python 3.10 或更高版本）。
    echo 安装 Python 时请勾选 "Add python.exe to PATH"。
    pause
    exit /b 1
)
start "" "%PYW%" "%~dp0my_devices.py"
