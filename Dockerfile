# 1. Use an official Node.js runtime as the base image
FROM node:20-slim

# 2. Set the working directory inside the container
WORKDIR /usr/src/app

# 3. Copy package files first to leverage Docker layer caching
# This ensures 'npm install' only runs if dependencies change
COPY package*.json ./

# 4. Install dependencies (even if the list is small)
RUN npm install --omit=dev

# 5. Copy all project files (server.js, player.js, index.html, styles.css)
COPY . .

# 6. Set the default Port (Render will override this automatically)
ENV PORT=4000

# 7. Expose the port so traffic can reach your server
EXPOSE 4000

# 8. Start the server using node
CMD [ "node", "server.js" ]