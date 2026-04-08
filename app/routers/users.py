from fastapi import APIRouter, HTTPException, Depends
from app.database import get_db_connection
from app.schemas import UserCreate, UserResponse

router = APIRouter(prefix="/users", tags=["users"])

@router.post("/", response_model=UserResponse)
def create_user(user: UserCreate):
    conn = get_db_connection()
    cur = conn.cursor()
    try:
        cur.execute("""
            INSERT INTO users (login, first_name, last_name, email, password_hash)
            VALUES (%s, %s, %s, %s, %s)
            RETURNING id, login, first_name, last_name, email, created_at
        """, (user.login, user.first_name, user.last_name, user.email, user.password_hash))
        new_user = cur.fetchone()
        conn.commit()
        return new_user
    except Exception as e:
        conn.rollback()
        raise HTTPException(status_code=400, detail=str(e))
    finally:
        cur.close()
        conn.close()

@router.get("/by-login/{login}", response_model=UserResponse)
def get_user_by_login(login: str):
    conn = get_db_connection()
    cur = conn.cursor()
    cur.execute("SELECT id, login, first_name, last_name, email, created_at FROM users WHERE login = %s", (login,))
    user = cur.fetchone()
    cur.close()
    conn.close()
    if not user:
        raise HTTPException(status_code=404, detail="User not found")
    return user

@router.get("/search", response_model=list[UserResponse])
def search_users(first_name: str, last_name: str):
    conn = get_db_connection()
    cur = conn.cursor()
    cur.execute("""
        SELECT id, login, first_name, last_name, email, created_at
        FROM users
        WHERE first_name ILIKE %s AND last_name ILIKE %s
    """, (f"%{first_name}%", f"%{last_name}%"))
    users = cur.fetchall()
    cur.close()
    conn.close()
    return users