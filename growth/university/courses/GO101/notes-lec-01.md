# 📖 ชีทสรุปคาบที่ 1 — Go Basics สำหรับสาย JS/TS

> **วิชา:** `[GO101] Go Fundamentals & REST API with Gin`
> **วันที่เรียน:** 2026-12-02
> **ประมวลรายวิชา:** [[growth/university/courses/GO101/syllabus]] · **คะแนน:** [[growth/university/courses/GO101/scores]]

---

## 1. โครงสร้างโปรแกรม Go & ตัวแปร
- `go.mod` ทำหน้าที่เหมือน `package.json` (เก็บชื่อ module และ dependencies)
- โปรแกรมที่รันได้ต้องมี `package main` และ `func main()`
- การประกาศตัวแปร:
  - `var name string` → ได้ **Zero Value** อัตโนมัติ (`""`, `0`, `false`) — Go ไม่มี `undefined`
  - `name := "Dune"` → Short declaration ใช้ได้เฉพาะในฟังก์ชันและตอนประกาศครั้งแรกเท่านั้น (แก้ค่าเดิมใช้ `=`)
  - `const maxSeats = 6` → ค่าคงที่
- **กฎคอมไพเลอร์ Go:** ประกาศตัวแปรหรือ `import` แล้วไม่ใช้ → **Compile Error ทันที**

## 2. Functions & Error Handling (ไม่มี `try/catch`)
- รูปแบบฟังก์ชัน: `func ชื่อ(พารามิเตอร์ Type) ReturnType` (Input กับ Output คนละ Type ได้เหมือน TS `fn(x: string): number`)
- Go คืนค่าได้หลายตัวพร้อมกัน นิยมคืน `(result, error)`:
  ```go
  func getTicketPrice(seatType string) (int, error) {
      if seatType == "NORMAL" {
          return 200, nil
      }
      return 0, errors.New("ไม่พบประเภทที่นั่ง")
  }
  ```
- **Strict Type Conversion:** Go ไม่แอบแปลง type (เช่น `int` * `float64` ไม่ได้ ต้องครอบ `float64(x)`)
- **ห้ามทิ้ง `err` ด้วย `_` ในงานจริงเด็ดขาด** เพราะถ้า error แล้วค่า return เป็น Zero Value (`0`) จะทำให้เกิดบั๊กธุรกิจร้ายแรง (เช่น ลูกค้าได้ตั๋วราคา 0 บาท)

## 3. Control Flow & Public/Private
- `if` ไม่ต้องใส่วงเล็บ `()` แต่ต้องมี `{}` · รองรับ Short Statement: `if v, err := fn(); err != nil { ... }`
- Go มีลูปแค่ `for` (ไม่มี `while`) ใช้ `for condition {}` แทน `while`
- `switch` ไม่ต้องเขียน `break` (ออกให้อัตโนมัติ) และรวมหลายเคสด้วย `,` ได้ เช่น `case "SOFA", "VIP":`
- **Public vs Private:**
  - ขึ้นต้น **ตัวพิมพ์ใหญ่** (`CalculatePrice`) = **Exported (Public)** เรียกจาก package อื่นได้
  - ขึ้นต้น **ตัวพิมพ์เล็ก** (`applyDiscount`) = **Unexported (Private)** ใช้ได้เฉพาะใน package เดียวกัน
