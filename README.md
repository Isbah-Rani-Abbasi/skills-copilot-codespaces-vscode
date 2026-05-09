# Simple Course Registration System

A clean, easy-to-understand course registration system built with **React** (frontend) and **Python FastAPI** (backend), using **Supabase** as the database.

Perfect for viva demonstrations - every file is well-commented and easy to modify!

---

## 🎯 Project Structure

```
simple-course-system/
├── backend/                 # Python FastAPI Backend
│   ├── main.py             # All backend logic in ONE file (250 lines)
│   ├── requirements.txt    # Python dependencies
│   └── README.md          # Backend setup instructions
│
└── frontend/               # React Frontend
    ├── src/
    │   ├── App.jsx        # All React components in ONE file
    │   ├── App.css        # All styles
    │   └── index.js       # Entry point
    ├── public/
    │   └── index.html
    └── package.json       # React dependencies
```

---

## 🚀 Quick Start Guide

### Step 1: Setup Backend (Python FastAPI)

```bash
# Navigate to backend folder
cd backend

# Install Python dependencies
pip install -r requirements.txt

# Run the backend server
uvicorn main:app --reload --port 8000
```

**Backend will run on:** `http://localhost:8000`

**Test it:** Open `http://localhost:8000` in browser - you should see:
```json
{"message": "Course Registration Backend is running!"}
```

---

### Step 2: Setup Frontend (React)

Open a **NEW terminal** (keep backend running):

```bash
# Navigate to frontend folder
cd frontend

# Install React dependencies
npm install

# Run the frontend
npm start
```

**Frontend will run on:** `http://localhost:3000`

Your browser will automatically open the login page!

---

## 📊 Database Setup (Supabase)

Your Supabase is already configured! The database tables are:

### 1. **users** table
- id (auto-generated)
- email
- password_hash (SHA256)
- full_name
- role (student/admin)

### 2. **courses** table
- id
- course_code (e.g., "CS101")
- course_name
- instructor
- credits
- schedule
- capacity
- enrolled_count

### 3. **enrollments** table
- id
- student_id (links to users)
- course_id (links to courses)
- status (active/dropped)
- enrollment_date

---

## 🔍 How It Works (Simple Explanation for Viva)

### Frontend (React):
1. **App.jsx** - Single file with all components:
   - `LoginPage` - User login
   - `SignupPage` - New user registration
   - `CoursesPage` - View & enroll in courses
   - `MyCoursesPage` - View enrolled courses

2. **State Management** - Uses React `useState`:
   - `user` - Stores logged-in user info
   - `currentPage` - Tracks which page to show

3. **API Calls** - Uses `fetch()` to call backend:
   ```javascript
   fetch('http://localhost:8000/api/login', {
     method: 'POST',
     body: JSON.stringify({ email, password })
   })
   ```

### Backend (Python FastAPI):
1. **main.py** - Single file with all endpoints:
   - `POST /api/signup` - Create new user
   - `POST /api/login` - Login existing user
   - `GET /api/courses` - Get all courses
   - `POST /api/enroll` - Enroll in course
   - `DELETE /api/enrollments/{id}` - Drop course

2. **Password Security**:
   - Passwords are **hashed** with SHA256 before storing
   - During login: hash input password → compare with stored hash
   - **This is the fix for your "Invalid credentials" bug!**

3. **Database Connection**:
   ```python
   supabase = create_client(SUPABASE_URL, SUPABASE_KEY)
   supabase.table('users').select('*').execute()
   ```

---

## 🐛 Common Issues & Solutions

### Issue 1: "Invalid credentials" error
**Cause:** Password comparison mismatch  
**Solution:** This code **hashes passwords correctly** during both signup AND login:

```python
# During signup (line 87):
password_hash = hash_password(request.password)  # Hash it

# During login (line 133):
password_hash = hash_password(request.password)  # Hash it again
if user['password_hash'] != password_hash:       # Compare hashes
```

### Issue 2: CORS Error
**Cause:** Frontend can't connect to backend  
**Solution:** Already handled in backend with `CORSMiddleware`

### Issue 3: Backend not connecting to Supabase
**Cause:** Wrong credentials  
**Solution:** Check `SUPABASE_URL` and `SUPABASE_KEY` in `main.py` (lines 20-21)

---

## 🎓 Key Points for Viva

### 1. **Why Python FastAPI?**
- Fast and modern
- Automatic API documentation (visit `http://localhost:8000/docs`)
- Easy to understand
- Type hints make code clear

### 2. **Why React?**
- Component-based (reusable)
- State management with hooks
- Fast rendering
- Industry standard

### 3. **Security Features:**
- Passwords are hashed (SHA256)
- Never store plain text passwords
- Input validation with Pydantic models

### 4. **Database Design:**
- Normalized tables (users, courses, enrollments)
- Foreign keys for relationships
- Enrollment count tracking

### 5. **Error Handling:**
- Try-catch blocks in frontend
- HTTP exceptions in backend
- User-friendly error messages

---

## 🔧 Easy Modifications (During Viva)

### Add a new field to signup:
1. **Frontend** (App.jsx line 174):
   ```javascript
   const [phoneNumber, setPhoneNumber] = useState('');
   ```

2. **Backend** (main.py line 50):
   ```python
   class SignupRequest(BaseModel):
       phone_number: str
   ```

### Add a new API endpoint:
```python
@app.get("/api/students")
def get_all_students():
    result = supabase.table('users').select('*').eq('role', 'student').execute()
    return result.data
```

### Change password hashing algorithm:
Replace `hashlib.sha256` with `bcrypt` for better security (main.py line 62)

---

## 📝 Test Credentials

**Create a test account:**
- Email: `test@nu.edu.pk`
- Password: `password123`
- Name: `Test Student`

Or use your existing account:
- Email: `k260004@nu.edu.pk`

---

## 🎉 Features

✅ User authentication (signup/login)  
✅ View all available courses  
✅ Enroll in courses  
✅ View enrolled courses  
✅ Drop courses  
✅ Capacity checking  
✅ Real-time updates  
✅ Responsive design  
✅ Error handling  

---

## 📚 Technologies Used

- **Frontend:** React 18, CSS3
- **Backend:** Python 3.10+, FastAPI, Pydantic
- **Database:** Supabase (PostgreSQL)
- **Authentication:** SHA256 hashing
- **API:** RESTful

---

## 💡 Tips for Viva Success

1. **Understand the flow:** User clicks → Frontend sends request → Backend processes → Database updates → Frontend displays result

2. **Know your code:** Every line is commented - read them!

3. **Be ready to modify:** Practice adding a new field or endpoint

4. **Explain security:** Why we hash passwords, why we validate input

5. **Show the docs:** `http://localhost:8000/docs` has auto-generated API documentation

---

## 🆘 Need Help?

1. Check if backend is running: `http://localhost:8000`
2. Check if frontend is running: `http://localhost:3000`
3. Check browser console for errors (F12)
4. Check terminal for backend errors

---

**Good luck with your viva! 🎓**
