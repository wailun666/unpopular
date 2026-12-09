<%-- 
    Document   : aboutUs
    Created on : 2025年4月21日, 下午7:24:50
    Author     : wailu
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>  
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
         <title>About Us</title>
         <%@ include file="/views/required/storeHeader.jsp"%>   
    </head>
    <body data-bs-spy="scroll" data-bs-target="#header" tabindex="0">
        

        <section id="about-us" style="background-color: #F3F2ED; padding: 80px 0; font-family: 'Segoe UI', sans-serif;">
            <div class="container" style="max-width: 1140px; margin: auto; padding: 0 20px;">
                <div class="row align-items-center" style="display: flex; flex-wrap: wrap;">
                    <!-- Left: Text -->
                    <div class="col-md-6" style="flex: 1; min-width: 300px; padding: 20px;">
                        <h2 style="font-size: 36px; margin-bottom: 20px;">📚 Our Story</h2>
                        <p style="font-size: 17px; line-height: 1.8; color: #444;">
                            <strong>UNPOPULAR BOOKSTORE</strong> was born out of a belief that every book — even the underrated, the overlooked, 
                            and the unexpected — has the power to inspire. In a world flooded with bestsellers and hype, 
                            we offer something different: a cozy place where you can discover the unknown, rediscover the forgotten, 
                            and fall in love with the quiet charm of hidden stories.
                        </p>
                        <p style="font-size: 17px; line-height: 1.8; color: #444;">
                            We started as a small idea between friends — late-night talks, coffee-stained pages, and the joy of sharing 
                            our favorite underdog novels. Today, we’ve grown into a passionate team dedicated to curating a library of books 
                            that truly deserve your time and heart.
                        </p>
                    </div>

                    <!-- Right: Image -->
                    <div class="col-md-6" style="flex: 1; min-width: 300px; padding: 20px; text-align: center;">
                        <img src="${pageContext.request.contextPath}/images/bookstore.png" alt="Bookstore interior" style="width: 100%; max-width: 500px; border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.1);">
                    </div>
                </div>

                <!-- Our Team (Bigger & Bolder) -->
                <div style="margin: 100px 0; text-align: center;">
                    <h3 style="font-size: 38px; margin-bottom: 50px; font-weight: 600;">
                        <span style="font-size: 34px;">👥</span> Meet Our Team
                    </h3>

                    <div style="display: flex; flex-wrap: wrap; justify-content: center; gap: 80px;">
                        <!-- Team Member 1 -->
                        <div style="max-width: 240px;">
                            <img src="${pageContext.request.contextPath}/images/team1.png" style="width: 160px; height: 160px; border-radius: 50%; object-fit: cover; box-shadow: 0 6px 20px rgba(0,0,0,0.12); transition: transform 0.3s;">
                            <h4 style="margin: 20px 0 10px; font-size: 20px;">Liew Jie Er</h4>
                            <p style="font-size: 16px; color: #666;">Founder & Curator</p>
                        </div>

                        <!-- Team Member 2 -->
                        <div style="max-width: 240px;">
                            <img src="${pageContext.request.contextPath}/images/team2.png" style="width: 160px; height: 160px; border-radius: 50%; object-fit: cover; box-shadow: 0 6px 20px rgba(0,0,0,0.12); transition: transform 0.3s;">
                            <h4 style="margin: 20px 0 10px; font-size: 20px;">Tan Wai Lun</h4>
                            <p style="font-size: 16px; color: #666;">Operations Lead</p>
                        </div>

                        <!-- Team Member 3 -->
                        <div style="max-width: 240px;">
                            <img src="${pageContext.request.contextPath}/images/team3.png" style="width: 160px; height: 160px; border-radius: 50%; object-fit: cover; box-shadow: 0 6px 20px rgba(0,0,0,0.12); transition: transform 0.3s;">
                            <h4 style="margin: 20px 0 10px; font-size: 20px;">Jeff Wong Wei Quan</h4>
                            <p style="font-size: 16px; color: #666;">Community Builder</p>
                        </div>
                    </div>
                </div>

                <!-- Mission + Values -->
                <div class="row" style="margin-top: 60px; display: flex; gap: 30px; flex-wrap: wrap;">
                    <div class="col-md-6" style="background: #fff; border-left: 5px solid #CBA135; padding: 30px; border-radius: 8px; flex: 1; min-width: 280px;">
                        <h4 style="margin-bottom: 15px;">🎯 Our Mission</h4>
                        <p style="font-size: 16px; color: #555;">
                            To champion the unseen. We aim to create a space where niche genres, indie authors, and 
                            forgotten classics shine. We don’t chase trends — we embrace individuality and authenticity in every page we recommend.
                        </p>
                    </div>

                    <div class="col-md-6" style="background: #fff; border-left: 5px solid #CBA135; padding: 30px; border-radius: 8px; flex: 1; min-width: 280px;">
                        <h4 style="margin-bottom: 15px;">💛 What We Value</h4>
                        <ul style="font-size: 16px; color: #555; list-style: none; padding-left: 0;">
                            <li>✓ Passionate storytelling</li>
                            <li>✓ Honest recommendations</li>
                            <li>✓ Small authors, big ideas</li>
                            <li>✓ Human connection over hype</li>
                        </ul>
                    </div>
                </div>

                <!-- Closing Quote -->
                <div style="margin-top: 60px; text-align: center;">
                    <blockquote style="font-size: 20px; font-style: italic; color: #333; max-width: 700px; margin: auto;">
                        “Some books are just waiting to find the right reader. At UNPOPULAR BOOKSTORE, we make sure they do.”
                    </blockquote>
                </div>
            </div>
        </section>
        <%@ include file="/views/required/storeFooter.jsp"%>

    </body>
</html>
