"use strict";

// Tab functionality
const tabs = document.querySelectorAll('[data-tab-target]');
const tabContents = document.querySelectorAll('[data-tab-content]');
tabs.forEach(tab => {
    tab.addEventListener('click', () => {
        const target = document.querySelector(tab.dataset.tabTarget);
        tabContents.forEach(tabContent => tabContent.classList.remove('active'));
        tabs.forEach(tab => tab.classList.remove('active'));
        tab.classList.add('active');
        target.classList.add('active');
    });
});

// Responsive Navigation
const hamburger = document.querySelector(".hamburger");
const navMenu = document.querySelector(".menu-list");
hamburger.addEventListener("click", mobileMenu);
function mobileMenu() {
    hamburger.classList.toggle("active");
    navMenu.classList.toggle("responsive");
}
const navLink = document.querySelectorAll(".nav-link");
navLink.forEach(n => n.addEventListener("click", closeMenu));
function closeMenu() {
    hamburger.classList.remove("active");
    navMenu.classList.remove("responsive");
}

// Sticky header
function initScrollNav() {
    var scroll = $(window).scrollTop();
    if (scroll >= 200) {
        $('#header').addClass("fixed-top");
    } else {
        $('#header').removeClass("fixed-top");
    }
}
$(window).scroll(function () {
    initScrollNav();
});

$(document).ready(function () {
    initScrollNav();

    Chocolat(document.querySelectorAll('.image-link'), {
        imageSize: 'contain',
        loop: true,
    });

    $('#header-wrap').on('click', '.search-toggle', function (e) {
        var selector = $(this).data('selector');
        $(selector).toggleClass('show').find('.search-input').focus();
        $(this).toggleClass('active');
        e.preventDefault();
    });

    $(document).on('click touchstart', function (e) {
        if (!$(e.target).is('.search-toggle, .search-toggle *, #header-wrap, #header-wrap *')) {
            $('.search-toggle').removeClass('active');
            $('#header-wrap').removeClass('show');
        }
    });

    $('.main-slider').slick({
        autoplay: false,
        autoplaySpeed: 4000,
        fade: true,
        dots: true,
        prevArrow: $('.prev'),
        nextArrow: $('.next'),
    });

    $('.product-grid').slick({
        slidesToShow: 4,
        slidesToScroll: 1,
        autoplay: false,
        autoplaySpeed: 2000,
        dots: true,
        arrows: false,
        responsive: [
            {breakpoint: 1400, settings: {slidesToShow: 3}},
            {breakpoint: 999, settings: {slidesToShow: 2}},
            {breakpoint: 660, settings: {slidesToShow: 1}}
        ]
    });

    AOS.init({duration: 1200, once: true});

    jQuery('.stellarnav').stellarNav({
        theme: 'plain',
        closingDelay: 250,
    });

    // SEARCH EVENTS
    $('.search-input').on('input', debounce(function () {
        performSearch();
    }, 300));



    $(document).on('click', function (event) {
        if (!$(event.target).closest('.search-box').length) {
            $('.search-results').empty();
        }
    });
});

function debounce(func, delay) {
    let timer;
    return function () {
        clearTimeout(timer);
        timer = setTimeout(() => {
            func.apply(this, arguments);
        }, delay);
    };
}

// Make performSearch global
function performSearch() {
    console.log("Function called");

    var searchQuery = $('.search-input').val().trim();
    var searchResults = $('.search-results');

    if (!searchQuery) {
        searchResults.empty();
        return;
    }


    searchResults.html('<div class="loading">Searching...</div>');

    $.ajax({
        url: 'search',
        type: 'GET',
        data: {query: searchQuery},
        dataType: 'json',
        success: function (products) {

            displaySearchResults(products, searchResults);
        },
        error: function () {
            searchResults.html('<div class="error">Search failed.</div>');
        }
    });
    console.log("Search query:", searchQuery);

}

// Also global
function displaySearchResults(products, searchResults) {
    console.log('Displaying search results:', products);

    // Clear previous results
    searchResults.empty();
    searchResults.css('display', 'block');
    // Check if products is an array and has items
    if (!Array.isArray(products) || products.length === 0) {
        searchResults.css('height', 'fit-content');
        searchResults.html('<div class="no-results">No products found.</div>');
        return;
    }

    searchResults.css('height', '350px');

    // Create a list to hold the products
    const productList = $('<ul class="product-list"></ul>');

    // Add each product to the list
    products.forEach(product => {
        const productItem = $(`
            <li class="product-item1">
                <a href="store?action=viewProduct&id=${product.productId}" class="product-link">
                    <div class="product-image">
                        <img src="${product.imagePath}" alt="${product.productName}" />
                    </div>
                    <div class="product-info">
                        <h4>${product.productName}</h4>
                        <p class="price">$${product.price.toFixed(2)}</p>
                    </div>
                </a>
            </li>
        `);

        // Add click event to the entire product item
        productItem.on('click', function (e) {
            e.preventDefault();
            window.location.href = `store?action=viewProduct&id=${product.productId}`;
        });

        productList.append(productItem);
    });

    // Add the product list to the search results container
    searchResults.append(productList);

    // Show the search results
    searchResults.show();
}
