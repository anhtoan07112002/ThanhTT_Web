// Đăng ký kiểm tra phía trình duyệt cho 2 annotation tự viết (câu 5.2)
(function ($) {
    $.validator.addMethod('kiemtragia', function (value, element, p) {
        if (this.optional(element)) return true;
        var v = value.trim();
        if (!/^-?\d+(\.\d+)?$/.test(v)) return false;   // phải là số
        var so = parseFloat(v);
        return so >= p.min && so <= p.max;
    });
    $.validator.unobtrusive.adapters.add('kiemtragia', ['min', 'max'], function (o) {
        o.rules.kiemtragia = { min: parseFloat(o.params.min), max: parseFloat(o.params.max) };
        o.messages.kiemtragia = o.message;
    });

    $.validator.addMethod('kiemtraduoianh', function (value, element, duoi) {
        if (this.optional(element)) return true;
        var i = value.lastIndexOf('.');
        return i > 0 && duoi.indexOf(value.substring(i).toLowerCase().trim()) >= 0;
    });
    $.validator.unobtrusive.adapters.add('kiemtraduoianh', ['duoi'], function (o) {
        o.rules.kiemtraduoianh = o.params.duoi.split(',');
        o.messages.kiemtraduoianh = o.message;
    });
})(jQuery);
