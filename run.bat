@echo off
set CATALINA_HOME=C:\apache-tomcat-9.0.100
set WEBAPP=%CATALINA_HOME%\webapps\wt-jsp
set SRC=%~dp0

echo [1/3] Preparing deployment...
if exist "%WEBAPP%" rmdir /s /q "%WEBAPP%"
mkdir "%WEBAPP%\css"
mkdir "%WEBAPP%\images"
mkdir "%WEBAPP%\WEB-INF\lib"

echo [2/3] Deploying files...
copy "%SRC%index.jsp" "%WEBAPP%\" >nul
copy "%SRC%student-form.jsp" "%WEBAPP%\" >nul
copy "%SRC%css\style.css" "%WEBAPP%\css\" >nul
copy "%SRC%images\vnrvjiet-logo.png" "%WEBAPP%\images\" >nul
copy "%SRC%WEB-INF\lib\*" "%WEBAPP%\WEB-INF\lib\" >nul

echo [3/3] Starting Tomcat Server...
call "%CATALINA_HOME%\bin\shutdown.bat" >nul 2>&1
timeout /t 2 >nul
call "%CATALINA_HOME%\bin\startup.bat" >nul 2>&1

echo.
echo ========================================================
echo   Deployment Successful!
echo.
echo   Application is running. Open this URL in your browser:
echo   http://localhost:8081/wt-jsp/
echo   (Note: If it doesn't open on 8081, try 8080)
echo ========================================================
echo.
pause
