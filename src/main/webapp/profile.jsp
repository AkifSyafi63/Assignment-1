<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>My Profile</title>

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #070712;
            color: white;
            margin: 0;
            padding: 40px;

            background-image:
                    radial-gradient(circle at top left,
                    rgba(139,92,246,0.25),
                    transparent 30%);
        }

        .profile-card {
            width: 900px;
            margin: auto;

            background: rgba(15,15,25,0.95);

            border: 1px solid rgba(139,92,246,0.3);
            border-radius: 20px;

            padding: 35px;

            box-shadow:
                    0 0 30px rgba(139,92,246,0.15);
        }

        h1 {
            text-align: center;
            margin-bottom: 35px;
        }

        .profile-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .avatar {
            width: 100px;
            height: 100px;
            margin: auto;
            border-radius: 50%;

            background: linear-gradient(
                    135deg,
                    #7c3aed,
                    #c026d3
            );

            display: flex;
            justify-content: center;
            align-items: center;

            font-size: 40px;
            font-weight: bold;
        }

        .section-title {
            color: #c084fc;
            margin-top: 25px;
            margin-bottom: 15px;
        }

        .info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .info-box {
            background: #11111d;
            border: 1px solid rgba(168,85,247,0.25);
            border-radius: 12px;
            padding: 15px;
        }

        .label {
            color: #c084fc;
            font-size: 14px;
            margin-bottom: 5px;
        }

        .value {
            font-size: 17px;
        }

        .hobby-list {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }

        .hobby-tag {
            background: rgba(124,58,237,0.2);
            border: 1px solid rgba(168,85,247,0.4);
            padding: 8px 15px;
            border-radius: 20px;
        }

        .intro-box {
            background: #11111d;
            border: 1px solid rgba(168,85,247,0.25);
            border-radius: 12px;
            padding: 20px;
            line-height: 1.8;
        }

        .back-btn {
            display: block;
            margin-top: 30px;
            text-align: center;

            background: linear-gradient(
                    90deg,
                    #7c3aed,
                    #c026d3
            );

            color: white;
            text-decoration: none;

            padding: 15px;
            border-radius: 12px;
        }

    </style>

</head>

<body>

<div class="profile-card">

    <div class="profile-header">

        <div class="avatar">👤</div>

        <h1>${fullname}</h1>

    </div>

    <h2 class="section-title">Student Information</h2>

    <div class="info-grid">

        <div class="info-box">
            <div class="label">Student ID</div>
            <div class="value">${studentid}</div>
        </div>

        <div class="info-box">
            <div class="label">Program</div>
            <div class="value">${program}</div>
        </div>

        <div class="info-box">
            <div class="label">Email</div>
            <div class="value">${email}</div>
        </div>

    </div>

    <h2 class="section-title">Hobbies</h2>

    <div class="hobby-list">

        <%
            String[] hobbies = (String[]) request.getAttribute("hobbies");

            if (hobbies != null) {
                for (String hobby : hobbies) {
        %>

        <div class="hobby-tag"><%= hobby %></div>

        <%
                }
            }
        %>

    </div>

    <h2 class="section-title">About Me</h2>

    <div class="intro-box">
        ${intro}
    </div>

    <a href="index.jsp" class="back-btn">
        Back to Form
    </a>

</div>

</body>
</html>
