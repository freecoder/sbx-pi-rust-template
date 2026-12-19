@echo off
set "script_dir=%~dp0"
for %%I in ("%~dp0..") do set "working_dir=%%~fI"
sbx run --name sbx-pi-rust-sandbox "%script_dir%" "%working_dir%"
sbx rm --force sbx-pi-rust-sandbox

