import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

class Logger {
  constructor() {
    this.logDir = path.join(process.cwd(), 'logs');
    this.logFile = path.join(this.logDir, 'bot.log');
    this.maxSize = 10 * 1024 * 1024; // 10MB
    this.maxFiles = 5;
    
    this.ensureLogDirectory();
  }

  ensureLogDirectory() {
    if (!fs.existsSync(this.logDir)) {
      fs.mkdirSync(this.logDir, { recursive: true });
    }
  }

  getTimestamp() {
    return new Date().toISOString();
  }

  formatMessage(level, message, data = null) {
    const timestamp = this.getTimestamp();
    let formattedMessage = `[${timestamp}] [${level.toUpperCase()}] ${message}`;
    
    if (data) {
      formattedMessage += ` | Data: ${JSON.stringify(data)}`;
    }
    
    return formattedMessage;
  }

  writeToFile(message) {
    try {
      // Verificar tamaño del archivo
      if (fs.existsSync(this.logFile)) {
        const stats = fs.statSync(this.logFile);
        if (stats.size > this.maxSize) {
          this.rotateLogs();
        }
      }

      fs.appendFileSync(this.logFile, message + '\n');
    } catch (error) {
      console.error('Error writing to log file:', error);
    }
  }

  rotateLogs() {
    try {
      // Rotar archivos de log existentes
      for (let i = this.maxFiles - 1; i > 0; i--) {
        const oldFile = `${this.logFile}.${i}`;
        const newFile = `${this.logFile}.${i + 1}`;
        
        if (fs.existsSync(oldFile)) {
          if (i === this.maxFiles - 1) {
            fs.unlinkSync(oldFile);
          } else {
            fs.renameSync(oldFile, newFile);
          }
        }
      }

      // Renombrar archivo actual
      if (fs.existsSync(this.logFile)) {
        fs.renameSync(this.logFile, `${this.logFile}.1`);
      }
    } catch (error) {
      console.error('Error rotating logs:', error);
    }
  }

  log(level, message, data = null) {
    const formattedMessage = this.formatMessage(level, message, data);
    
    // Escribir a archivo
    this.writeToFile(formattedMessage);
    
    // Mostrar en consola
    const emoji = this.getLevelEmoji(level);
    console.log(`${emoji} ${formattedMessage}`);
  }

  getLevelEmoji(level) {
    const emojis = {
      info: 'ℹ️',
      success: '✅',
      warning: '⚠️',
      error: '❌',
      debug: '🔍'
    };
    return emojis[level] || '📝';
  }

  info(message, data = null) {
    this.log('info', message, data);
  }

  success(message, data = null) {
    this.log('success', message, data);
  }

  warning(message, data = null) {
    this.log('warning', message, data);
  }

  error(message, data = null) {
    this.log('error', message, data);
  }

  debug(message, data = null) {
    this.log('debug', message, data);
  }

  // Logs específicos del bot
  botStart() {
    this.success('Bot iniciado correctamente');
  }

  botStop() {
    this.info('Bot detenido');
  }

  qrGenerated() {
    this.info('Código QR generado');
  }

  userConnected(phone) {
    this.success(`Usuario conectado: ${phone}`);
  }

  userDisconnected(phone) {
    this.warning(`Usuario desconectado: ${phone}`);
  }

  messageReceived(phone, message) {
    this.debug(`Mensaje recibido de ${phone}: ${message.substring(0, 50)}...`);
  }

  messageSent(phone, message) {
    this.debug(`Mensaje enviado a ${phone}: ${message.substring(0, 50)}...`);
  }

  sessionReset() {
    this.info('Sesión de WhatsApp reiniciada');
  }

  errorOccurred(error, context = '') {
    this.error(`Error en ${context}: ${error.message}`, {
      stack: error.stack,
      context
    });
  }

  getLogStats() {
    try {
      if (!fs.existsSync(this.logFile)) {
        return { size: 0, lines: 0 };
      }

      const stats = fs.statSync(this.logFile);
      const content = fs.readFileSync(this.logFile, 'utf-8');
      const lines = content.split('\n').filter(line => line.trim()).length;

      return {
        size: stats.size,
        lines,
        lastModified: stats.mtime
      };
    } catch (error) {
      return { size: 0, lines: 0, error: error.message };
    }
  }

  clearLogs() {
    try {
      if (fs.existsSync(this.logFile)) {
        fs.unlinkSync(this.logFile);
      }
      this.info('Logs limpiados');
    } catch (error) {
      this.error('Error al limpiar logs', error);
    }
  }
}

export default Logger; 