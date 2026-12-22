Jika pada windows terraform diblokir oleh Windows security, execute command berikut

```
Unblock-File -Path "C:\ProgramData\chocolatey\bin\terraform.exe"
```

Atau tambahkan lokasi file `terraform.exe`.
- cari lokasi `terraform.exe`
```
where.exe terraform.exe
```
- Buka Windows Security > Virus & thread proctection > Manage settings > Add or remove exclusoins > + Add an exclusion. Lalu tambahkan file/folder lokasi `terraform.exe`