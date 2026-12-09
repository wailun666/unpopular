$(document).ready(function() {
    const sidebar = $("#sidebar");
    const sidebarContainer = $(".sidebar-container");
    const toggleBtn = $("#toggle-btn");
    const submenuToggles = $(".submenu-toggle");
    const mainContent = $("#main-content, .content, #content");
    
    // Function to activate current menu item based on URL
    function activateCurrentMenu() {
        const currentPath = window.location.pathname;
        const currentSearch = window.location.search;
        const fullPath = currentPath + currentSearch;
        
        // Remove active class from all menu items first
        $('.nav-link').removeClass('active');
        
        // Check for profile first since it's more specific
        if (fullPath.includes('user') && fullPath.includes('action=profile')) {
            $('a.nav-link[href*="profile"]').addClass('active');
            return;
        }
        
        // Define URL patterns and their corresponding menu items
        const menuPatterns = {
            'dashboard': 'dashboard',
            'user': 'staff',
            'customer': 'customer',
            'category': 'category',
            'product': 'product',
            'order': 'order',
            'rating': 'rating',
            'discount': 'promotion',
            'slideshow': 'slideshow',
            'report': 'report'
        };
        
        // Check which pattern matches the current URL
        for (const [pattern, section] of Object.entries(menuPatterns)) {
            if (fullPath.includes(pattern)) {
                // Find the corresponding menu item
                if (section === 'staff') {
                    $(".nav-link.submenu-toggle:contains('Staff')").addClass('active');
                } else if (section === 'customer') {
                    $(".nav-link.submenu-toggle:contains('Customer')").addClass('active');
                } else if (section === 'category') {
                    $(".nav-link.submenu-toggle:contains('Category')").addClass('active');
                } else if (section === 'product') {
                    $(".nav-link.submenu-toggle:contains('Products')").addClass('active');
                } else if (section === 'order') {
                    $(".nav-link.submenu-toggle:contains('Order')").addClass('active');
                } else if (section === 'promotion') {
                    $(".nav-link.submenu-toggle:contains('Promotion')").addClass('active');
                } else if (section === 'slideshow') {
                    $(".nav-link.submenu-toggle:contains('Slideshow')").addClass('active');
                } else {
                    // For non-submenu items
                    $(`a.nav-link[href*="${pattern}"]`).addClass('active');
                }
                break;
            }
        }
    }
    
    if (localStorage.getItem("dark-mode") === "enabled") {
        $("body").addClass("dark-mode");
    }
    
    if (localStorage.getItem("sidebar-collapsed") === "true") {
        sidebar.addClass("collapsed");
        sidebarContainer.addClass("collapsed");
        mainContent.addClass("expanded");
        sidebar.addClass("hide-content");
    }

    toggleBtn.on("click", function(e) {
        e.preventDefault();
        const windowWidth = window.innerWidth;

        // Toggle sidebar state
        if (!sidebar.hasClass("collapsed")) {
            // About to collapse: hide content instantly
            sidebar.addClass("hide-content");
            setTimeout(function() {
                sidebar.addClass("collapsed");
                sidebarContainer.addClass("collapsed");
                mainContent.addClass("expanded");
            }, 100); // Wait for opacity transition
        } else {
            // About to expand: expand sidebar, then show content
            sidebar.removeClass("collapsed");
            sidebarContainer.removeClass("collapsed");
            mainContent.removeClass("expanded");
            setTimeout(function() {
                sidebar.removeClass("hide-content");
            }, 300); // Wait for width transition
        }

        // Only store collapsed state if not on mobile
        if (windowWidth > 767) {
            localStorage.setItem("sidebar-collapsed", sidebar.hasClass("collapsed"));
        }

        setTimeout(function() {
            $(window).trigger('resize');
        }, 400);
    });

    // Handle submenu toggle clicks
    submenuToggles.on("click", function(e) {
        e.preventDefault();
        // Remove active class from all menu items
        $('.nav-link').removeClass('active');
        // Add active class to the clicked item
        $(this).addClass('active');
        // Toggle submenu
        $(this).next(".submenu").slideToggle();
        // Close other submenus
        $(".submenu").not($(this).next(".submenu")).slideUp();
    });
    
    // Handle clicks on non-submenu items
    $('.nav-link:not(.submenu-toggle)').on('click', function() {
        // Remove active class from all menu items
        $('.nav-link').removeClass('active');
        // Add active class to clicked item
        $(this).addClass('active');
        // Close all submenus when clicking a non-submenu item
        $('.submenu').slideUp();
    });
    
    function adjustContentLayout() {
        const windowWidth = window.innerWidth;
        
        if (windowWidth <= 767) { 
            // On mobile, only collapse if not triggered by toggle button
            if (!$(document.activeElement).is('#toggle-btn')) {
                sidebar.addClass("collapsed");
                sidebarContainer.addClass("collapsed");
                sidebar.addClass("hide-content");
            }
            mainContent.css({
                'margin-left': '0',
                'width': '100%'
            });
        } else { 
            // Only restore sidebar if it wasn't manually collapsed
            if (!localStorage.getItem("sidebar-collapsed")) {
                sidebar.removeClass("collapsed");
                sidebarContainer.removeClass("collapsed");
                sidebar.removeClass("hide-content");
            }

            if (sidebar.hasClass("collapsed")) {
                mainContent.css({
                    'margin-left': '60px',
                    'width': 'calc(100% - 60px)'
                });
            } else {
                mainContent.css({
                    'margin-left': '250px',
                    'width': 'calc(100% - 250px)'
                });
            }
        }
    }
    
    adjustContentLayout();
    $(window).on('resize', adjustContentLayout);
    
    // Activate the current menu item when page loads
    activateCurrentMenu();
});