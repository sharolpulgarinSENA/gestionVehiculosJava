@echo off
echo ========================================
echo REGENERANDO PROYECTO DESPUÉS DEL CAMBIO DE NOMBRE
echo ========================================
echo.

echo 1. Limpiando proyecto...
call ant clean

echo.
echo 2. Compilando con nuevo nombre...
call ant compile

echo.
echo 3. Generando WAR con nuevo nombre...
call ant dist

echo.
echo 4. Verificando que todo esté correcto...
if exist "dist\WebFlotaVehiculo.war" (
    echo ✅ WAR generado correctamente: WebFlotaVehiculo.war
    dir dist\WebFlotaVehiculo.war
) else (
    echo ❌ Error: WAR no se generó
)

echo.
echo ========================================
echo PROYECTO REGENERADO
echo ========================================
echo.
echo PRÓXIMOS PASOS:
echo 1. Ejecutar desde IntelliJ
echo 2. Acceder a: http://localhost:8080/WebFlotaVehiculo/
echo.
pause
