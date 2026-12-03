// ===== Các tiện ích jQuery / AJAX dùng chung cho trang độc giả =====

// Lấy token chống CSRF (ASP.NET Core Antiforgery) để gửi kèm mọi request AJAX POST
function layToken() {
    return $('#__AjaxAntiForgeryForm input[name="__RequestVerificationToken"]').val();
}

$.ajaxSetup({
    beforeSend: function (xhr, settings) {
        if (settings.type && settings.type.toUpperCase() === 'POST') {
            xhr.setRequestHeader('RequestVerificationToken', layToken());
        }
    }
});

// Hiển thị thông báo nhỏ góc màn hình
function thongBao(noiDung, thanhCong) {
    var $toast = $('#ajaxToast');
    $toast.removeClass('bg-success bg-danger')
          .addClass(thanhCong ? 'bg-success' : 'bg-danger');
    $('#ajaxToastBody').text(noiDung);
    bootstrap.Toast.getOrCreateInstance($toast[0], { delay: 2500 }).show();
}

// Cập nhật số trên biểu tượng giỏ mượn
function capNhatBadge(tongSo) {
    var $b = $('#gioMuonBadge');
    $b.text(tongSo).toggleClass('d-none', !tongSo);
}

$(function () {
    // ---- Thêm sách vào giỏ mượn bằng AJAX ($.post, nhận JSON) ----
    $(document).on('click', '.btn-them-gio', function (e) {
        e.preventDefault();
        var $btn = $(this).prop('disabled', true);
        $.post('/GioMuon/Them', { sachId: $btn.data('id') }, function (res) {
            thongBao(res.message, res.ok);
            if (res.ok) capNhatBadge(res.tongSo);
        }, 'json').fail(function () {
            thongBao('Có lỗi xảy ra, vui lòng thử lại.', false);
        }).always(function () { $btn.prop('disabled', false); });
    });

    // ---- Tìm kiếm nhanh: gợi ý sách khi gõ ($.getJSON) ----
    var hen;
    $('#oTimNhanh').on('input', function () {
        var term = $(this).val().trim();
        clearTimeout(hen);
        if (term.length < 2) { $('#goiYTimKiem').empty(); return; }
        hen = setTimeout(function () {
            $.getJSON('/Sach/GoiY', { term: term }, function (ds) {
                var $box = $('#goiYTimKiem').empty();
                $.each(ds, function (_, s) {
                    $('<a class="list-group-item list-group-item-action small">')
                        .attr('href', '/Sach/ChiTiet/' + s.id)
                        .append($('<div class="fw-semibold">').text(s.ten))
                        .append($('<div class="text-muted">').text(s.tacGia + ' · còn ' + s.con))
                        .appendTo($box);
                });
            });
        }, 250);
    });
    $(document).on('click', function (e) {
        if (!$(e.target).closest('#oTimNhanh, #goiYTimKiem').length) $('#goiYTimKiem').empty();
    });
});
