@echo off
REM Speed test: times each stage of a dictation for every downloaded model
REM (GPU and CPU) and saves benchmark_results.txt. Quit the helper first.
cd /d "%~dp0"
call "%~dp0find_python.bat"
if not defined PY (
    echo Python was not found - run run_first_time.bat for details.
    pause
    exit /b 1
)
echo Running the speed test - this takes a few minutes...
echo.
"%PY%" %PYFLAGS% dictation_app.py --benchmark
pause
