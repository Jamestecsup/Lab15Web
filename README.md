# Laboratorio 15: Observabilidad

Proyecto del Laboratorio 14 integrado con la instrumentación del Laboratorio 15: expone métricas Actuator/Prometheus en `cliente-service`, `categoria-service`, `producto-service` y `pedido-service`, las recolecta con Prometheus y las presenta en un dashboard de Grafana.

## Archivos

- `categoria-service`, `cliente-service`, `producto-service` y `pedido-service`: proyectos del Lab14 con las dependencias Actuator/Prometheus añadidas en sus `pom.xml` y la configuración en sus `application.yml`.
- `config-repo`: configuración compartida por Config Server para los cuatro servicios, incluidos endpoints y exportación Prometheus.
- `observability/pom-observability.xml`: referencia de las dependencias utilizadas.
- `observability/application-observability.yml`: referencia del bloque común de configuración.
- `observability/prometheus.yml`: scraping de los cuatro servicios y del propio Prometheus.
- `observability/grafana`: aprovisionamiento de datasource y dashboard inicial.

## Aplicación en los microservicios

Los cambios ya están integrados en los cuatro módulos. Los archivos `application.yml` y los archivos base de `config-repo` habilitan los endpoints Actuator y la exportación Prometheus.

Los puertos corresponden al Lab14: categoría `8082`, producto `8083`, cliente `8084` y pedido `8085`. Config Server se inicia con perfil `native` para leer los YAML locales de `config-repo`; así las modificaciones se aplican sin publicar cambios al repositorio remoto.

## Ejecución

1. Inicia MySQL y compila el proyecto con `compilar.bat`. Luego ejecuta `iniciar-servicios.bat` para iniciar Config Server, Eureka, los cuatro microservicios y Gateway.
2. Verifica `http://localhost:8083/actuator`, `/actuator/health`, `/actuator/metrics` y `/actuator/prometheus`. Repite en cada puerto configurado.
3. Descarga Prometheus para Windows desde [prometheus.io/download](https://prometheus.io/download/), extrae el paquete y copia `observability/prometheus.yml` junto a `prometheus.exe` como `prometheus.yml`.
4. Desde esa carpeta ejecuta `prometheus.exe --config.file=prometheus.yml` y abre `http://localhost:9090/targets`. Los cuatro servicios deben figurar `UP`. Prueba también la consulta `up` en `http://localhost:9090`.
5. Instala e inicia Grafana desde [grafana.com](https://grafana.com/grafana/download/). Copia `observability/grafana/provisioning/datasources/prometheus.yml` y `observability/grafana/provisioning/dashboards/dashboards.yml` a las carpetas equivalentes bajo `conf/provisioning` de Grafana. Copia `observability/grafana/dashboards/lab15.json` a `data/dashboards`; si instalaste Grafana en otra ubicación, cambia `path` en `dashboards.yml` para que apunte a esa carpeta. Reinicia Grafana.
6. Abre `http://localhost:3000`, inicia sesión con `admin` / `admin` la primera vez y cambia la contraseña cuando Grafana lo solicite. El dashboard **Observabilidad de microservicios | Lab 15** se carga en la carpeta **Laboratorio 15**. Si el datasource fue creado automáticamente, selecciona Prometheus.

## Evidencias que faltan capturar en el equipo del laboratorio

Guarda capturas reales de: (1) `/actuator/health` con estado `UP` por servicio, (2) `/actuator/prometheus` mostrando métricas, (3) Prometheus `/targets` con los cuatro targets `UP`, (4) consulta `up` y (5) dashboard de Grafana con datos. Estas evidencias se obtienen al ejecutar el proyecto en el equipo con MySQL y los servicios disponibles.

## Conclusiones

1. Actuator ofrece endpoints consistentes para revisar disponibilidad y explorar métricas de cada microservicio.
2. Micrometer traduce las métricas de Spring Boot a un formato que Prometheus puede recolectar periódicamente.
3. Prometheus permite comprobar de forma centralizada qué servicios responden y consultar series temporales como `up` y las solicitudes HTTP.
4. Grafana convierte esas series en paneles que facilitan observar disponibilidad, tráfico, latencia y uso de memoria.
5. La instrumentación solo es útil si los servicios están accesibles en los puertos configurados; las evidencias de ejecución deben confirmar targets `UP` y datos recientes.
