# Configuración de IntelliJ IDEA con Tomcat para WebFlotaVehicu¿j

## Configuración Completada ✅

### Variables de Entorno Verificadas:
- **CATALINA_HOME**: `C:\apache-tomcat\apache-tomcat-9.0.109`
- **JRE_HOME**: `C:\Program Files\java\jdk-21.0.8`

### Configuración en IntelliJ IDEA:

#### 1. Configurar Tomcat Server
1. **Run** → **Edit Configurations**
2. **+** → **Tomcat Server** → **Local**
3. Configurar:
   - **Name**: `WebFlotaVehiculo Tomcat`
   - **Tomcat Home**: `C:\apache-tomcat\apache-tomcat-9.0.109`
   - **HTTP port**: `8080`
   - **JMX port**: `1099`

#### 2. Deployment Configuration
En la pestaña **Deployment**:
1. **+** → **Artifact**
2. Seleccionar: `WebFlotaVehiculo:war exploded`
3. **Application context**: `/WebFlotaVehiculo`

#### 3. Server Settings
- **VM options**: `-Xmx512m -Xms256m`
- **On 'Update' action**: `Update classes and resources`
- **On frame deactivation**: `Update classes and resources`

## URLs de Acceso:

### Aplicación Principal:
- **URL**: http://localhost:8080/WebFlotaVehiculo/
- **Página de inicio**: http://localhost:8080/WebFlotaVehiculo/listarVehi.jsp

### Servlets Disponibles:
- **Controlador Vehículos**: http://localhost:8080/WebFlotaVehiculo/vehiControlador
- **Controlador Tipos**: http://localhost:8080/WebFlotaVehiculo/tipovehiControlador

### Tomcat Manager (opcional):
- **URL**: http://localhost:8080/manager/html
- **Usuario**: admin (configurar en tomcat-users.xml)

## Comandos Útiles:

### Compilar y Desplegar:
```bash
ant clean dist
# Luego copiar el WAR a webapps o usar IntelliJ
```

### Reiniciar Tomcat desde línea de comandos:
```bash
C:\apache-tomcat\apache-tomcat-9.0.109\bin\shutdown.bat
C:\apache-tomcat\apache-tomcat-9.0.109\bin\startup.bat
```

## Troubleshooting:

### Si el puerto 8080 está ocupado:
```bash
netstat -ano | findstr :8080
# Cambiar puerto en server.xml o matar el proceso
```

### Logs de Tomcat:
- **Ubicación**: `C:\apache-tomcat\apache-tomcat-9.0.109\logs\`
- **Archivo principal**: `catalina.out` o `catalina.yyyy-mm-dd.log`

## Siguiente Paso:
1. Ejecutar la configuración desde IntelliJ (botón verde ▶️)
2. Verificar que la aplicación se despliegue sin errores
3. Acceder a: http://localhost:8080/WebFlotaVehiculo/
