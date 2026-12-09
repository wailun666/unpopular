$(document).ready(function () {

    $("#exportExcel").click(function () {
        const name = $("#exportExcel").val();
        ;
        let table = document.querySelector(".table-responsive table");
        if (!table) {
            alert("No table found to export!");
            return;
        }

        let wb = XLSX.utils.book_new();
        let ws = XLSX.utils.table_to_sheet(table);
        let rowCount = table.rows.length;

        if (rowCount <= 1) {
            alert("No data found to export!");
            return;
        }

        XLSX.utils.book_append_sheet(wb, ws, name);
        XLSX.writeFile(wb, "" + name + ".xlsx");
    });

    $("#resetButton").click(function (event) {
        event.preventDefault();
        $("input[type='text'], input[type='date']").val("");
        $("input[type='number']").val("");
        $("select").prop("selectedIndex", 0);
    });

    const successAlert = document.getElementById('successAlert');
    const errorAlert = document.getElementById('errorAlert');

    if (successAlert) {
        setTimeout(function () {
            successAlert.classList.remove('show');
            setTimeout(function () {
                successAlert.remove();
            }, 150);
        }, 3000);
    }

    if (errorAlert) {
        setTimeout(function () {
            errorAlert.classList.remove('show');
            setTimeout(function () {
                errorAlert.remove();
            }, 150);
        }, 3000);
    }


    function checkMobileView() {
        if (window.innerWidth < 768) {
            $("#content").addClass("mobile-view");
        } else {
            $("#content").removeClass("mobile-view");
        }
    }

    checkMobileView();
    $(window).resize(function () {
        checkMobileView();
    });



    const openImageModal = function (imageSrc) {
        $('#modalImage').attr('src', imageSrc);
        new bootstrap.Modal($('#imageModal')[0]).show();
    };

    $('#productImage').on('change', function () {
        const fileInput = $(this);
        const file = this.files[0];

        if (file) {
            const reader = new FileReader();

            reader.onload = function (e) {
                const previewDiv = $('.file-preview');

                if (!previewDiv.length) {
                    $('<div>')
                        .addClass('mb-2 file-preview')
                        .append(
                            $('<img>')
                                .attr({
                                    'src': e.target.result,
                                    'alt': 'Preview'
                                })
                                .css({
                                    'max-width': '150px',
                                    'max-height': '150px',
                                    'border': '1px solid #ddd',
                                    'border-radius': '4px',
                                    'cursor': 'pointer'
                                })
                                .addClass('product-thumbnail'),
                            $('<p>')
                                .addClass('text-muted small mt-1')
                                .text('(Preview - Click to enlarge)')
                        )
                        .insertBefore(fileInput);
                } else {
                    previewDiv.find('img').attr('src', e.target.result);
                }
            };

            reader.readAsDataURL(file);
        } else {
            $('.file-preview').remove();
        }
    });

    $(document).on('click', '.product-thumbnail', function () {
        openImageModal($(this).attr('src'));
    });



});
function togglePassword(iconElement) {
    const passwordInput = iconElement.previousElementSibling;

    if (passwordInput.type === 'password') {
        passwordInput.type = 'text';
        iconElement.innerHTML = '<i class="fas fa-eye-slash"></i>';
    } else {
        passwordInput.type = 'password';
        iconElement.innerHTML = '<i class="fas fa-eye"></i>';
    }
}
