# → parte da imagem com Python
FROM python:3.12-slim 

# → cria /app, se necessário, e define a pasta de trabalho
WORKDIR /app 

# → coloca os arquivos e pastas (pyproject.toml,src/) dentro na imagem 
COPY pyproject.toml . 
COPY src/ ./src/ 

#→ executa a instalação durante a construção
RUN python -m pip install --no-cache-dir . 