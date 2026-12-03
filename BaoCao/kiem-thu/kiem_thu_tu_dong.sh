#!/usr/bin/env bash
# Kiểm thử luồng nghiệp vụ end-to-end bằng curl (cookie jar riêng cho từng vai trò)
B=http://localhost:5141
D=$(mktemp -d)
pass=0; fail=0
check() { # check "mô tả" "giá trị thực" "giá trị mong đợi (grep -E)"
  if echo "$2" | grep -qE "$3"; then echo "PASS | $1"; pass=$((pass+1)); else echo "FAIL | $1 => [$2]"; fail=$((fail+1)); fi
}
token() { # lấy token antiforgery từ một trang
  curl -s -b "$1" -c "$1" "$B$2" | grep -oP 'name="__RequestVerificationToken" type="hidden" value="\K[^"]+' | head -1
}
login() { # login jar user pass -> trả về redirect url
  local t; t=$(token "$1" /TaiKhoan/DangNhap)
  curl -s -b "$1" -c "$1" -o /dev/null -w '%{http_code} %{redirect_url}' -X POST "$B/TaiKhoan/DangNhap" \
    --data-urlencode "TenDangNhap=$2" --data-urlencode "MatKhau=$3" --data-urlencode "__RequestVerificationToken=$t"
}

R=$(curl -s -o /dev/null -w '%{http_code}' "$B/Admin/Sach")
check "TC: Khách chưa đăng nhập vào trang quản trị bị chuyển tới đăng nhập" "$R" "302"

R=$(login $D/sai.txt docgia1 "SaiMatKhau1!")
check "TC: Đăng nhập sai mật khẩu -> ở lại trang (200)" "$R" "^200"

R=$(login $D/dg.txt docgia1 "DocGia@123")
check "TC: Độc giả đăng nhập đúng -> về trang chủ" "$R" "302 .*/$"

R=$(curl -s -b $D/dg.txt -o /dev/null -w '%{http_code}' "$B/Admin/Dashboard")
check "TC: Độc giả truy cập trang quản trị bị từ chối (302 -> TuChoiTruyCap)" "$R" "302"

T=$(token $D/dg.txt /Sach)
R=$(curl -s -b $D/dg.txt -c $D/dg.txt -X POST "$B/GioMuon/Them" -H "RequestVerificationToken: $T" -H "X-Requested-With: XMLHttpRequest" -d "sachId=1")
check "TC: AJAX thêm sách 1 vào giỏ" "$R" '"ok":true.*"tongSo":1'
R=$(curl -s -b $D/dg.txt -c $D/dg.txt -X POST "$B/GioMuon/Them" -H "RequestVerificationToken: $T" -d "sachId=2")
check "TC: AJAX thêm sách 2 vào giỏ" "$R" '"tongSo":2'
R=$(curl -s -b $D/dg.txt -c $D/dg.txt -X POST "$B/GioMuon/CapNhat" -H "RequestVerificationToken: $T" -d "sachId=1&soLuong=9")
check "TC: Cập nhật số lượng vượt 3 bản/đầu sách bị từ chối" "$R" '"ok":false'
R=$(curl -s -b $D/dg.txt -c $D/dg.txt -X POST "$B/GioMuon/Them" -d "sachId=3")
check "TC: POST AJAX không có token chống CSRF bị chặn (400)" "$(curl -s -o /dev/null -w '%{http_code}' -b $D/dg.txt -X POST "$B/GioMuon/Them" -d "sachId=3")" "400"

T=$(token $D/dg.txt /GioMuon)
R=$(curl -s -b $D/dg.txt -c $D/dg.txt -o /dev/null -w '%{http_code} %{redirect_url}' -X POST "$B/GioMuon/XacNhan" --data-urlencode "ghiChu=Test" --data-urlencode "__RequestVerificationToken=$T")
check "TC: Gửi phiếu đăng ký mượn -> chuyển tới chi tiết phiếu" "$R" "302 .*/PhieuMuon/ChiTiet/"
PID=$(echo "$R" | grep -oP 'ChiTiet/\K\d+')
R=$(curl -s -b $D/dg.txt "$B/GioMuon" | grep -c 'Giỏ mượn đang trống')
check "TC: Giỏ mượn được xóa sau khi gửi phiếu" "$R" "^[1-9]"

