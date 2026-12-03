import dotenv from "dotenv";
dotenv.config();
import express from "express";
import cors from 'cors';
import { testDatabaseConnection } from "./db/database";
import authRoutes from "./routes/auth.routes";
import taskRoutes from "./routes/task.routes";
import subtaskRoutes from "./routes/subtasks.routes";   
import focusSessionRoutes from "./routes/focus-sessions.router";
const app = express();

const PORT = 3000;
app.use(cors());
app.use(express.json());
app.use("/api/tasks", taskRoutes);
app.use("/api/tasks", subtaskRoutes);
app.use("/api/auth", authRoutes);
app.use("/api/focus-sessions", focusSessionRoutes);
app.get("/", (req, res) => {
  res.json({
    message: "Task Manager API is running",
  });
});

app.get("/api/test-db", async (req, res) => {
  try {
    await testDatabaseConnection();

    res.status(200).json({
      message: "Database connection successful",
    });
  } catch (error) {
    const message =
      error instanceof Error ? error.message : "Unknown database error";

    res.status(500).json({
      message: "Database connection failed",
      error: message,
    });
  }
});

app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});

