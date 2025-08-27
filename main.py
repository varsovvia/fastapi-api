from fastapi import FastAPI
import time
from datetime import datetime


app = FastAPI()

@app.get("/")
def read_root():
    print("AAAAAAAAAAAAAAAAAAAAAA!!! 🚀")
    ts = time.time()
    print("hora:", datetime.fromtimestamp(ts))
    return {"message": "Hola Mundo desde FastAPI en el VPS 🚀"}
