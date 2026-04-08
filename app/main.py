from fastapi import FastAPI
from app.routers import users, cars, rentals

app = FastAPI(title="Car Rental API", version="1.0")

app.include_router(users.router)
app.include_router(cars.router)
app.include_router(rentals.router)

@app.get("/")
def root():
    return {"message": "Car Rental API is running"}