# วิธีเอา Supabase มาเชื่อมกับ V-Repair

หลังจากสร้างตารางด้วย `DATABASE_SCHEMA.sql` แล้ว ให้เอาค่า 2 อย่างนี้จาก Supabase:

1. Project URL
2. anon public key

## หา Project URL และ anon key

1. เข้า Supabase project
2. กดไอคอนฟันเฟือง `Project Settings`
3. เข้าเมนู `API`
4. คัดลอก `Project URL`
5. คัดลอก `anon public` key

ห้ามใช้ `service_role` key ในหน้าเว็บ เพราะเป็น key สำหรับหลังบ้านเท่านั้น

## ใส่ใน prototype

1. เปิด `v_repair_improved.html`
2. ไปหน้า `ໂປຣໄຟລ໌`
3. กด `ຕັ້ງຄ່າ Supabase`
4. วาง Project URL และ anon key
5. กด `ບັນທຶກການເຊື່ອມຕໍ່`

หลังจากนั้นลองส่งคำขอช่วยเหลือด่วน ถ้าเชื่อมต่อได้ คำขอจะถูกส่งเข้า Supabase ด้วย

