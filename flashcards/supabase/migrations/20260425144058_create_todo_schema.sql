CREATE SCHEMA IF NOT EXISTS starter;

CREATE TABLE IF NOT EXISTS starter.todos (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    completed BOOLEAN DEFAULT FALSE,
    createdAt TIMESTAMP DEFAULT NOW(),
    updatedAt TIMESTAMP DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_todos_created_at ON starter.todos(createdAt);
CREATE INDEX IF NOT EXISTS idx_todos_completed ON starter.todos(completed);
