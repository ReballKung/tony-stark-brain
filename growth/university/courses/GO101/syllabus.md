# 📋 ประมวลรายวิชา (Course Syllabus) — GO101

> **รหัสวิชา:** `GO101`
> **ชื่อวิชา:** Go Fundamentals & REST API with Gin
> **หน่วยกิต:** 3 หน่วยกิต
> **วันที่ลงทะเบียน:** 2026-12-02
> **ระดับเริ่มต้น:** Beginner (Go / Backend) · Intermediate (React / TypeScript)
> **โปรเจกต์ฝึกปฏิบัติ:** ระบบจองตั๋วหนัง (Movie Ticket Booking System — สไตล์ Major / SF) ที่ `d:\Workspace\Go+NextJS`
> **ไฟล์คะแนน:** [[growth/university/courses/GO101/scores]] · **ใบเกรดรวม:** [[growth/university/transcript]]

---

## 🎯 คำอธิบายรายวิชา
ปูพื้นฐานภาษา Go ตั้งแต่ศูนย์สำหรับนักพัฒนาที่มีพื้นฐาน TypeScript/JavaScript อยู่แล้ว เทียบแนวคิดให้เข้าใจไว (เช่น Types, Functions, Error Handling, Struct, Pointer, Interface) แล้วต่อยอดสู่การสร้าง REST API สำหรับระบบจองตั๋วหนังด้วย `Gin` ตามโครงสร้างระดับ Production (Handler → Service → Repository)

---

## 🗺️ แผนการสอน (6 คาบ)

| คาบ | หัวข้อ | เป้าหมายหลัก | สถานะ |
|---|---|---|---|
| คาบที่ 1 | **Go Basics สำหรับสาย JS/TS** | `go mod`, ตัวแปร, Types, Functions, Multiple Return Values, Control Flow, Error Handling แบบ Go | จบแล้ว (เต็ม 9/9) |
| คาบที่ 2 | **Struct, Method, Pointer & Slice/Map** | โครงสร้างข้อมูล, Value vs Pointer, Slice/Map และการจัดโครงสร้าง Package | รอเรียน |
| คาบที่ 3 | **Interface & Clean Architecture ใน Go** | Implicit Interface, Dependency Injection, แยก Layer (`handler` / `service` / `repository`) | รอเรียน |
| คาบที่ 4 | **HTTP & เริ่มต้นสร้าง API ด้วย Gin** | Routing, Path/Query Params, JSON Binding, Validation, Standard Response/Error Format | รอเรียน |
| คาบที่ 5 | **Middleware, Config & Logging ระดับ Production** | CORS, Request Logger, Recovery Middleware, `.env` Config, Graceful Shutdown | รอเรียน |
| คาบที่ 6 | **Movie & Showtime API (In-Memory) + Unit Test** | สร้าง CRUD API หนังและรอบฉาย + เขียน Unit Test ด้วย `testing` package | รอเรียน |

---

## 📊 เกณฑ์การประเมินผล
- **มีส่วนร่วม / คำถามระหว่างคาบ (Participation):** 20 คะแนน
- **แล็บ / การบ้านท้ายคาบ (Labs & Homework):** 40 คะแนน
- **สอบปลายภาค (Final Exam):** 40 คะแนน

---

## 🧭 เส้นทางหลักสูตรต่อเนื่อง (FullStack Go + Next.js Track)
1. **`GO101`** — Go Fundamentals & REST API with Gin *(กำลังเรียน)*
2. **`DB201`** — PostgreSQL, SQL & GORM Mastery
3. **`NX201`** — Next.js App Router & Frontend Mastery
4. **`FS301`** — FullStack Auth, Security & Booking Flow
5. **`FS401`** — Admin Panel, Testing & Production Deploy
