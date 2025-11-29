import os
from datetime import datetime
from typing import List
from fastapi import FastAPI, Depends, HTTPException, UploadFile, File, Form
from fastapi.security import OAuth2PasswordRequestForm
from fastapi.middleware.cors import CORSMiddleware
from sqlalchemy.orm import Session

# Importaciones de nuestros módulos (la magia de la modularización)
from database import engine, Base, get_db
from models import UserDB, PackageDB
from schemas import UserCreate, PackageOut
from auth import verify_password, get_password_hash, create_access_token, get_current_user

# Crear las tablas en la BD si no existen
Base.metadata.create_all(bind=engine)

# Configuración de carpeta para evidencias
UPLOAD_DIR = "evidencias"
os.makedirs(UPLOAD_DIR, exist_ok=True)

app = FastAPI(title="Paquexpress API Modular")

# --- CONFIGURACIÓN CORS (CRUCIAL PARA FLUTTER/WEB) ---
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"], # En producción, cambia esto por tu dominio real
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# --- RUTAS DE AUTENTICACIÓN ---

@app.post("/register", status_code=201)
async def register_user(user: UserCreate, db: Session = Depends(get_db)):
    # 1. Verificar si el usuario ya existe
    db_user = db.query(UserDB).filter(UserDB.username == user.username).first()
    if db_user:
        raise HTTPException(status_code=400, detail="El usuario ya existe")
    
    # 2. Encriptar contraseña y guardar
    hashed_password = get_password_hash(user.password)
    new_user = UserDB(username=user.username, password_hash=hashed_password, full_name=user.full_name)
    db.add(new_user)
    db.commit()
    db.refresh(new_user)
    return {"message": "Usuario creado exitosamente"}

@app.post("/token")
async def login(form_data: OAuth2PasswordRequestForm = Depends(), db: Session = Depends(get_db)):
    # 1. Buscar usuario
    user = db.query(UserDB).filter(UserDB.username == form_data.username).first()
    # 2. Verificar contraseña
    if not user or not verify_password(form_data.password, user.password_hash):
        raise HTTPException(status_code=400, detail="Usuario o contraseña incorrectos")
    
    # 3. Generar token
    access_token = create_access_token(data={"sub": user.username})
    return {"access_token": access_token, "token_type": "bearer"}

# --- RUTAS DE NEGOCIO (PAQUETES) ---

@app.get("/packages", response_model=List[PackageOut])
async def get_my_packages(current_user: UserDB = Depends(get_current_user), db: Session = Depends(get_db)):
    """Retorna los paquetes pendientes asignados al usuario logueado."""
    packages = db.query(PackageDB).filter(
        PackageDB.assigned_to == current_user.id,
        PackageDB.status == 'PENDING'
    ).all()
    return packages

@app.post("/deliver/{package_id}")
async def deliver_package(
    package_id: int,
    lat: float = Form(...),
    lon: float = Form(...),
    file: UploadFile = File(...),
    current_user: UserDB = Depends(get_current_user),
    db: Session = Depends(get_db)
):
    """Registra la entrega: guarda la foto y actualiza el estado."""
    package = db.query(PackageDB).filter(PackageDB.id == package_id).first()
    if not package:
        raise HTTPException(status_code=404, detail="Paquete no encontrado")
    
    # 1. Guardar la imagen en disco
    file_location = f"{UPLOAD_DIR}/{package.tracking_number}_evidence.jpg"
    with open(file_location, "wb+") as file_object:
        file_object.write(file.file.read())
    
    # 2. Actualizar base de datos
    package.status = "DELIVERED"
    package.evidence_photo_path = file_location
    package.delivery_latitude = lat
    package.delivery_longitude = lon
    package.delivered_at = datetime.utcnow()
    
    db.commit()
    return {"message": "Entrega registrada exitosamente"}

if __name__ == "__main__":
    import uvicorn
    # 0.0.0.0 permite que otros dispositivos (tu celular) se conecten
    uvicorn.run(app, host="0.0.0.0", port=8000)
