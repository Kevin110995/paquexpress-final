from pydantic import BaseModel

# --- MODELOS DE ENTRADA (INPUT) ---

# Esquema para recibir datos al registrar un usuario
class UserCreate(BaseModel):
    username: str
    password: str
    full_name: str

# --- MODELOS DE SALIDA (OUTPUT) ---

# Esquema para enviar los datos del paquete al Frontend
# (Ocultamos campos internos o sensibles si los hubiera)
class PackageOut(BaseModel):
    id: int
    tracking_number: str
    address: str
    customer_name: str
    status: str
    latitude: float
    longitude: float

    # Configuración necesaria para que Pydantic lea los objetos de la BD (SQLAlchemy)
    class Config:
        from_attributes = True