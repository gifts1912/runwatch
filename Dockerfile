FROM node:24-slim
RUN npm install -g --ignore-scripts runwatch-mcp@0.1.4
CMD ["runwatch-mcp", "mcp"]