R=$(curl -s -b $D/dg.txt "$B/api/phieumuon/cua-toi")
check "TC: API GET /api/phieumuon/cua-toi trả phiếu vừa tạo (ChoDuyet)" "$R" "\"id\":$PID.*\"trangThai\":\"ChoDuyet\""

R=$(login $D/tt.txt thuthu "ThuThu@123")
check "TC: Thủ thư đăng nhập -> vào khu quản trị" "$R" "302 .*/Admin"
CON_TRUOC=$(curl -s "$B/api/sach/1" | grep -oP '"soLuongCon":\K\d+')
T=$(token $D/tt.txt "/Admin/PhieuMuon/ChiTiet/$PID")
R=$(curl -s -b $D/tt.txt -o /dev/null -w '%{http_code}' -X POST "$B/Admin/PhieuMuon/Duyet/$PID" --data-urlencode "__RequestVerificationToken=$T")
CON_SAU=$(curl -s "$B/api/sach/1" | grep -oP '"soLuongCon":\K\d+')
check "TC: Duyệt phiếu -> tồn kho sách 1 giảm 1 ($CON_TRUOC -> $CON_SAU)" "$((CON_TRUOC-CON_SAU))" "^1$"
R=$(curl -s -b $D/tt.txt "$B/api/phieumuon/$PID")
check "TC: Phiếu chuyển sang DangMuon, có hạn trả" "$R" '"trangThai":"DangMuon".*"hanTra":"20'

R=$(curl -s -b $D/tt.txt -X PUT "$B/api/phieumuon/$PID/duyet")
check "TC: Duyệt lại phiếu đã duyệt bị từ chối (400)" "$R" "Chỉ duyệt được phiếu đang chờ duyệt"

R=$(curl -s -b $D/tt.txt -X PUT "$B/api/phieumuon/$PID/tra-sach")
check "TC: API trả sách đúng hạn -> DaTra, tiền phạt 0" "$R" '"trangThai":"DaTra".*"tienPhat":0'
CON_TRA=$(curl -s "$B/api/sach/1" | grep -oP '"soLuongCon":\K\d+')
check "TC: Trả sách -> tồn kho sách 1 khôi phục ($CON_TRA)" "$CON_TRA" "^$CON_TRUOC$"

# Độc giả 3 (docgia3) đang có phiếu quá hạn mẫu -> không được mượn thêm
login $D/dg3.txt docgia3 "DocGia@123" >/dev/null
R=$(curl -s -b $D/dg3.txt -X POST "$B/api/phieumuon" -H "Content-Type: application/json" -d '{"sachs":[{"sachId":5,"soLuong":1}]}')
check "TC: Độc giả có phiếu quá hạn không đăng ký mượn được" "$R" "quá hạn"

R=$(curl -s -b $D/dg.txt -X POST "$B/api/phieumuon" -H "Content-Type: application/json" -d '{"sachs":[{"sachId":11,"soLuong":3},{"sachId":24,"soLuong":3}]}')
check "TC: Vượt quá 5 cuốn đang giữ bị từ chối" "$R" "tối đa 5"

R=$(curl -s -b $D/dg.txt -o /dev/null -w '%{http_code}' -X POST "$B/api/sach" -H "Content-Type: application/json" -d '{}')
check "TC: Độc giả gọi POST /api/sach bị cấm (403)" "$R" "403"
R=$(curl -s -o /dev/null -w '%{http_code}' -X POST "$B/api/sach" -H "Content-Type: application/json" -d '{}')
check "TC: Chưa đăng nhập gọi POST /api/sach -> 401" "$R" "401"

R=$(curl -s -b $D/tt.txt -w ' %{http_code}' -X POST "$B/api/sach" -H "Content-Type: application/json" \
  -d '{"maSach":"S0999","tenSach":"Sách kiểm thử API","theLoaiId":4,"tacGiaId":11,"nhaXuatBanId":6,"namXuatBan":2024,"soTrang":100,"giaBia":50000,"soLuong":2}')
