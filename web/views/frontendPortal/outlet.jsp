<%-- 
    Document   : outlet
    Created on : 2025年4月21日, 下午7:07:26
    Author     : wailu
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>   
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Our Store</title>
        <%@ include file="/views/required/storeHeader.jsp"%>
    </head>
    <body data-bs-spy="scroll" data-bs-target="#header" tabindex="0">



        <!-- Outlet Section -->
        <section id="outlet-location" style="padding: 60px 0; text-align: center; background-color: #f3f2ed;">
            <h2 style="font-size: 32px; margin-bottom: 20px;">📍 Visit Our Bookstore Outlet</h2>
            <p style="font-size: 16px; color: #555; margin-bottom: 10px;">
                Discover a cozy corner of the world filled with stories, pages, and peace. Drop by and say hello!
            </p>
            <p style="font-size: 16px; color: #333; font-weight: bold; margin-bottom: 40px;">
                🕘 Open Daily: 9:00 AM – 10:00 PM
            </p>

            <!-- Embedded Google Map -->
            <div style="max-width: 900px; margin: 0 auto; border-radius: 12px; overflow: hidden; box-shadow: 0 4px 10px rgba(0,0,0,0.1);">
                <iframe 
                    src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3162.903154464115!2d-122.0842496846916!3d37.42206597982559!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x808fb5a6cf00e9c3%3A0x43c9f5b73537e843!2sGoogleplex!5e0!3m2!1sen!2sus!4v1617920503605!5m2!1sen!2sus" 
                    width="100%" 
                    height="400" 
                    style="border:0;" 
                    allowfullscreen="" 
                    loading="lazy" 
                    referrerpolicy="no-referrer-when-downgrade">
                </iframe>
            </div>
        </section>
       <%@ include file="/views/required/storeFooter.jsp"%>
    </body>
</html>



