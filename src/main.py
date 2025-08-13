from fastapi import FastAPI
from .config import settings

from .auth.router import router as auth_router
from .posts.router import router as posts_router

app = FastAPI(title=settings.APP_NAME)


@app.get("/healthz")
def health():
    return {"status": "ok"}

app.include_router(auth_router, prefix="/auth", tags=["auth"])
app.include_router(posts_router, prefix="/posts", tags=["posts"])
