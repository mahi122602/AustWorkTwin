-- Regions table
CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL,
    state_code VARCHAR(10)
);

-- Industries table
CREATE TABLE industries (
    industry_id SERIAL PRIMARY KEY,
    anzsic_code VARCHAR(10),
    industry_name VARCHAR(200) NOT NULL
);

-- Roles table
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    anzsco_code VARCHAR(10),
    role_title VARCHAR(200) NOT NULL,
    digital_flag BOOLEAN DEFAULT FALSE
);

-- Skills table
CREATE TABLE skills (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(200) NOT NULL,
    category VARCHAR(50)
);

-- Workforce snapshot (historical supply)
CREATE TABLE workforce_snapshot (
    snapshot_id SERIAL PRIMARY KEY,
    year INT NOT NULL,
    region_id INT REFERENCES regions(region_id),
    industry_id INT REFERENCES industries(industry_id),
    role_id INT REFERENCES roles(role_id),
    headcount INT
);

-- Demand projections (future demand)
CREATE TABLE demand_projection (
    projection_id SERIAL PRIMARY KEY,
    year INT NOT NULL,
    region_id INT REFERENCES regions(region_id),
    role_id INT REFERENCES roles(role_id),
    projected_demand INT
);

-- Education pipeline
CREATE TABLE education_pipeline (
    edu_id SERIAL PRIMARY KEY,
    year INT NOT NULL,
    field VARCHAR(200),
    completions INT
);

-- Migration pipeline
CREATE TABLE migration_pipeline (
    mig_id SERIAL PRIMARY KEY,
    year INT NOT NULL,
    region_id INT REFERENCES regions(region_id),
    role_id INT REFERENCES roles(role_id),
    arrivals INT
);

-- Scenario definitions
CREATE TABLE scenarios (
    scenario_id SERIAL PRIMARY KEY,
    scenario_name VARCHAR(200),
    migration_factor NUMERIC(5,2),
    training_factor NUMERIC(5,2),
    automation_factor NUMERIC(5,2)
);

-- Digital twin output
CREATE TABLE twin_output (
    output_id SERIAL PRIMARY KEY,
    scenario_id INT REFERENCES scenarios(scenario_id),
    year INT NOT NULL,
    region_id INT REFERENCES regions(region_id),
    role_id INT REFERENCES roles(role_id),
    shortage_index NUMERIC(10,4)
);