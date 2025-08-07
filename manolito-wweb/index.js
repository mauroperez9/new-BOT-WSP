#!/usr/bin/env node

// Archivo de entrada principal para el ejecutable
import { app, BrowserWindow, ipcMain } from 'electron';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

// Importar el bot y sus funciones
import { setElectronCallbacks, resetWhatsAppSession } from './src/core/bot.js';

console.log('🤖 Manolito Bot iniciando...');

// Variables globales
let mainWindow;
let botStatus = 'iniciando';
let qrCode = '';

// Función para crear la ventana principal
function createWindow() {
  mainWindow = new BrowserWindow({
    width: 1000,
    height: 800,
    minWidth: 900,
    minHeight: 700,
    webPreferences: {
      nodeIntegration: true,
      contextIsolation: false
    },
    title: '🤖 Manolito Bot - WhatsApp',
    resizable: true,
    autoHideMenuBar: true,
    icon: path.join(__dirname, 'src/ui/assets/icon.png'),
    show: false
  });

  // Centrar la ventana
  mainWindow.center();
  
  // Mostrar la ventana cuando esté lista
  mainWindow.once('ready-to-show', () => {
    mainWindow.show();
  });

  // Cargar el archivo HTML
  mainWindow.loadFile(path.join(__dirname, 'src/ui/index.html'));

  // Abrir DevTools en desarrollo
  if (process.env.NODE_ENV === 'development') {
    mainWindow.webContents.openDevTools();
  }

  // Evento cuando se cierra la ventana
  mainWindow.on('closed', () => {
    mainWindow = null;
  });
}

// Eventos de la aplicación
app.whenReady().then(() => {
  createWindow();
  
  // Configurar callbacks del bot para comunicación con la interfaz
  setElectronCallbacks(
    (status, details) => {
      botStatus = status;
      if (mainWindow) {
        mainWindow.webContents.send('bot-status-updated', { status, qrCode });
      }
    },
    (qr) => {
      qrCode = qr;
      if (mainWindow) {
        mainWindow.webContents.send('qr-updated', qr);
      }
    },
    (message, type) => {
      if (mainWindow) {
        mainWindow.webContents.send('console-message', { message, type });
      }
    }
  );
});

app.on('window-all-closed', () => {
  if (process.platform !== 'darwin') {
    app.quit();
  }
});

app.on('activate', () => {
  if (BrowserWindow.getAllWindows().length === 0) {
    createWindow();
  }
});

// Comunicación IPC para actualizar la interfaz
ipcMain.handle('get-bot-status', () => {
  return { status: botStatus, qrCode };
});

ipcMain.handle('reset-session', async () => {
  try {
    await resetWhatsAppSession();
    return { success: true };
  } catch (error) {
    return { success: false, error: error.message };
  }
});

// Función para enviar mensaje a la consola
export function sendConsoleMessage(message, type = 'info') {
  if (mainWindow) {
    mainWindow.webContents.send('console-message', { message, type });
  }
}

// Función para actualizar el estado del bot
export function updateBotStatus(status, qr = '') {
  botStatus = status;
  qrCode = qr;
  
  if (mainWindow) {
    mainWindow.webContents.send('bot-status-updated', { status, qrCode });
  }
}

// Función para actualizar el QR
export function updateQR(qr) {
  qrCode = qr;
  
  if (mainWindow) {
    mainWindow.webContents.send('qr-updated', qr);
  }
} 