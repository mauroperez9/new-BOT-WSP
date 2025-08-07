import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

class MenuManager {
  constructor() {
    this.menuPath = path.join(__dirname, '../config/menu.json');
    this.menu = this.loadMenu();
    this.userState = new Map();
    this.userMsgMonitor = new Map();
  }

  loadMenu() {
    try {
      const menuData = fs.readFileSync(this.menuPath, 'utf-8');
      return JSON.parse(menuData);
    } catch (error) {
      console.error('❌ Error al cargar el menú:', error);
      throw new Error('No se pudo cargar el archivo de menú');
    }
  }

  getNode(id) {
    return this.menu[id] ?? null;
  }

  getStartNode() {
    return 'root';
  }

  getUserState(phone) {
    return this.userState.get(phone) || this.getStartNode();
  }

  setUserState(phone, nodeId) {
    this.userState.set(phone, nodeId);
  }

  resetUserState(phone) {
    this.userState.set(phone, this.getStartNode());
  }

  getMessageMonitor(phone) {
    return this.userMsgMonitor.get(phone) || { lastTime: 0, rapidCount: 0, lastResponseTime: 0 };
  }

  setMessageMonitor(phone, monitor) {
    this.userMsgMonitor.set(phone, monitor);
  }

  processMessage(phone, text) {
    const currentId = this.getUserState(phone);
    const currentNode = this.getNode(currentId);

    // Comandos especiales
    if (text.toLowerCase() === 'hola') {
      this.resetUserState(phone);
      return this.getNode(this.getStartNode()).text;
    }

    // Navegación del menú
    if (currentNode?.options && currentNode.options[text]) {
      const nextId = currentNode.options[text];
      this.setUserState(phone, nextId);
      const nextNode = this.getNode(nextId);
      return nextNode?.text || '❌ Opción no válida. Intente de nuevo.';
    }

    // Si no hay opciones válidas
    return currentNode?.text || '❌ Opción no válida. Intente de nuevo.';
  }

  checkSpam(phone, currentTime) {
    const monitor = this.getMessageMonitor(phone);
    const RAPID_INTERVAL = 1000; // Reducido a 1 segundo
    const MAX_RAPID_BEFORE_ALERT = 3; // Aumentado a 3 mensajes
    const RESET_AFTER_RESPONSE = 5000; // Reset después de 5 segundos sin respuesta

    // Si han pasado más de 5 segundos desde la última respuesta del bot, resetear contador
    if (currentTime - monitor.lastResponseTime > RESET_AFTER_RESPONSE) {
      monitor.rapidCount = 0;
    }

    if (currentTime - monitor.lastTime < RAPID_INTERVAL) {
      monitor.rapidCount += 1;
    } else {
      // Solo resetear si no es spam real
      if (monitor.rapidCount < MAX_RAPID_BEFORE_ALERT) {
        monitor.rapidCount = 0;
      }
    }

    monitor.lastTime = currentTime;
    this.setMessageMonitor(phone, monitor);

    return monitor.rapidCount >= MAX_RAPID_BEFORE_ALERT;
  }

  // Marcar que el bot respondió (para resetear el contador de spam)
  markBotResponse(phone) {
    const monitor = this.getMessageMonitor(phone);
    monitor.lastResponseTime = Date.now();
    monitor.rapidCount = 0; // Resetear contador después de respuesta
    this.setMessageMonitor(phone, monitor);
  }

  getSpamWarning() {
    return '⚠️ Estoy recibiendo muchos mensajes seguidos. Por favor, espera mi respuesta antes de enviar otro mensaje.';
  }

  reloadMenu() {
    try {
      this.menu = this.loadMenu();
      console.log('✅ Menú recargado correctamente');
    } catch (error) {
      console.error('❌ Error al recargar el menú:', error);
    }
  }
}

export default MenuManager; 