from pydantic import BaseModel
from datetime import datetime
from typing import Optional

class UserCreate(BaseModel):
    login: str
    first_name: str
    last_name: str
    email: str
    password_hash: str

class UserResponse(BaseModel):
    id: int
    login: str
    first_name: str
    last_name: str
    email: str
    created_at: datetime

class CarCreate(BaseModel):
    brand: str
    model: str
    year: int
    class_: str  # 'class' is reserved
    license_plate: str
    daily_rate: float

class CarResponse(BaseModel):
    id: int
    brand: str
    model: str
    year: int
    class_: str
    license_plate: str
    daily_rate: float
    status: str

class RentalCreate(BaseModel):
    user_id: int
    car_id: int
    start_date: datetime
    end_date: datetime

class RentalResponse(BaseModel):
    id: int
    user_id: int
    car_id: int
    start_date: datetime
    end_date: Optional[datetime]
    total_cost: Optional[float]
    status: str