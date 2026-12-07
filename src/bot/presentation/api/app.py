from fastapi import FastAPI

app = FastAPI()

@app.get("/health/live")
def liveness():
    return {"status":"ok"}