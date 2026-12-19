@echo off
setlocal
cd /d "%~dp0"

set "CSC=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
if not exist "%CSC%" set "CSC=%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe"
if not exist "%CSC%" goto nocsc

"%CSC%" /nologo /target:exe /platform:anycpu /optimize+ /out:XiaoAoServer.exe /r:lib\MySqlConnector.dll /r:lib\Microsoft.Bcl.AsyncInterfaces.dll /r:lib\Microsoft.Extensions.DependencyInjection.Abstractions.dll /r:lib\Microsoft.Extensions.Logging.Abstractions.dll /r:lib\System.Buffers.dll /r:lib\System.Diagnostics.DiagnosticSource.dll /r:lib\System.Memory.dll /r:lib\System.Numerics.Vectors.dll /r:lib\System.Runtime.CompilerServices.Unsafe.dll /r:lib\System.Threading.Tasks.Extensions.dll src\*.cs src\Net\*.cs src\Game\*.cs src\Protocol\*.cs
if errorlevel 1 goto failed

copy /y lib\*.dll . >nul
echo Build OK: XiaoAoServer.exe
exit /b 0

:nocsc
echo Cannot find .NET Framework 4.x csc.exe
pause
exit /b 1

:failed
echo Build failed
pause
exit /b 1
