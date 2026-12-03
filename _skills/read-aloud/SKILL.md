---
name: read-aloud
description: ใช้เมื่อผู้ใช้พิมพ์ "เปิดเสียง" / "ปิดเสียง" / "อ่านให้ฟัง" — ให้เสียงไทยของ Windows อ่านข้อความที่ AI เขียนตรงตัวทุกคำ (ใช้ได้ทั้ง Antigravity และ Claude Code)
---

# Read Aloud (อ่านออกเสียงตรงตามข้อความ)

> **ภาษา:** ตอบเป็นภาษาไทย ตาม `AGENTS.md` หัวข้อ 0

- `เปิดเสียง` → จำไว้ว่าเปิดเสียงตลอด session นี้ · `ปิดเสียง` → เลิก และรัน `... speak.ps1 -Stop`
- ระหว่างเปิดเสียง หลังส่งข้อความทุกครั้ง:
  1. เขียน **ข้อความเดียวกับที่เพิ่งส่ง ตรงตัวทุกคำ** ลง `growth/university/.speak.txt` (เขียนทับ) — ห้ามสรุป ห้ามแต่งใหม่ ห้ามเติมคำตอบหรือเฉลย
  2. รัน `powershell -ExecutionPolicy Bypass -File _skills/read-aloud/speak.ps1` (ในโฟลเดอร์ vault) — สคริปต์พูดเบื้องหลัง ไม่ต้องรอ
- สคริปต์ตัดโค้ด, emoji, สัญลักษณ์ markdown ออกเอง · ข้อความใหม่จะหยุดเสียงเก่าก่อนเสมอ
- ใช้เสียง `Microsoft Pattara (th-TH)` ผ่าน WinRT (ต้องเป็น Windows PowerShell 5.1 คือ `powershell` ไม่ใช่ `pwsh`)
- ไม่อยากกดอนุญาตทุกครั้ง: ตั้ง Antigravity ให้รันคำสั่งที่ขึ้นต้นด้วย `powershell -ExecutionPolicy Bypass -File _skills/read-aloud/speak.ps1` ได้เลย
