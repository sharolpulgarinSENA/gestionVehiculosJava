# Instrucciones para Desplegar WebFlotaVehiculo

## 1. Instalar Apache Tomcat 9

1. Descargar desde: https://tomcat.apache.org/download-90.cgi
2. Elegir "32-bit/64-bit Windows Service Installer"
3. Instalar en C:\Program Files\Apache Software Foundation\Tomcat 9.0
4. Durante la instalación, configurar:
   - Puerto: 8080 (por defecto)
   - Usuario admin: admin
   - Contraseña: (elige una segura)

## 2. Configurar Base de Datos MySQL

Tu aplicación usa MySQL con estas credenciales (ver conexionLib.java):
- Base de datos: concesionario
- Usuario: concesionario  
- Contraseña: TuClaveFuerte123!
- Puerto: 3306

### Ejecutar script de base de datos:
```sql
-- Ejecutar el archivo setup_database.sql que está en la raíz del proyecto
```

## 3. Desplegar la aplicación

### Opción A: Copiar WAR manualmente
1. Copiar `dist/WebFlotaVehiculo.war` a `C:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\`
2. Reiniciar Tomcat
3. Acceder a: http://localhost:8080/WebFlotaVehiculo/

### Opción B: Usar Manager de Tomcat
1. Ir a http://localhost:8080/manager/html
2. Login con usuario admin
3. En "WAR file to deploy", seleccionar tu archivo WAR
4. Hacer clic en "Deploy"

## 4. Verificar funcionamiento

- URL principal: http://localhost:8080/WebFlotaVehiculo/
- La página de inicio debería mostrar: listarVehi.jsp

## 5. Comandos útiles

### Limpiar y compilar:
```
ant clean
ant compile
ant dist
```

### Verificar estado de Tomcat:
- Windows: Servicios > Apache Tomcat 9.0
- O desde línea de comandos en la carpeta bin de Tomcat:
  - startup.bat (iniciar)
  - shutdown.bat (detener)
