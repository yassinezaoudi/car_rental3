from fastapi import APIRouter

router = APIRouter()

@router.get("/")
def get_rentals():
    return {"message": "rentals working"}