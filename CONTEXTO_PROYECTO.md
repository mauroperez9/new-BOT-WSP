# 📋 CONTEXTO DEL PROYECTO - BOT DE WHATSAPP

## 🎯 **OBJETIVO DEL PROYECTO**
Crear un bot de WhatsApp para el Centro de Estudiantes FAD que responda automáticamente consultas sobre trámites, horarios, becas y servicios estudiantiles.

---

## 📁 **ESTRUCTURA ACTUAL DEL PROYECTO**

### **Archivos principales:**
- `manolito-wweb/index.js` - Bot principal con lógica de mensajes
- `manolito-wweb/menu.json` - Árbol de conversación con todas las opciones
- `package.json` - Dependencias del proyecto

### **Funcionalidades implementadas:**
- ✅ Sistema de menús jerárquicos
- ✅ Control de mensajes rápidos (máximo 2 mensajes consecutivos en 3s)
- ✅ Reinicio automático con "hola"
- ✅ Manejo de estados por usuario
- ✅ Respuestas automáticas basadas en opciones numéricas

---

## 🔧 **MEJORAS REALIZADAS**

### **Control de mensajes rápidos:**
- **Problema original:** El bot enviaba alertas con cualquier mensaje rápido
- **Solución implementada:** Solo alerta después de 2+ mensajes consecutivos en menos de 3 segundos
- **Archivo modificado:** `manolito-wweb/index.js`
- **Lógica:** Contador que se reinicia si pasa el intervalo o después de enviar alerta

---

## 🚀 **PLAN DE DESPLIEGUE - DONWEB**

### **Estado actual:**
- ✅ Cuenta de DonWeb creada
- ⏳ **PENDIENTE:** Pago del Cloud Server
- ⏳ **PENDIENTE:** Configuración del servidor
- ⏳ **PENDIENTE:** Subida del código

### **Próximos pasos (después del pago):**

1. **Contratar Cloud Server en DonWeb**
   - Plan recomendado: Desde $3.650/mes (pesos argentinos)
   - Sistema operativo: Ubuntu 22.04
   - Ubicación: Argentina (para mejor velocidad)

2. **Configurar el servidor**
   - Instalar Node.js 18.x
   - Instalar Git y dependencias
   - Configurar Chromium para WhatsApp Web

3. **Subir el código**
   - Opción A: Clonar desde GitHub
   - Opción B: Subir archivos manualmente

4. **Configurar el bot para producción**
   - Modificar código para usar Chromium headless
   - Instalar PM2 para mantener el bot activo
   - Configurar reinicio automático

5. **Configuración de seguridad**
   - Cambiar contraseña de root
   - Configurar firewall básico
   - Actualizaciones regulares

---

## 💰 **OPCIONES DE PAGO DONWEB**

### **Métodos disponibles:**
- 💳 Tarjeta de crédito/débito
- 🏦 Transferencia bancaria
- 💰 Pago en efectivo (Rapipago/PagoFácil)
- 📱 Mercado Pago

### **Planes recomendados:**
- **Cloud Server básico:** Desde $3.650/mes
- **Incluye:** 1 vCPU, 1GB RAM, 20GB SSD
- **Suficiente para:** Bot de WhatsApp + aplicaciones pequeñas

---

## 🔄 **FLUJO DE CONVERSACIÓN IMPLEMENTADO**

### **Menú principal:**
1. 📚 Trámites y consultas
2. 📄 Sobre el Centro
3. 💼 Gestiones estudiantiles
4. ☎️ Contactos
0. Salir

### **Submenús principales:**
- **Trámites:** Asesoría, TRACES/SAPOE, calendario, horarios, etc.
- **Centro:** Quiénes somos, actividades, contactos
- **Gestiones:** Becas, condicionalidad, servicios
- **Contactos:** Mesa de entrada, carreras, etc.

---

## ⚠️ **CONSIDERACIONES TÉCNICAS**

### **WhatsApp Web en servidor:**
- Requiere Chromium headless
- Configuración especial para entorno Linux
- Manejo de sesiones persistentes

### **Monitoreo:**
- PM2 para gestión de procesos
- Logs para debugging
- Reinicio automático en caso de fallos

### **Seguridad:**
- Firewall básico (UFW)
- Contraseñas seguras
- Actualizaciones regulares

---

## 📞 **SOPORTE Y MANTENIMIENTO**

### **DonWeb ofrece:**
- ✅ Soporte en español 24/7
- ✅ Panel de control intuitivo
- ✅ Facturación en pesos argentinos
- ✅ Servidores en Argentina

### **Mantenimiento del bot:**
- Monitoreo de logs
- Actualización de menús
- Backup de sesiones
- Optimización de respuestas

---

## 🎯 **PRÓXIMO PASO INMEDIATO**
**ESPERANDO DECISIÓN DEL CLIENTE SOBRE MÉTODO DE PAGO**

Una vez confirmado el pago, procederemos con:
1. Contratación del Cloud Server
2. Configuración inicial
3. Subida y configuración del bot
4. Pruebas de funcionamiento

---

## 📝 **NOTAS IMPORTANTES**
- El bot está listo para producción
- Solo falta el despliegue en DonWeb
- La configuración será específica para entorno Linux
- Se mantendrá la funcionalidad actual sin cambios
- Soporte disponible durante todo el proceso

---

**Última actualización:** [Fecha actual]
**Estado:** Pendiente de pago y despliegue
**Responsable:** [Tu nombre] 