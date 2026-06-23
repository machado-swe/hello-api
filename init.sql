-- ==============================
-- EXTENSIONS (opc)
-- ==============================
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ==============================
-- TABELA: USERS
-- ==============================
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==============================
-- TABELA: POSTS (relacionamento)
-- ==============================
CREATE TABLE IF NOT EXISTS posts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL,
    title VARCHAR(200) NOT NULL,
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_user
        FOREIGN KEY(user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
);

-- ==============================
-- ÍNDICES (performance)
-- ==============================
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_posts_user ON posts(user_id);

-- ==============================
-- DADOS DE TESTE
-- ==============================

-- USERS
INSERT INTO users (name, email)
VALUES
    ('Alice Silva', 'alice@test.com'),
    ('Bruno Costa', 'bruno@test.com'),
    ('Carlos Souza', 'carlos@test.com')
ON CONFLICT (email) DO NOTHING;

-- POSTS (com lookup dos users)
INSERT INTO posts (user_id, title, content)
SELECT id, 'Primeiro post', 'Conteúdo de teste'
FROM users
WHERE email = 'alice@test.com'
LIMIT 1;

INSERT INTO posts (user_id, title, content)
SELECT id, 'Post do Bruno', 'Outro conteúdo'
FROM users
WHERE email = 'bruno@test.com'
LIMIT 1;

-- ==============================
-- VIEW (útil pra testes)
-- ==============================
CREATE OR REPLACE VIEW user_posts AS
SELECT
    u.name,
    u.email,
    p.title,
    p.content,
    p.created_at
FROM users u
LEFT JOIN posts p ON p.user_id = u.id;

-- ==============================
-- TEST QUERY LOG
-- ==============================
DO $$
BEGIN
    RAISE NOTICE 'Banco inicializado com sucesso!';
END $$;
