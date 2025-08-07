import { app, BrowserWindow, ipcMain } from 'electron';
import path from 'path';
import { spawn } from 'child_process';
import { fileURLToPath } from 'url';
import fs from 'fs';

// Obtener la ruta del ejecutable actual
const getExecutablePath = () => {
  if (process.pkg) {
    return path.dirname(process.execPath);
  } else {
    const __filename = fileURLToPath(import.meta.url);
    return path.dirname(__filename);
  }
};

const executableDir = getExecutablePath();

let mainWindow;
let botProcess = null;

// Función para crear el HTML básico si no existe
function createBasicHTML() {
  const basicHTML = `
    <!DOCTYPE html>
    <html>
    <head>
      <title>🤖 Manolito Bot - WhatsApp</title>
      <meta charset="UTF-8">
      <style>
        body {
          font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
          margin: 0;
          padding: 20px;
          background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
          color: white;
          min-height: 100vh;
        }
        .container {
          max-width: 800px;
          margin: 0 auto;
          background: rgba(255, 255, 255, 0.1);
          border-radius: 15px;
          padding: 30px;
          backdrop-filter: blur(10px);
          box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
        }
        h1 {
          text-align: center;
          margin-bottom: 30px;
          font-size: 2.5em;
          text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        }
        .status {
          padding: 15px;
          margin: 15px 0;
          border-radius: 10px;
          font-weight: bold;
          text-align: center;
          transition: all 0.3s ease;
        }
        .connecting {
          background: rgba(255, 193, 7, 0.2);
          border: 2px solid #ffc107;
          color: #ffc107;
        }
        .ready {
          background: rgba(40, 167, 69, 0.2);
          border: 2px solid #28a745;
          color: #28a745;
        }
        .error {
          background: rgba(220, 53, 69, 0.2);
          border: 2px solid #dc3545;
          color: #dc3545;
        }
        .qr {
          font-family: 'Courier New', monospace;
          white-space: pre;
          background: rgba(0, 0, 0, 0.3);
          padding: 20px;
          border-radius: 10px;
          margin: 20px 0;
          text-align: center;
          font-size: 12px;
          line-height: 1.2;
          overflow-x: auto;
        }
        .buttons {
          text-align: center;
          margin: 20px 0;
        }
        button {
          background: rgba(255, 255, 255, 0.2);
          border: 2px solid rgba(255, 255, 255, 0.3);
          color: white;
          padding: 12px 24px;
          margin: 0 10px;
          border-radius: 25px;
          cursor: pointer;
          font-size: 16px;
          font-weight: bold;
          transition: all 0.3s ease;
        }
        button:hover {
          background: rgba(255, 255, 255, 0.3);
          transform: translateY(-2px);
          box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        }
        .info {
          background: rgba(255, 255, 255, 0.1);
          padding: 15px;
          border-radius: 10px;
          margin: 20px 0;
          text-align: center;
        }
        .loading {
          display: inline-block;
          width: 20px;
          height: 20px;
          border: 3px solid rgba(255, 255, 255, 0.3);
          border-radius: 50%;
          border-top-color: #fff;
          animation: spin 1s ease-in-out infinite;
        }
        @keyframes spin {
          to { transform: rotate(360deg); }
        }
      </style>
    </head>
    <body>
      <div class="container">
        <h1>🤖 Manolito Bot</h1>
        
        <div class="info">
          <p>Bot de WhatsApp con interfaz gráfica</p>
          <p>Escanea el código QR para conectar</p>
        </div>
        
        <div id="status" class="status connecting">
          <span class="loading"></span> Iniciando bot...
        </div>
        
        <div id="qr" class="qr"></div>
        
        <div class="buttons">
          <button onclick="startBot()">🔄 Reiniciar Bot</button>
          <button onclick="stopBot()">⏹️ Detener Bot</button>
        </div>
      </div>
      
      <script>
        const { ipcRenderer } = require('electron');
        
        ipcRenderer.on('bot-status', (event, data) => {
          const statusDiv = document.getElementById('status');
          statusDiv.innerHTML = data.message;
          statusDiv.className = 'status ' + data.status;
        });
        
        ipcRenderer.on('qr-code', (event, data) => {
          document.getElementById('qr').textContent = data.qr;
        });
        
        function startBot() {
          ipcRenderer.invoke('start-bot');
        }
        
        function stopBot() {
          ipcRenderer.invoke('stop-bot');
        }
        
        // Iniciar automáticamente al cargar
        window.addEventListener('load', () => {
          setTimeout(() => {
            startBot();
          }, 1000);
        });
      </script>
    </body>
    </html>
  `;
  
  const htmlPath = path.join(executableDir, 'index.html');
  fs.writeFileSync(htmlPath, basicHTML);
  return htmlPath;
}

