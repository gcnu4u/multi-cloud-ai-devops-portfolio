from fastapi import FastAPI
app = FastAPI(title="portfolio-sample")
@app.get("/healthz")
def healthz():
    return {"status": "ok"}
@app.get("/")
def root():
    return {"service": "portfolio-sample", "version": "1.0.0"}
