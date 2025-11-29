from sqlalchemy import Column, Integer, String, Float, DateTime, ForeignKey
from database import Base

class UserDB(Base):
    __tablename__ = "users"
    id = Column(Integer, primary_key=True, index=True)
    username = Column(String(50), unique=True, index=True)
    password_hash = Column(String(255))
    full_name = Column(String(100))

class PackageDB(Base):
    __tablename__ = "packages"
    id = Column(Integer, primary_key=True, index=True)
    tracking_number = Column(String(20), unique=True)
    address = Column(String(255))
    customer_name = Column(String(100))
    latitude = Column(Float)
    longitude = Column(Float)
    status = Column(String(20), default="PENDING")
    assigned_to = Column(Integer, ForeignKey("users.id"))
    evidence_photo_path = Column(String(255), nullable=True)
    delivery_latitude = Column(Float, nullable=True)
    delivery_longitude = Column(Float, nullable=True)
    delivered_at = Column(DateTime, nullable=True)