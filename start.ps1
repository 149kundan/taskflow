# 1. Start PostgreSQL, Zookeeper, and Kafka in Docker
docker compose up -d postgres zookeeper kafka

# 2. Launch Core Backend API (Port 8080) in its own window
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd C:\Users\dell\projects\taskflow\backend; mvn spring-boot:run"

# 3. Launch Notifications Service (Port 8081) in its own window
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd C:\Users\dell\projects\taskflow\backend-notifications; mvn spring-boot:run"

# 4. Launch React Frontend (Port 5173) in its own window
Start-Sleep -Seconds 12
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd C:\Users\dell\projects\taskflow\frontend; npx vite --port 5173 --strictPort"