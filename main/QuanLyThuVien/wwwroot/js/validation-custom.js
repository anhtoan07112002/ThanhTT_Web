// Bổ sung kiểm tra phía client cho các annotation tự viết (jQuery Validation Unobtrusive)
(function ($) {
    // [BatBuocChon]: checkbox phải được tích
    $.validator.addMethod('batbuocchon', function (value, element) {
        return element.checked;
    });
    $.validator.unobtrusive.adapters.addBool('batbuocchon');

    // [NamKhongVuotHienTai]: năm không lớn hơn năm hiện tại
    $.validator.addMethod('namhientai', function (value, element, max) {
        return this.optional(element) || parseInt(value, 10) <= max;
    });
    $.validator.unobtrusive.adapters.add('namhientai', ['max'], function (options) {
        options.rules.namhientai = parseInt(options.params.max, 10);
        options.messages.namhientai = options.message;
    });

    // [FileHopLe]: kiểm tra đuôi file và dung lượng trước khi upload
    $.validator.addMethod('filehople', function (value, element, params) {
        if (!element.files || element.files.length === 0) return true;
        var f = element.files[0];
        var duoi = '.' + f.name.split('.').pop().toLowerCase();
        return params.extensions.split(',').indexOf(duoi) >= 0 && f.size <= params.maxkb * 1024;
    });
    $.validator.unobtrusive.adapters.add('filehople', ['extensions', 'maxkb'], function (options) {
        options.rules.filehople = { extensions: options.params.extensions, maxkb: parseInt(options.params.maxkb, 10) };
        options.messages.filehople = options.message;
    });
})(jQuery);
