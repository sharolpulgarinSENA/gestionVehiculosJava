@echo off
echo ========================================
echo DIAGNÓSTICO DE ERRORES EN INTELLIJ
echo ========================================
echo.

echo 1. Verificando que XAMPP MySQL esté ejecutándose...
tasklist /FI "IMAGENAME eq mysqld.exe" 2>NUL | find /I /N "mysqld.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo ✅ MySQL está ejecutándose
) else (
    echo ❌ MySQL NO está ejecutándose - INICIA MYSQL EN XAMPP
    echo.
    echo SOLUCIÓN: Abre XAMPP Control Panel y haz clic en START junto a MySQL
    pause
    exit
)

echo.
echo 2. Probando conexión a base de datos...
C:\xampp\mysql\bin\mysql.exe -u root -e "USE concesionario; SELECT 'DB OK' as Status;" 2>nul
if errorlevel 1 (
    echo ❌ No se puede conectar a la base de datos
    echo.
    echo POSIBLES CAUSAS:
    echo - MySQL no está ejecutándose
    echo - Base de datos 'concesionario' no existe
    echo - Usuario/contraseña incorrectos
    pause
    exit
) else (
    echo ✅ Conexión a base de datos exitosa
)

echo.
echo 3. Verificando puerto 8080...
netstat -an | findstr :8080 >nul
if errorlevel 1 (
    echo ✅ Puerto 8080 está libre para Tomcat
) else (
    echo ✅ Puerto 8080 está ocupado (probablemente Tomcat ejecutándose)
    netstat -ano | findstr :8080
)

echo.
echo 4. Verificando despliegue de la aplicación...
echo Probando acceso a la aplicación...
powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://localhost:8080/WebFlotaVehiculo/' -UseBasicParsing -TimeoutSec 5; Write-Host '✅ Aplicación responde correctamente (Status:' $response.StatusCode ')' } catch { if ($_.Exception.Response.StatusCode -eq 404) { Write-Host '❌ ERROR 404 - Aplicación no encontrada' } else { Write-Host '❌ Error de conexión:' $_.Exception.Message } }"

echo.
echo 5. Verificando archivos de despliegue...
if exist "dist\WebFlotaVehiculo.war" (
    echo ✅ Archivo WAR existe
) else (
    echo ❌ Archivo WAR no existe
    echo.
    echo SOLUCIÓN: Ejecuta 'ant dist' para generar el WAR
)

if exist "build\web\WEB-INF\classes\controlador\tipovehiControlador.class" (
    echo ✅ Clases compiladas correctamente
) else (
    echo ❌ Clases no compiladas
    echo.
    echo SOLUCIÓN: Ejecuta 'ant compile' para compilar
)

echo.
echo 6. Verificando librerías MySQL...
if exist "lib\mysql-connector-java-8.0.14.jar" (
    echo ✅ Driver MySQL disponible
) else (
    echo ❌ Driver MySQL no encontrado
)

if exist "build\web\WEB-INF\lib\mysql-connector-java-8.0.14.jar" (
    echo ✅ Driver MySQL copiado al WAR
) else (
    echo ❌ Driver MySQL no está en el WAR
    echo.
    echo SOLUCIÓN: Ejecuta 'ant dist' para incluir librerías
)

echo.
echo ========================================
echo CONFIGURACIÓN PARA INTELLIJ:
echo ========================================
echo.
echo Tomcat Server Configuration:
echo - Tomcat Home: %CATALINA_HOME%
echo - HTTP Port: 8080
echo - Application Context: /WebFlotaVehiculo
echo.
echo Deployment:
echo - Artifact: WebFlotaVehiculo:war exploded
echo - Context path: /WebFlotaVehiculo
echo.
echo URLs de prueba:
echo - http://localhost:8080/WebFlotaVehiculo/
echo - http://localhost:8080/WebFlotaVehiculo/listarVehi.jsp
echo.
echo ========================================
echo DIAGNÓSTICO COMPLETADO
echo ========================================
pause
