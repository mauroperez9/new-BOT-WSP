import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

class SessionManager {
  constructor() {
    this.sessionDir = path.join(process.cwd(), '.wwebjs_auth');
    this.cacheDir = path.join(process.cwd(), '.wwebjs_cache');
  }

  async resetSession() {
    try {
      console.log('🔄 Reiniciando sesión de WhatsApp...');
      
      // Eliminar archivos de sesión
      if (fs.existsSync(this.sessionDir)) {
        fs.rmSync(this.sessionDir, { recursive: true, force: true });
        console.log('✅ Archivos de sesión eliminados');
      }

      // Eliminar caché
      if (fs.existsSync(this.cacheDir)) {
        fs.rmSync(this.cacheDir, { recursive: true, force: true });
        console.log('✅ Caché eliminado');
      }

      return true;
    } catch (error) {
      console.error('❌ Error al reiniciar sesión:', error);
      return false;
    }
  }

  getSessionInfo() {
    const info = {
      sessionExists: fs.existsSync(this.sessionDir),
      cacheExists: fs.existsSync(this.cacheDir),
      sessionSize: 0,
      cacheSize: 0
    };

    if (info.sessionExists) {
      info.sessionSize = this.getDirectorySize(this.sessionDir);
    }

    if (info.cacheExists) {
      info.cacheSize = this.getDirectorySize(this.cacheDir);
    }

    return info;
  }

  getDirectorySize(dirPath) {
    try {
      let totalSize = 0;
      const files = fs.readdirSync(dirPath, { withFileTypes: true });
      
      for (const file of files) {
        const filePath = path.join(dirPath, file.name);
        if (file.isDirectory()) {
          totalSize += this.getDirectorySize(filePath);
        } else {
          totalSize += fs.statSync(filePath).size;
        }
      }
      
      return totalSize;
    } catch (error) {
      return 0;
    }
  }

  formatBytes(bytes) {
    if (bytes === 0) return '0 Bytes';
    const k = 1024;
    const sizes = ['Bytes', 'KB', 'MB', 'GB'];
    const i = Math.floor(Math.log(bytes) / Math.log(k));
    return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i];
  }

  async cleanupOldSessions() {
    try {
      const sessionInfo = this.getSessionInfo();
      
      if (sessionInfo.sessionSize > 50 * 1024 * 1024) { // Más de 50MB
        console.log('🧹 Limpiando sesiones antiguas...');
        await this.resetSession();
        return true;
      }
      
      return false;
    } catch (error) {
      console.error('❌ Error al limpiar sesiones:', error);
      return false;
    }
  }

  isSessionValid() {
    try {
      if (!fs.existsSync(this.sessionDir)) {
        return false;
      }

      const files = fs.readdirSync(this.sessionDir);
      return files.length > 0;
    } catch (error) {
      return false;
    }
  }

  getSessionStatus() {
    const info = this.getSessionInfo();
    
    if (!info.sessionExists) {
      return {
        status: 'none',
        message: 'No hay sesión guardada',
        needsQR: true
      };
    }

    if (!this.isSessionValid()) {
      return {
        status: 'invalid',
        message: 'Sesión corrupta o inválida',
        needsQR: true
      };
    }

    return {
      status: 'valid',
      message: 'Sesión válida encontrada',
      needsQR: false,
      size: this.formatBytes(info.sessionSize)
    };
  }
}

export default SessionManager; 