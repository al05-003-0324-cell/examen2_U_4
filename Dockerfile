# Usamos Tomcat 11 con JDK 21 (compatible con tu código de JDK 19/22)
FROM tomcat:11.0-jdk21-openjdk

# 1. Limpiamos aplicaciones por defecto
RUN rm -rf /usr/local/tomcat/webapps/*

# 2. Cambiamos el puerto interno de Tomcat de 8080 a 8081
RUN sed -i 's/port="8080"/port="8081"/' /usr/local/tomcat/conf/server.xml

# 3. COPIAMOS TU PROYECTO
# IMPORTANTE: Revisa si tu carpeta se llama 'WebContent' o 'src/main/webapp'
# Si se llama distinto, cambia la palabra 'WebContent' abajo:
COPY ./WebContent /usr/local/tomcat/webapps/ROOT

# 4. Informamos el puerto
EXPOSE 8080

CMD ["catalina.sh", "run"]