check "TC: Thủ thư POST /api/sach hợp lệ -> 201 Created" "$R" "201$"
NEWID=$(echo "$R" | grep -oP '"id":\K\d+' | head -1)
R=$(curl -s -b $D/tt.txt -w ' %{http_code}' -X POST "$B/api/sach" -H "Content-Type: application/json" \
  -d '{"maSach":"X1","tenSach":"A","theLoaiId":4,"tacGiaId":11,"nhaXuatBanId":6,"namXuatBan":1800,"soTrang":0,"giaBia":-1,"soLuong":2}')
check "TC: POST /api/sach dữ liệu sai annotation -> 400 kèm lỗi" "$R" "400$"
R=$(curl -s -b $D/tt.txt -o /dev/null -w '%{http_code}' -X PUT "$B/api/sach/$NEWID" -H "Content-Type: application/json" \
  -d '{"maSach":"S0999","tenSach":"Sách kiểm thử API (sửa)","theLoaiId":4,"tacGiaId":11,"nhaXuatBanId":6,"namXuatBan":2024,"soTrang":120,"giaBia":55000,"soLuong":3}')
check "TC: PUT /api/sach/{id} -> 204" "$R" "204"
R=$(curl -s -b $D/tt.txt -o /dev/null -w '%{http_code}' -X DELETE "$B/api/sach/$NEWID")
check "TC: DELETE /api/sach/{id} sách chưa có lịch sử -> 204" "$R" "204"
R=$(curl -s -b $D/tt.txt -o /dev/null -w '%{http_code}' -X DELETE "$B/api/sach/1")
check "TC: DELETE sách đã có lịch sử mượn -> 409 Conflict" "$R" "409"

R=$(curl -s -b $D/tt.txt -o /dev/null -w '%{http_code}' "$B/Admin/NguoiDung")
check "TC: Thủ thư không vào được Quản lý người dùng (chỉ Admin)" "$R" "302"
login $D/ad.txt admin "Admin@123" >/dev/null
R=$(curl -s -b $D/ad.txt -o /dev/null -w '%{http_code}' "$B/Admin/NguoiDung")
check "TC: Admin vào được Quản lý người dùng" "$R" "200"

R=$(curl -s "$B/Sach?TuKhoa=harry" -H "X-Requested-With: XMLHttpRequest")
check "TC: AJAX lọc sách trả PartialView (không có <html>)" "$(echo "$R" | grep -c '<html')" "^0$"
check "TC: AJAX tìm 'harry' trả 2 kết quả" "$R" "<strong>2</strong>"

R=$(curl -s -H "Cookie: .AspNetCore.Culture=c=en-US|uic=en-US" "$B/" | grep -o "Welcome to Sach Viet Library" | head -1)
check "TC: Cookie ngôn ngữ en-US hiển thị giao diện tiếng Anh" "$R" "Welcome"

R=$(curl -s -D - -o /dev/null "$B/" | grep -i "x-frame-options\|x-content-type")
check "TC: Có HTTP header bảo mật" "$R" "nosniff"

# Khóa tài khoản sau 5 lần sai
for i in 1 2 3 4 5; do login $D/x.txt docgia2 "Sai@1234" >/dev/null; done
R=$(curl -s -b $D/x.txt -c $D/x.txt "$B/TaiKhoan/DangNhap" >/dev/null; t=$(token $D/x.txt /TaiKhoan/DangNhap); curl -s -b $D/x.txt -X POST "$B/TaiKhoan/DangNhap" --data-urlencode "TenDangNhap=docgia2" --data-urlencode "MatKhau=DocGia@123" --data-urlencode "__RequestVerificationToken=$t" | grep -o "tạm khóa" | head -1)
check "TC: Sai mật khẩu 5 lần -> tài khoản bị khóa tạm 5 phút" "$R" "tạm khóa"

echo "------ Tổng: $pass PASS, $fail FAIL"
rm -rf "$D"
