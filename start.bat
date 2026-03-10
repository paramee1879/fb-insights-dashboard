@echo off
echo Starting MetaInsights Dashboard...
if not exist frontend\node_modules (
    echo Installing frontend packages...
    cd frontend ^&^& npm install ^&^& cd ..
)
echo Installing Python packages...
cd backend ^&^& pip install -r requirements.txt -q ^&^& cd ..
start Backend cmd /k "cd backend ^&^& uvicorn main:app --reload --port 8000"
timeout /t 3 /nobreak >nul
start Frontend cmd /k "cd frontend ^&^& npm start"
