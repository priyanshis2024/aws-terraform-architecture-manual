from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from sqlalchemy import create_engine, Column, Integer, String
from sqlalchemy.orm import sessionmaker, declarative_base
import os

app = FastAPI(title="User Service")

# DB configuration (environment variables)
DB_HOST = os.getenv("DB_HOST")
DB_NAME = os.getenv("DB_NAME")
DB_USER = os.getenv("DB_USER")
DB_PASS = os.getenv("DB_PASS")
DB_PORT = int(os.getenv("DB_PORT"))

DATABASE_URL = f"postgresql://{DB_USER}:{DB_PASS}@{DB_HOST}:{DB_PORT}/{DB_NAME}"

# SQLAlchemy setup
engine = create_engine(DATABASE_URL, echo=True)
SessionLocal = sessionmaker(bind=engine)
Base = declarative_base()

# SQLAlchemy model
class UserModel(Base):
    __tablename__ = "users"

    user_id = Column(Integer, primary_key=True, index=True)
    name = Column(String, nullable=False)
    email = Column(String, nullable=False, unique=True)

# Create tables if they don't exist
Base.metadata.create_all(bind=engine)

# Pydantic schemas
class User(BaseModel):
    name: str
    email: str

class UpdateUser(User):
    pass

# CRUD operations
@app.post("/users", status_code=201)
def create_user(user: User):
    session = SessionLocal()
    db_user = UserModel(name=user.name, email=user.email)
    session.add(db_user)
    session.commit()
    session.refresh(db_user)
    session.close()
    return {"user_id": db_user.user_id, "name": db_user.name, "email": db_user.email}

@app.get("/users")
def read_users():
    session = SessionLocal()
    users = session.query(UserModel).all()
    session.close()
    return [{"user_id": u.user_id, "name": u.name, "email": u.email} for u in users]

@app.put("/users/{user_id}")
def update_user(user_id: int, user: UpdateUser):
    session = SessionLocal()
    db_user = session.query(UserModel).filter(UserModel.user_id == user_id).first()
    if not db_user:
        session.close()
        raise HTTPException(status_code=404, detail="User not found")
    db_user.name = user.name
    db_user.email = user.email
    session.commit()
    session.close()
    return {"message": "User updated"}

@app.delete("/users/{user_id}")
def delete_user(user_id: int):
    session = SessionLocal()
    db_user = session.query(UserModel).filter(UserModel.user_id == user_id).first()
    if not db_user:
        session.close()
        raise HTTPException(status_code=404, detail="User not found")
    session.delete(db_user)
    session.commit()
    session.close()
    return {"message": "User deleted"}
