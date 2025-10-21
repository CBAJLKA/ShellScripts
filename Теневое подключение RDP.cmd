@echo off
set /P rfind="NAME of People: "
dsquery computer -desc %rfind%* | dsget computer -l
set /P rcomp="Enter name or IP of a Remote PC: "
query session /server:%rcomp%
set /P rid="Choose Session"
start mstsc /shadow:%rid% /v:%rcomp% /control