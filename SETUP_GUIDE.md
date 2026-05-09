# 🚀 QUICK SETUP GUIDE

## Step-by-Step Installation (5 minutes)

### 1️⃣ Extract the ZIP file
```bash
unzip simple-course-system.zip
cd simple-course-system
```

### 2️⃣ Start the Backend (Terminal 1)

```bash
# Go to backend folder
cd backend

# Install Python packages
pip install -r requirements.txt

# Start backend server
uvicorn main:app --reload --port 8000
```

✅ **You should see:** 
```
INFO:     Uvicorn running on http://127.0.0.1:8000
INFO:     Application startup complete.
```

**Test it:** Open browser → `http://localhost:8000` → Should show:
```json
{"message": "Course Registration Backend is running!"}
```

---

### 3️⃣ Start the Frontend (Terminal 2 - NEW TERMINAL)

**Keep backend running!** Open a NEW terminal:

```bash
# Go to frontend folder
cd frontend

# Install React packages (first time only)
npm install

# Start frontend
npm start
```

✅ **You should see:** 
```
Compiled successfully!
Local:            http://localhost:3000
```

Browser will automatically open → You'll see the **Login Page** 🎉

---

## 🧪 Test Your Installation

### Test 1: Create Account
1. Click "Sign up"
2. Enter:
   - Name: `Your Name`
   - Email: `test@nu.edu.pk`
   - Password: `test123`
3. Click "Sign Up"
4. ✅ Should redirect to Courses page

### Test 2: Login
1. Logout (top right)
2. Login with:
   - Email: `test@nu.edu.pk`
   - Password: `test123`
3. ✅ Should login successfully

### Test 3: Enroll in Course
1. Click any course's "Enroll" button
2. ✅ Should show "Successfully enrolled!"
3. Click "My Courses"
4. ✅ Should see your enrolled course

---

## 🐛 Troubleshooting

### Problem: "Invalid credentials" error
**Solution:** This is already fixed in the Python version! The password hashing works correctly.

### Problem: Backend won't start
**Check:**
- Is Python installed? `python --version` (need 3.7+)
- Are packages installed? `pip install -r requirements.txt`
- Is port 8000 free? (close other programs using it)

### Problem: Frontend won't start
**Check:**
- Is Node.js installed? `node --version` (need 14+)
- Did you run `npm install`?
- Is port 3000 free?

### Problem: "CORS Error" in browser console
**Solution:** Make sure backend is running on port 8000

### Problem: "Connection refused"
**Solution:** Backend isn't running - start it first!

---

## 📂 File Structure Explained

```
simple-course-system/
│
├── README.md                    ← Full documentation
├── BUG_FIX_EXPLANATION.md      ← Why your original code failed
├── SETUP_GUIDE.md              ← This file
│
├── backend/                     
│   ├── main.py                 ← ALL backend code (one file!)
│   └── requirements.txt        ← Python dependencies
│
└── frontend/
    ├── src/
    │   ├── App.jsx             ← ALL React components (one file!)
    │   ├── App.css             ← All styles
    │   └── index.js            ← Entry point
    ├── public/
    │   └── index.html
    └── package.json            ← React dependencies
```

**Everything is in TWO main files:**
1. `backend/main.py` - All backend logic
2. `frontend/src/App.jsx` - All frontend components

Easy to understand and modify during viva! 📚

---

## 🎓 For Your Viva

### What to memorize:

1. **Architecture:** 
   - Frontend (React) runs on port 3000
   - Backend (FastAPI) runs on port 8000
   - Database (Supabase) is PostgreSQL in cloud

2. **Authentication Flow:**
   - User enters password → Hash it (SHA256)
   - Compare hash with stored hash in database
   - Match = login success

3. **API Endpoints:**
   - `POST /api/signup` - Create user
   - `POST /api/login` - Login user
   - `GET /api/courses` - Get courses
   - `POST /api/enroll` - Enroll
   - `DELETE /api/enrollments/{id}` - Drop

4. **Database Tables:**
   - `users` - Stores user accounts
   - `courses` - Stores course info
   - `enrollments` - Links users to courses

### Quick demo flow:
1. Show login page
2. Create account
3. View courses
4. Enroll in course
5. View enrolled courses
6. Drop course
7. Show backend code (`main.py`)
8. Explain password hashing
9. Show API docs (`http://localhost:8000/docs`)

---

## ⏱️ Time Estimates

- Backend setup: **2 minutes**
- Frontend setup: **2 minutes**
- Testing: **1 minute**
- **Total: 5 minutes**

---

## 🆘 Still Having Issues?

1. **Check both terminals are running**
2. **Check browser console (F12)** for errors
3. **Check terminal** for backend errors
4. **Restart both servers** (Ctrl+C then restart)

---

**You're all set! Good luck with your viva! 🎉**
