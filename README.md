## Architecture

สร้าง cluster บน gke จากนนั้นลง rancher และ setup cert-manager, hoppscotch, wireguarad บน rancher gui

## wireguard

can access the rancher via wireguard vpn

- ![alt text](image.png) -![alt text](image-1.png)

## hopscotch

เซ็ตอัพผ่าน rancher gui โดยทำการเพิ่ม repo และแก้ value

![alt text](image-2.png)

ใช้ cert lets encrypt และ ทำ oauth กับ google

- https://hoppscotch.suphakit.xyz

## test evidence

1. kubectl get ns,ingress,svc,po -A
   ![alt text](image-3.png)
2. kubectl describe certificate
   ![alt text](image-4.png)
3. openssl s_client -connect hoppscotch.suphakit.xyz:443 -servername hoppscotch.suphakit.xyz | openssl x509 -noout -dates -issuer
   ![alt text](image-5.png)
4. google login ได้
   ![alt text](image-6.png)
5. เข้า rancher จากเนตนอกไม่ได้
   ![alt text](image-7.png)
