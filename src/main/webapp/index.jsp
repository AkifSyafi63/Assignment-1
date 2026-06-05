<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Student Profile Form</title>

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

        .container {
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
            color: white;
            margin-bottom: 30px;
            text-align: left;
        }

        form {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: white;
        }

        input[type="text"],
        input[type="email"] {
            width: 100%;
            padding: 14px;
            background: #11111d;
            border: 1px solid rgba(168,85,247,0.3);
            border-radius: 10px;
            color: white;
            box-sizing: border-box;
        }

        textarea {
            width: 100%;
            height: 120px;
            padding: 14px;
            background: #11111d;
            border: 1px solid rgba(168,85,247,0.3);
            border-radius: 10px;
            color: white;
            resize: none;
            box-sizing: border-box;
        }

        input:focus,
        textarea:focus {
            outline: none;
            border-color: #a855f7;
            box-shadow: 0 0 10px rgba(168,85,247,0.4);
        }

        .full-width {
            grid-column: 1 / span 2;
        }

        .hobbies {
            grid-column: 1 / span 2;
        }

        .hobbies label {
            margin-right: 20px;
            font-weight: normal;
        }

        .btn {
            grid-column: 1 / span 2;

            padding: 15px;
            border: none;
            border-radius: 12px;

            background: linear-gradient(
                    90deg,
                    #7c3aed,
                    #c026d3
            );

            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        .btn:hover {
            box-shadow: 0 0 20px rgba(168,85,247,0.5);
        }
        .hobbies{
            display:flex;
            flex-wrap:wrap;
            gap:15px;
        }

        .hobbies label{
            background:#11111d;
            border:1px solid rgba(168,85,247,0.3);
            padding:10px 15px;
            border-radius:20px;
            cursor:pointer;
        }
    </style>

</head>

<body>

<div class="container">

    <h1>Student Profile Form</h1>

    <form action="profile" method="post">

        <div>
            <label>Full Name</label>
            <input type="text" name="fullname" required>
        </div>

        <div>
            <label>Student ID</label>
            <input type="text" name="studentid" required>
        </div>

        <div>
            <label>Program</label>
            <input type="text" name="program" required>
        </div>

        <div>
            <label>Email Address</label>
            <input type="email" name="email" required>
        </div>

        <div class="hobbies">
            <label><input type="checkbox" name="hobbies" value="Reading"> 📚 Reading</label>
            <label><input type="checkbox" name="hobbies" value="Gaming"> 🎮 Gaming</label>
            <label><input type="checkbox" name="hobbies" value="Music"> 🎵 Music</label>
            <label><input type="checkbox" name="hobbies" value="Sports"> ⚽ Sports</label>
            <label><input type="checkbox" name="hobbies" value="Traveling"> ✈️ Traveling</label>
            <label><input type="checkbox" name="hobbies" value="Coding"> 💻 Coding</label>
        </div>

        <div class="full-width">
            <label>Self Introduction</label>
            <textarea name="intro"></textarea>
        </div>

        <input type="submit" value="Submit Profile" class="btn">

    </form>

</div>

</body>
</html>
