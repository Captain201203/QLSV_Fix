app.use("/students", studentRoute); // sinh viên
app.use("/classes", classRoute); // lớp
app.use("/subjects", subjectRoute); // môn học
app.use("/accounts", accountRoute);// tài khoản

-------------------------------------------------
thêm xóa sửa sinh viên
tạo tài khoản sinh viên
thêm xóa sửa môn học
thêm xóa sửa lớp học
Thêm sinh viên vào lớp

=> tiếp theo:  tạo thời khóa biểu


------------------------------------------------
lệnh chạy trên điện thoại, chạy trước flutter run: adb reverse tcp:3000 tcp:3000      

lệnh restart backend khi có code mới Get-Process -Name "node" -ErrorAction SilentlyContinue