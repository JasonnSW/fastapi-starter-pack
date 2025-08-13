from livereload import Server
import uvicorn
from src.main import app 

if __name__ == "__main__":
    uvicorn_config = uvicorn.Config(app, host="0.0.0.0", port=8000, reload=False)
    uvicorn_server = uvicorn.Server(uvicorn_config)

    server = Server(uvicorn_server)
    server.watch("src/")  
    server.serve(root=".")
