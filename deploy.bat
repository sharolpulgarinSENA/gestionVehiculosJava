@echo off
echo ========================================
echo      DEPLOYING WebFlotaVehiculo
echo ========================================

echo Stopping Tomcat...
cd C:\apache-tomcat\apache-tomcat-9.0.109\bin
call shutdown.bat
timeout /t 3 /nobreak >nul

echo Cleaning old deployment...
rmdir /s /q "C:\apache-tomcat\apache-tomcat-9.0.109\webapps\WebFlotaVehiculo" 2>nul

echo Copying new files...
xcopy "C:\Users\User\IdeaProjects\JSP\WebFlotaVehiculo\build\web\*" "C:\apache-tomcat\apache-tomcat-9.0.109\webapps\WebFlotaVehiculo\" /E /I /Y

echo Starting Tomcat...
call startup.bat

echo ========================================
echo   Deployment complete!
echo   Access: http://localhost:8080/WebFlotaVehiculo/
echo ========================================
pause
