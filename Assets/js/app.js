"use strict";
/* ====================================================
   ELECTRO MART — app.js
   Requires jQuery (loaded before this file)
   ==================================================== */

// TOAST
window.toast = function(msg, type) {
    type = type || 'info';
    var icons = {success:'fa-check-circle', error:'fa-times-circle', info:'fa-info-circle'};
    var $t = $('<div class="toast ' + type + '"><i class="fas ' + icons[type] + '"></i><span>' + msg + '</span></div>');
    $('#toast-wrap').append($t);
    setTimeout(function() { $t.fadeOut(400, function() { $t.remove(); }); }, 3000);
};

// ADD TO CART
$(document).on('click', '.btn-cart', function() {
    var $b = $(this), pid = $b.data('id'), qty = parseInt($b.data('qty') || 1);
    if (!pid) return;
    $b.prop('disabled', true).html('<i class="fas fa-spinner fa-spin"></i>');
    $.post('/Handlers/AjaxHandler.ashx', {action:'addcart', pid:pid, qty:qty}, function(r) {
        if (r.ok) {
            toast('Added to cart!', 'success');
            $('.cart-badge').text(r.count);
        } else {
            toast(r.msg || 'Please login first.', 'error');
        }
    }, 'json').always(function() {
        $b.prop('disabled', false).html('<i class="fas fa-shopping-cart me-1"></i>Add to Cart');
    });
});

// WISHLIST TOGGLE
$(document).on('click', '.act-btn.wl-btn', function() {
    var $b = $(this), pid = $b.data('id');
    $.post('/Handlers/AjaxHandler.ashx', {action:'wishlist', pid:pid}, function(r) {
        if (r.ok) {
            if (r.added) { $b.addClass('wl-active'); $b.find('i').removeClass('far').addClass('fas'); toast('Added to wishlist!','success'); }
            else          { $b.removeClass('wl-active'); $b.find('i').removeClass('fas').addClass('far'); toast('Removed from wishlist.','info'); }
        } else { toast(r.msg || 'Login required.','error'); }
    }, 'json');
});

// LIVE SEARCH
var _st;
$('#searchInput').on('input', function() {
    var q = $(this).val().trim();
    clearTimeout(_st);
    if (q.length < 2) { $('#suggestions').hide(); return; }
    _st = setTimeout(function() {
        $.get('/Handlers/AjaxHandler.ashx', {action:'search', q:q}, function(r) {
            var $s = $('#suggestions').empty();
            if (r && r.length) {
                $.each(r, function(i, item) {
                    $('<div class="suggestion-item">').text(item.Name)
                        .on('click', function() { window.location = '/User/ProductDetail.aspx?slug=' + item.Slug; })
                        .appendTo($s);
                });
                $s.show();
            } else { $s.hide(); }
        }, 'json');
    }, 350);
});
$(document).on('click', function(e) { if (!$(e.target).closest('.search-box').length) $('#suggestions').hide(); });

// CART QUANTITY
$(document).on('click', '.qty-btn', function() {
    var dir = $(this).data('dir'), $inp = $(this).closest('.qty-grp').find('.qty-inp');
    var v = parseInt($inp.val()), nv = dir === 'inc' ? v + 1 : v - 1;
    if (nv < 1) return;
    var cartId = $(this).data('cid');
    $.post('/Handlers/AjaxHandler.ashx', {action:'updatecart', cid:cartId, qty:nv}, function(r) {
        if (r.ok) {
            $inp.val(nv);
            var price = parseFloat($inp.closest('tr').data('price'));
            $inp.closest('tr').find('.line-total').text('Rs. ' + Math.round(price * nv).toLocaleString());
            recalcCart();
        }
    }, 'json');
});

// REMOVE FROM CART
$(document).on('click', '.btn-remove', function() {
    if (!confirm('Remove this item?')) return;
    var cid = $(this).data('cid');
    $.post('/Handlers/AjaxHandler.ashx', {action:'removecart', cid:cid}, function(r) {
        if (r.ok) {
            $(this).closest('tr').fadeOut(300, function() { $(this).remove(); recalcCart(); });
            var c = parseInt($('.cart-badge').text()) - 1;
            $('.cart-badge').text(Math.max(0, c));
            toast('Item removed.', 'info');
        }
    }.bind(this), 'json');
});

