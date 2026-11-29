
-- =========================================
-- USERS
-- =========================================

CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    email VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,

    enabled BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Email único, ignorando mayúsculas y minúsculas.
CREATE UNIQUE INDEX uk_users_email
    ON users (LOWER(email));


-- =========================================
-- ROLES
-- =========================================

CREATE TABLE roles (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    name VARCHAR(30) NOT NULL,

    CONSTRAINT uk_roles_name UNIQUE (name),

    CONSTRAINT chk_roles_name CHECK (
        name IN (
            'SUPER_ADMIN',
            'ADMINISTRADOR',
            'DIRECTOR',
            'PROFESOR',
            'ALUMNO'
        )
    ),

    -- Necesario para la clave foránea compuesta.
    CONSTRAINT uk_roles_id_name UNIQUE (id, name)
);


-- =========================================
-- USER_ROLES
-- =========================================

CREATE TABLE user_roles (
    user_id UUID NOT NULL,
    role_id UUID NOT NULL,
    role_name VARCHAR(30) NOT NULL,

    CONSTRAINT pk_user_roles
        PRIMARY KEY (user_id, role_id),

    CONSTRAINT fk_user_roles_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_user_roles_role
        FOREIGN KEY (role_id, role_name)
        REFERENCES roles(id, name)
        ON DELETE RESTRICT
);

-- Facilita las consultas por rol.
CREATE INDEX idx_user_roles_role_id
    ON user_roles (role_id);


-- =========================================
-- ONLY ONE DIRECTOR
-- =========================================

CREATE UNIQUE INDEX uk_user_roles_single_director
    ON user_roles (role_name)
    WHERE role_name = 'DIRECTOR';


-- =========================================
-- PREDEFINED ROLES
-- =========================================

INSERT INTO roles (name) VALUES
    ('SUPER_ADMIN'),
    ('ADMINISTRADOR'),
    ('DIRECTOR'),
    ('PROFESOR'),
    ('ALUMNO');
