create extension if not exists btree_gist;

create table department (
    department_id bigint generated always as identity primary key,
    short_name    text not null,
    full_name     text not null,
    phone         text,
    constraint uq_department_short_name unique (short_name),
    constraint ck_department_short_name check (short_name ~ '^[A-ZА-Я]{2,10}$')
);

create table student (
    student_id    bigint generated always as identity primary key,
    department_id bigint not null,
    last_name     text not null,
    first_name    text not null,
    email         text not null,
    birth_date    date not null,
    enrolled_at   date not null default current_date,
    is_active     boolean not null default true,
    constraint uq_student_email unique (email),
    constraint ck_student_email check (email ~ '^[^@]+@[^@]+\.[^@]+$'),
    constraint ck_student_birth  check (birth_date > date '1950-01-01'),
    constraint fk_student_department foreign key (department_id)
        references department (department_id) on delete restrict on update cascade
);

create table course (
    course_id     bigint generated always as identity primary key,
    code          text not null,
    title         text not null,
    credits       int  not null,
    constraint uq_course_code unique (code),
    constraint ck_course_credits check (credits between 1 and 30)
);

create table enrollment (
    student_id  bigint not null,
    course_id   bigint not null,
    enrolled_at date not null default current_date,
    grade       int,
    primary key (student_id, course_id),
    constraint ck_enrollment_grade check (grade is null or grade between 2 and 5),
    constraint fk_enrollment_student foreign key (student_id)
        references student (student_id) on delete cascade on update cascade,
    constraint fk_enrollment_course foreign key (course_id)
        references course (course_id) on delete restrict on update cascade
);

create table exam (
    exam_id    bigint generated always as identity primary key,
    student_id bigint not null,
    course_id  bigint not null,
    exam_date  date not null,
    grade      int  not null,
    constraint ck_exam_grade check (grade between 2 and 5),
    constraint fk_exam_student foreign key (student_id)
        references student (student_id) on delete cascade on update cascade,
    constraint fk_exam_course foreign key (course_id)
        references course (course_id) on delete restrict on update cascade,
    constraint uq_exam_student_course_date unique (student_id, course_id, exam_date)
);

alter table exam add constraint ex_exam_one_per_day
    exclude using gist (student_id with =, exam_date with =);

create index ix_student_department_id on student (department_id);
create index ix_enrollment_course_id  on enrollment (course_id);
create index ix_exam_student_id       on exam (student_id);
create index ix_exam_course_id        on exam (course_id);
create index ix_exam_date             on exam (exam_date);

create index ix_student_active on student (student_id) where is_active;