function recalcCart() {
    var sub = 0;
    $('tr[data-price]').each(function() {
        sub += parseFloat($(this).data('price')) * parseInt($(this).find('.qty-inp').val());
    });
    var del = sub >= 5000 ? 0 : 150;
    var disc = parseFloat($('#discountAmt').val() || 0);
    $('#cartSub').text('Rs. ' + Math.round(sub).toLocaleString());
    $('#cartDel').text(del === 0 ? 'FREE' : 'Rs. ' + del);
    $('#cartTotal').text('Rs. ' + Math.round(sub + del - disc).toLocaleString());
}

// COUPON
$('#btnCoupon').on('click', function() {
    var code = $('#couponCode').val().trim().toUpperCase();
    var sub  = parseFloat($('#rawSub').val() || 0);
    if (!code) { toast('Enter a coupon code.', 'error'); return; }
    $.post('/Handlers/AjaxHandler.ashx', {action:'coupon', code:code, sub:sub}, function(r) {
        if (r.ok) {
            $('#discountAmt').val(r.disc);
            $('#discRow').show();
            $('#discDisplay').text('- Rs. ' + r.disc.toLocaleString());
            $('#couponMsg').removeClass('error').addClass('success').text('✓ ' + r.msg);
            $('#appliedCoupon').val(code);
            recalcCart();
            toast('Coupon applied!', 'success');
        } else {
            $('#couponMsg').removeClass('success').addClass('error').text('✗ ' + r.msg);
        }
    }, 'json');
});

// PRODUCT IMAGE GALLERY
$(document).on('click', '.thumb', function() {
    $('#mainImg').attr('src', $(this).data('full'));
    $('.thumb').removeClass('active');
    $(this).addClass('active');
});

// PRODUCT DETAIL QTY
$('#btnDec').on('click', function() { var v = parseInt($('#detQty').val()); if (v > 1) $('#detQty').val(v - 1); });
$('#btnInc').on('click', function() { var v = parseInt($('#detQty').val()); $('#detQty').val(v + 1); });
$('#btnDetCart').on('click', function() {
    $(this).data('qty', parseInt($('#detQty').val()));
});

// STICKY NAV SHADOW
$(window).on('scroll', function() {
    $('#emNav').toggleClass('scrolled', $(this).scrollTop() > 50);
});

// ADMIN SIDEBAR TOGGLE
$(document).on('click', '#sidebarTog', function() { $('.sidebar').toggleClass('open'); });

// IMAGE PREVIEW (admin product form)
$(document).on('change', '#fuImg', function() {
    var f = this.files[0]; if (!f) return;
    var r = new FileReader();
    r.onload = function(e) { $('#imgPreview').attr('src', e.target.result).show(); };
    r.readAsDataURL(f);
});

// SLUG AUTO-GENERATE
$(document).on('input', '#txtName', function() {
    var slug = $(this).val().toLowerCase().replace(/[^a-z0-9]+/g,'-').replace(/^-|-$/g,'');
    var $s = $('#txtSlug'); if (!$s.data('manual')) $s.val(slug);
});
$(document).on('input', '#txtSlug', function() { $(this).data('manual', true); });

// CONFIRM DELETE
$(document).on('click', '.confirm-del', function(e) {
    if (!confirm('Delete this? This cannot be undone.')) { e.preventDefault(); return false; }
});

// AUTO-HIDE ALERTS
setTimeout(function() { $('.em-alert, .alert').fadeOut(500); }, 5000);

// ACTIVE NAV ITEM (mobile)
$(function() {
    var path = window.location.pathname.toLowerCase();
    $('.mob-nav-item').each(function() {
        if (path.indexOf($(this).attr('href').toLowerCase().replace('default.aspx','')) > -1)
            $(this).addClass('active');
    });
});
