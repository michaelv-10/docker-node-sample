# Step 1: Use Node.js base image
FROM node:20-alpine

# Step 2: Set working directory in the container
WORKDIR /app

# Step 3: Copy package.json and package-lock.json
COPY package*.json ./

# Step 4: Install dependencies
RUN npm install

# Step 5: Copy application code
COPY . .

# Step 6: Expose port
EXPOSE 3000

# Step 7: Define command to run the app
CMD ["node", "index.js"]
