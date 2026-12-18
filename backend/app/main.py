from fastapi import FastAPI

app = FastAPI(
    title="PronoLeague API",
    description="API du projet PronoLeague",
    version="1.0.0"
)


@app.get("/")
def root():
    return {
        "message": "Bienvenue sur PronoLeague"
    }


@app.get("/health")
def health():
    return {
        "status": "ok"
    }