@echo off
cd /d "%~dp0"
set "CATALINA_HOME=C:\tomcat9"

dir /s /b src\*.java > sources.txt
if errorlevel 1 (
    echo src folder madhe Java files nahit
    pause
    exit /b 1
)

javac -encoding UTF-8 -cp "%CATALINA_HOME%\lib\servlet-api.jar" -d WebContent\WEB-INF\classes @sources.txt
if errorlevel 1 (
    echo Compile error aahe
    pause
    exit /b 1
)

xcopy /E /I /Y WebContent "%CATALINA_HOME%\webapps\BusPass"
call "%CATALINA_HOME%\bin\startup.bat"
