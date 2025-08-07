import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

class Helpers {
  constructor() {
    this.projectRoot = path.resolve(__dirname, '../../');
  }

  // Utilidades de archivos
  fileExists(filePath) {
    return fs.existsSync(filePath);
  }

  readJsonFile(filePath) {
    try {
      const content = fs.readFileSync(filePath, 'utf-8');
      return JSON.parse(content);
    } catch (error) {
      console.error(`Error reading JSON file ${filePath}:`, error);
      return null;
    }
  }

  writeJsonFile(filePath, data) {
    try {
      fs.writeFileSync(filePath, JSON.stringify(data, null, 2), 'utf-8');
      return true;
    } catch (error) {
      console.error(`Error writing JSON file ${filePath}:`, error);
      return false;
    }
  }

  ensureDirectory(dirPath) {
    if (!fs.existsSync(dirPath)) {
      fs.mkdirSync(dirPath, { recursive: true });
    }
  }

  // Utilidades de validación
  isValidPhone(phone) {
    const phoneRegex = /^[0-9]+@[a-z]+\.[a-z]+$/;
    return phoneRegex.test(phone);
  }

  isValidMessage(message) {
    return message && typeof message === 'string' && message.trim().length > 0;
  }

  sanitizeText(text) {
    return text.trim().replace(/[<>]/g, '');
  }

  // Utilidades de tiempo
  getCurrentTimestamp() {
    return new Date().toISOString();
  }

  formatDate(date) {
    return new Intl.DateTimeFormat('es-AR', {
      year: 'numeric',
      month: 'long',
      day: 'numeric',
      hour: '2-digit',
      minute: '2-digit'
    }).format(date);
  }

  isRecent(timestamp, minutes = 5) {
    const now = new Date();
    const time = new Date(timestamp);
    const diffInMinutes = (now - time) / (1000 * 60);
    return diffInMinutes <= minutes;
  }

  // Utilidades de strings
  truncateText(text, maxLength = 100) {
    if (text.length <= maxLength) return text;
    return text.substring(0, maxLength) + '...';
  }

  capitalizeFirst(text) {
    return text.charAt(0).toUpperCase() + text.slice(1).toLowerCase();
  }

  generateId() {
    return Date.now().toString(36) + Math.random().toString(36).substr(2);
  }

  // Utilidades de arrays y objetos
  deepClone(obj) {
    return JSON.parse(JSON.stringify(obj));
  }

  mergeObjects(target, source) {
    return { ...target, ...source };
  }

  filterObject(obj, predicate) {
    return Object.fromEntries(
      Object.entries(obj).filter(([key, value]) => predicate(key, value))
    );
  }

  // Utilidades de configuración
  loadConfig() {
    const configPath = path.join(__dirname, '../config/settings.json');
    return this.readJsonFile(configPath) || {};
  }

  getConfig(key, defaultValue = null) {
    const config = this.loadConfig();
    return this.getNestedValue(config, key, defaultValue);
  }

  getNestedValue(obj, path, defaultValue = null) {
    const keys = path.split('.');
    let current = obj;
    
    for (const key of keys) {
      if (current && typeof current === 'object' && key in current) {
        current = current[key];
      } else {
        return defaultValue;
      }
    }
    
    return current;
  }

  // Utilidades de sistema
  getSystemInfo() {
    return {
      platform: process.platform,
      arch: process.arch,
      nodeVersion: process.version,
      memoryUsage: process.memoryUsage(),
      uptime: process.uptime()
    };
  }

  formatBytes(bytes) {
    if (bytes === 0) return '0 Bytes';
    const k = 1024;
    const sizes = ['Bytes', 'KB', 'MB', 'GB'];
    const i = Math.floor(Math.log(bytes) / Math.log(k));
    return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i];
  }

  // Utilidades de errores
  handleError(error, context = '') {
    const errorInfo = {
      message: error.message,
      stack: error.stack,
      context,
      timestamp: this.getCurrentTimestamp()
    };

    console.error('Error occurred:', errorInfo);
    return errorInfo;
  }

  isRetryableError(error) {
    const retryableErrors = [
      'ECONNRESET',
      'ETIMEDOUT',
      'ENOTFOUND',
      'ECONNREFUSED'
    ];
    
    return retryableErrors.some(errType => 
      error.message.includes(errType) || error.code === errType
    );
  }

  // Utilidades de validación de entrada
  validateMenuInput(input) {
    if (!this.isValidMessage(input)) {
      return { valid: false, error: 'Mensaje vacío o inválido' };
    }

    const sanitized = this.sanitizeText(input);
    if (sanitized.length > 1000) {
      return { valid: false, error: 'Mensaje demasiado largo' };
    }

    return { valid: true, sanitized };
  }

  // Utilidades de logging
  createLogEntry(level, message, data = {}) {
    return {
      timestamp: this.getCurrentTimestamp(),
      level,
      message,
      data,
      systemInfo: this.getSystemInfo()
    };
  }

  // Utilidades de performance
  measureTime(fn, name = 'Function') {
    const start = performance.now();
    const result = fn();
    const end = performance.now();
    
    console.log(`${name} took ${(end - start).toFixed(2)}ms`);
    return result;
  }

  async measureTimeAsync(fn, name = 'Async Function') {
    const start = performance.now();
    const result = await fn();
    const end = performance.now();
    
    console.log(`${name} took ${(end - start).toFixed(2)}ms`);
    return result;
  }
}

export default Helpers; 