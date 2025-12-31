-- Regions
INSERT INTO regions (region_name, state_code) VALUES
('Greater Brisbane', 'QLD'),
('Sydney Metro', 'NSW'),
('Melbourne Metro', 'VIC');

-- Industries
INSERT INTO industries (anzsic_code, industry_name) VALUES
('A', 'Agriculture'),
('D', 'Electricity, Gas, Water and Waste'),
('M', 'Professional, Scientific and Technical Services');

-- Roles
INSERT INTO roles (anzsco_code, role_title, digital_flag) VALUES
('2613', 'Software Engineer', TRUE),
('2724', 'Graphic Designer', FALSE),
('1331', 'Construction Project Manager', FALSE);

-- Skills
INSERT INTO skills (skill_name, category) VALUES
('Python', 'Digital'),
('Project Management', 'Business'),
('Data Analysis', 'Digital'),
('AutoCAD', 'Technical');

-- Workforce snapshot (historical supply)
INSERT INTO workforce_snapshot (year, region_id, industry_id, role_id, headcount) VALUES
(2023, 1, 3, 1, 5200),
(2023, 2, 3, 1, 7800),
(2023, 3, 3, 1, 6900),
(2023, 1, 2, 3, 3100);

-- Demand projections (future demand)
INSERT INTO demand_projection (year, region_id, role_id, projected_demand) VALUES
(2026, 1, 1, 6500),
(2026, 2, 1, 9000),
(2026, 3, 1, 8200),
(2026, 1, 3, 3500);

-- Education pipeline
INSERT INTO education_pipeline (year, field, completions) VALUES
(2023, 'Computer Science', 4200),
(2023, 'Design', 1800),
(2023, 'Construction Management', 1500);

-- Migration pipeline
INSERT INTO migration_pipeline (year, region_id, role_id, arrivals) VALUES
(2023, 1, 1, 1200),
(2023, 2, 1, 1500),
(2023, 3, 3, 600);

-- Scenario definitions
INSERT INTO scenarios (scenario_name, migration_factor, training_factor, automation_factor) VALUES
('Baseline', 1.00, 1.00, 1.00),
('High Migration', 1.25, 1.00, 1.00),
('Automation Shock', 1.00, 1.00, 1.40);