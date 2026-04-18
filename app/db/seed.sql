USE traininghub;

-- Basic users (passwords here are just placeholders; in real app you hash them)
INSERT INTO users (name, email, role, password_hash)
VALUES
  ('Admin User', 'admin@example.com', 'admin', 'hashed_password_admin'),
  ('Instructor One', 'instructor@example.com', 'instructor', 'hashed_password_instructor'),
  ('Student One', 'student@example.com', 'student', 'hashed_password_student');

-- One sample assessment created by the instructor (user id 2)
INSERT INTO assessments (title, description, created_by, is_published)
VALUES
  ('Linux & Docker Basics Quiz',
   'Short quiz to validate understanding of basic Linux commands and Docker concepts.',
   2,
   1);

-- Assume this assessment got id=1
INSERT INTO questions (
  assessment_id, question_text,
  option_a, option_b, option_c, option_d, correct_option
) VALUES
  (1,
   'Which command is used to list files in the current directory on Linux?',
   'ls', 'cd', 'pwd', 'cat', 'A'),
  (1,
   'Which command builds a Docker image from a Dockerfile?',
   'docker run', 'docker build', 'docker compose up', 'docker pull', 'B'),
  (1,
   'Which file is typically used to define services in Docker Compose?',
   'Dockerfile', 'compose.yml', 'docker-compose.yml', 'services.json', 'C');

-- Sample submission: student 3 submits assessment 1 with score 2/3
INSERT INTO submissions (user_id, assessment_id, score)
VALUES (3, 1, 2);

-- Assume this submission got id=1 and question ids are 1,2,3
INSERT INTO submission_answers (submission_id, question_id, selected_option)
VALUES
  (1, 1, 'A'),  -- correct
  (1, 2, 'B'),  -- correct
  (1, 3, 'A');  -- wrong
