/*
例）CREATE TABLE テーブル名 (
	　　カラム名 データ型 制約,
	　　カラム名 データ型 REFERENCES 参照先テーブル(参照先カラム),
	　　PRIMARY KEY (カラム名)
　　);
*/
 
-- 1.users(アカウント管理)
CREATE TABLE users (
	user_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	user_name VARCHAR(50) NOT NULL,
	email_address VARCHAR(255) NOT NULL UNIQUE,
	password_hash VARCHAR(255) NOT NULL,
	registration_date_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	profile_image_file_name VARCHAR(255),
	self_introduction TEXT,
	updated_date_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2.groups(グループ管理)
CREATE TABLE groups (
	group_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	creator_id INTEGER NOT NULL REFERENCES users(user_id),
	group_name VARCHAR(50) NOT NULL,
	group_icon_file_name VARCHAR(255),
	created_date_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	updated_date_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	deleter_user_id INTEGER REFERENCES users(user_id),
	deletion_date_time TIMESTAMP,
	invitation_code VARCHAR(100) UNIQUE,
	issuer_id INTEGER REFERENCES users(user_id),
	expiration_date_time TIMESTAMP,
	invitation_status VARCHAR(20) NOT NULL DEFAULT'active'
);

-- 3.group_members(グループメンバー管理)
CREATE TABLE group_members (
	member_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	group_id INTEGER NOT NULL REFERENCES groups(group_id),
	user_id INTEGER NOT NULL REFERENCES users(user_id),
	left_date_time TIMESTAMP,
	excluded_user_id INTEGER REFERENCES users(user_id),
	excluded_date_time TIMESTAMP,
	UNIQUE(group_id,user_id)
);

-- 4.user_colors(色味カテゴリー管理)
CREATE TABLE user_colors (
	user_id INTEGER NOT NULL REFERENCES users(user_id),
	is_owned BOOLEAN NOT NULL DEFAULT TRUE,
	clothing_type VARCHAR(30) NOT NULL,
	color_category VARCHAR(30) NOT NULL,
	PRIMARY KEY(user_id, clothing_type, color_category)
);

-- 5.coordination_events(コーディネート企画管理)
CREATE TABLE coordination_events (
	event_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	group_id INTEGER NOT NULL REFERENCES groups(group_id),
	target_date DATE NOT NULL,
	random_selection_start_at TIMESTAMP NOT NULL,
	selection_deadline TIMESTAMP NOT NULL,
	event_status VARCHAR(20) NOT NULL DEFAULT'scheduled'
);

-- 6.assignments(コーディネート・担当管理)
CREATE TABLE assignments (
	assignment_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	event_id INTEGER NOT NULL REFERENCES coordination_events(event_id),
	assignee_id INTEGER NOT NULL REFERENCES users(user_id),
	target_id INTEGER NOT NULL REFERENCES users(user_id),
	selection_status VARCHAR(20) NOT NULL DEFAULT'未選択',
	assigned_date_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	coordination_note TEXT,
	selection_completed_at TIMESTAMP,
	UNIQUE(event_id, assignee_id),
	UNIQUE(event_id, target_id),
	CHECK(assignee_id <> target_id)
);

-- 7.coordination_items(コーディネート内容管理)
CREATE TABLE coordination_items (
    assignment_id INTEGER NOT NULL REFERENCES assignments(assignment_id) ON DELETE CASCADE,
    clothing_type VARCHAR(30) NOT NULL,
    color_category VARCHAR(30) NOT NULL,
    PRIMARY KEY (assignment_id, clothing_type)
);

-- 8.notifications(通知管理)
CREATE TABLE notifications (
	notification_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	recipient_user_id INTEGER NOT NULL REFERENCES users(user_id),
	assignment_id INTEGER REFERENCES assignments(assignment_id),
	notification_type VARCHAR(30) NOT NULL,
	notification_content TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
	notification_date_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	confirmation_status BOOLEAN NOT NULL DEFAULT FALSE
);
