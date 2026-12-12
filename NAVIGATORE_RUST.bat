@echo off
rem NAVIGATORE di RUST_PROJECT: unico ingresso, nella cartella madre (menu a frecce, motore in BAT\NAVIGATORE.ps1).
rem Si lancia da Windows Terminal o con il doppio clic.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0BAT\NAVIGATORE.ps1" %*
