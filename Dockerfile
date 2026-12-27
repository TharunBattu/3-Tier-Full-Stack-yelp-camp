# Use Node 22 s parent image
FROM node:22-alpine

# Change the working directory on the Docker image to /app
WORKDIR /app

# Copy package.json and package-lock.json to the /app directory
COPY package.json package-lock.json ./

# Install dependencies
RUN --mount=type=cache,target=/root/.npm/ npm install --production

# Copy the rest of project files into this image
COPY . .

# Expose application port
EXPOSE 3000

USER node

# Start the application
ENTRYPOINT ["npm","start"]
