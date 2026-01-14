const { app, BrowserWindow } = require('electron');
const path = require('path');

let mainWindow;

function createWindow() {
    mainWindow = new BrowserWindow({
        width: 1200,
        height: 800,
        webPreferences: {
            nodeIntegration: false,
            contextIsolation: true,
            webSecurity: false // 로컬 파일 접근을 위해
        },
        icon: path.join(__dirname, 'assets/icons/icon.png'),
        titleBarStyle: 'default',
        backgroundColor: '#000000'
    });

    // index.html 로드
    mainWindow.loadFile('index.html');

    // 개발자 도구 (선택사항 - 필요시 주석 해제)
    // mainWindow.webContents.openDevTools();

    mainWindow.on('closed', () => {
        mainWindow = null;
    });

    // 전체화면 모드 (선택사항)
    // mainWindow.setFullScreen(true);
}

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
