import pkg from 'whatsapp-web.js';
import qrcode from 'qrcode-terminal';
import QRCode from 'qrcode';
import MenuManager from './menu.js';
import SessionManager from './session.js';
import Logger from '../utils/logger.js';
import Helpers from '../utils/helpers.js';

// Inicializar módulos
const menuManager = new MenuManager();
const sessionManager = new SessionManager();
const logger = new Logger();
const helpers = new Helpers();

// Configuración del bot
const config = helpers.loadConfig();

// Variables para comunicación con Electron
let updateBotStatus = null;
let updateQR = null;
let sendConsoleMessage = null;

// Función para establecer las funciones de comunicación con Electron
export function setElectronCallbacks(statusCallback, qrCallback, consoleCallback) {
  updateBotStatus = statusCallback;
  updateQR = qrCallback;
  sendConsoleMessage = consoleCallback;
}

// Función para actualizar estado
function updateStatus(status, details = '') {
  console.log(`BOT_STATUS:${status.toUpperCase()}`);
  console.log(`📊 Estado: ${status} - ${details}`);
  
  if (updateBotStatus) {
    updateBotStatus(status, details);
  }
  
  // Enviar mensaje a la consola de Electron
  if (sendConsoleMessage) {
    sendConsoleMessage(`Estado del bot: ${status} - ${details}`, 'info');
  }
  
  logger.info(`Estado del bot: ${status}`);
}

// Función para actualizar QR
function updateQRCode(qr) {
  if (updateQR) {
    updateQR(qr);
  }
}

// Función para reiniciar la sesión de WhatsApp
async function resetWhatsAppSession() {
  try {
    updateStatus('reiniciando', 'Reiniciando sesión de WhatsApp');
    logger.info('Reiniciando sesión de WhatsApp');
    
    // Cerrar el cliente actual
    await client.destroy();
    
    // Usar el módulo de sesión
    await sessionManager.resetSession();
    
    // Reinicializar el cliente
    client.initialize();
    updateStatus('conectando', 'Esperando nuevo código QR');
    logger.success('Cliente reinicializado, espere el nuevo QR');
    
  } catch (error) {
    updateStatus('error', 'Error al reiniciar sesión');
    logger.errorOccurred(error, 'resetWhatsAppSession');
  }
}

const { Client, LocalAuth } = pkg;

// Crear instancia de WhatsApp Client con autenticación local
const client = new Client({
  authStrategy: new LocalAuth(),
  puppeteer: config.whatsapp?.puppeteer || {
    headless: true,
    args: ['--no-sandbox', '--disable-setuid-sandbox']
  }
});

// Evento de inicialización
updateStatus('iniciando', 'Inicializando bot de WhatsApp');

// Mostrar QR por consola y enviar a la interfaz
client.on('qr', async qr => {
  updateStatus('esperando qr', 'Código QR generado, escanea con WhatsApp');
  
  // Limpiar consola para mostrar siempre el QR vigente
  console.clear();
  console.log('QR_CODE_START');
  console.log('Escanee este código QR con WhatsApp (si expira, espere uno nuevo):\n');
  
  // QR en tamaño grande para facilitar el escaneo
  qrcode.generate(qr, { small: false });
  console.log('QR_CODE_END');
  
  try {
    // Generar QR como imagen base64
    const qrImageData = await QRCode.toDataURL(qr, {
      width: 300,
      margin: 2,
      color: {
        dark: '#000000',
        light: '#FFFFFF'
      }
    });
    
    // Enviar QR visual a la interfaz de Electron
    updateQRCode(qrImageData);
    
    logger.qrGenerated();
  } catch (error) {
    console.error('Error generando QR visual:', error);
    // Fallback al texto ASCII si falla la generación visual
    updateQRCode(qr);
  }
});

client.on('ready', () => {
  updateStatus('conectado', 'Bot listo para recibir mensajes');
  console.log('BOT_STATUS:READY');
  console.log('✅ Bot listo para recibir mensajes');
  
  // Limpiar QR cuando el bot esté conectado
  if (updateQR) {
    updateQR('');
  }
  
  logger.botStart();
});

client.on('authenticated', () => {
  updateStatus('conectando', 'Autenticación exitosa, preparando bot');
  console.log('BOT_STATUS:AUTHENTICATED');
  console.log('🔐 Autenticación exitosa');
  logger.success('Autenticación exitosa');
});

client.on('auth_failure', () => {
  updateStatus('error', 'Error de autenticación');
  console.log('BOT_STATUS:AUTH_FAILED');
  console.log('❌ Error de autenticación');
  logger.error('Error de autenticación');
});

client.on('disconnected', () => {
  updateStatus('error', 'Bot desconectado');
  console.log('BOT_STATUS:DISCONNECTED');
  console.log('🔌 Bot desconectado');
  logger.warning('Bot desconectado');
});

client.on('message', async msg => {
  const from = msg.from;
  const text = msg.body.trim();

  // Validar entrada
  const validation = helpers.validateMenuInput(text);
  if (!validation.valid) {
    logger.warning(`Mensaje inválido de ${from}: ${validation.error}`);
    return;
  }

  logger.messageReceived(from, validation.sanitized);

  // Comando especial para reiniciar sesión
  if (text.toLowerCase() === 'reset' || text.toLowerCase() === 'reiniciar') {
    await client.sendMessage(from, '🔄 Reiniciando sesión de WhatsApp...');
    await resetWhatsAppSession();
    return;
  }

  // Control de mensajes consecutivos rápidos
  const now = Date.now();
  const isSpam = menuManager.checkSpam(from, now);

  // Procesar mensaje usando el módulo de menú
  const response = menuManager.processMessage(from, validation.sanitized);
  
  // Enviar respuesta
  await client.sendMessage(from, response);
  logger.messageSent(from, response);

  // Marcar que el bot respondió (para resetear el contador de spam)
  menuManager.markBotResponse(from);

  // Si detectamos spam, enviar advertencia
  if (isSpam) {
    const spamWarning = menuManager.getSpamWarning();
    await client.sendMessage(from, spamWarning);
    logger.warning(`Spam detectado de ${from}`);
  }
});

// Inicializar cliente
updateStatus('conectando', 'Conectando con WhatsApp Web');
logger.info('Inicializando bot de WhatsApp');
client.initialize();

// Exportar funciones para uso externo
export { resetWhatsAppSession, client }; 