function createWindow() {
  mainWindow = new BrowserWindow({
    width: 1000,
    height: 800,
    webPreferences: {
      nodeIntegration: true,
      contextIsolation: false,
      enableRemoteModule: true
    },
    title: '🤖 Manolito Bot - WhatsApp',
    resizable: true,
    show: false,
    autoHideMenuBar: true
  });

  // Buscar o crear el archivo HTML
  const htmlPaths = [
    path.join(executableDir, 'index-simple.html'),
    path.join(process.cwd(), 'index-simple.html'),
    path.join(__dirname, 'index-simple.html')
  ];

  let htmlPath = null;
  for (const path of htmlPaths) {
    if (fs.existsSync(path)) {
      htmlPath = path;
      break;
    }
  }

  if (!htmlPath) {
    htmlPath = createBasicHTML();
  }

  mainWindow.loadFile(htmlPath);
  
  mainWindow.once('ready-to-show', () => {
    mainWindow.show();
  });

  // Mostrar errores en la consola de desarrollo
  mainWindow.webContents.on('did-fail-load', (event, errorCode, errorDescription) => {
    console.error('Failed to load:', errorDescription);
  });

  // Prevenir que la ventana se cierre automáticamente
  mainWindow.on('close', (event) => {
    if (botProcess) {
      event.preventDefault();
      botProcess.kill();
      setTimeout(() => {
        mainWindow.destroy();
      }, 1000);
    }
  });
}

// Función para iniciar el bot
async function startBot() {
  return new Promise((resolve, reject) => {
    // Buscar el archivo del bot en diferentes ubicaciones
    const botPaths = [
      path.join(executableDir, 'src/core/bot.js'),
      path.join(process.cwd(), 'src/core/bot.js'),
      path.join(__dirname, '../core/bot.js'),
      path.join(executableDir, 'qr-bot-simple.js'), // Fallback para compatibilidad
      path.join(process.cwd(), 'qr-bot-simple.js'),
      path.join(__dirname, 'qr-bot-simple.js')
    ];

    let botPath = null;
    for (const path of botPaths) {
      if (fs.existsSync(path)) {
        botPath = path;
        console.log('Bot encontrado en:', path);
        break;
      }
    }

    if (!botPath) {
      reject(new Error('No se encontró el archivo bot.js'));
      return;
    }

    // Determinar el directorio de trabajo
    const workingDir = path.dirname(botPath);

    // Verificar si Node.js está disponible
    const nodePath = process.execPath;
    
    botProcess = spawn(nodePath, [botPath], {
      cwd: workingDir,
      stdio: ['pipe', 'pipe', 'pipe'],
      env: { ...process.env, NODE_ENV: 'production' }
    });

    let qrData = '';
    let isCapturingQR = false;
    let isReady = false;

    botProcess.stdout.on('data', (data) => {
      const output = data.toString();
      
      // Detectar inicio de QR
      if (output.includes('QR_CODE_START')) {
        isCapturingQR = true;
        qrData = '';
        mainWindow.webContents.send('bot-status', { 
          status: 'connecting', 
          message: '🔄 Generando código QR...' 
        });
      }
      // Detectar fin de QR
      else if (output.includes('QR_CODE_END')) {
        isCapturingQR = false;
        if (qrData.trim()) {
          mainWindow.webContents.send('qr-code', { qr: qrData });
        }
      }
      // Detectar estado del bot
      else if (output.includes('BOT_STATUS:READY')) {
        isReady = true;
        mainWindow.webContents.send('bot-status', { 
          status: 'ready', 
          message: '✅ Bot conectado y en línea' 
        });
      }
      else if (output.includes('BOT_STATUS:AUTHENTICATED')) {
        mainWindow.webContents.send('bot-status', { 
          status: 'ready', 
          message: '🔐 Autenticación exitosa' 
        });
      }
      else if (output.includes('BOT_STATUS:AUTH_FAILED')) {
        mainWindow.webContents.send('bot-status', { 
          status: 'error', 
          message: '❌ Error de autenticación' 
        });
      }
      else if (output.includes('BOT_STATUS:DISCONNECTED')) {
        mainWindow.webContents.send('bot-status', { 
          status: 'error', 
          message: '🔌 Bot desconectado' 
        });
      }
      // Capturar QR code
      else if (isCapturingQR && !isReady) {
        qrData += output;
      }
    });

    botProcess.stderr.on('data', (data) => {
      console.error('Bot error:', data.toString());
    });

    botProcess.on('close', (code) => {
      botProcess = null;
      mainWindow.webContents.send('bot-status', { 
        status: 'error', 
        message: '⏹️ Bot detenido' 
      });
    });

    botProcess.on('error', (error) => {
      console.error('Error starting bot:', error);
      reject(error);
    });

    // Esperar un poco para que el proceso se inicialice
    setTimeout(() => {
      resolve({ success: true, message: 'Bot iniciado correctamente' });
    }, 1000);
  });
}

// Inicializar la aplicación
app.whenReady().then(() => {
  createWindow();

  app.on('activate', () => {
    if (BrowserWindow.getAllWindows().length === 0) {
      createWindow();
    }
  });
});

app.on('window-all-closed', () => {
  if (process.platform !== 'darwin') {
    app.quit();
  }
});

// Manejar el inicio del bot
ipcMain.handle('start-bot', async () => {
  if (botProcess) {
    return { success: false, message: 'El bot ya está ejecutándose' };
  }

  try {
    const result = await startBot();
    return result;
  } catch (error) {
    console.error('Error starting bot:', error);
    return { success: false, message: error.message };
  }
});

// Manejar la detención del bot
ipcMain.handle('stop-bot', async () => {
  if (botProcess) {
    botProcess.kill();
    botProcess = null;
    return { success: true, message: 'Bot detenido' };
  }
  return { success: false, message: 'No hay bot ejecutándose' };
});

// Limpiar al cerrar la aplicación
app.on('before-quit', () => {
  if (botProcess) {
    botProcess.kill();
  }
}); 