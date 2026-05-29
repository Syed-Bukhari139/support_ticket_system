# 🎫 Support Ticket System

A modern Support Ticket System built with Ruby on Rails where customers can create support tickets and support staff can manage, assign, and respond to them efficiently.

---

# 🚀 Features

## 🔐 Authentication

- User Sign Up
- User Login / Logout
- Secure authentication using Devise

---

# 👥 User Roles

## 👤 Customer

Customers can:

- Create tickets
- Edit their own tickets
- Delete their own tickets
- View ticket conversations
- Add comments/replies

## 🛠️ Support Staff

Support staff can:

- View assigned tickets
- Update ticket status
- Assign tickets
- Respond to customer tickets
- Manage ticket workflow

---

# 🎟️ Ticket Features

- Create tickets
- Edit tickets
- Delete tickets
- Ticket assignment
- Ticket priorities
- Ticket statuses
- Ticket conversations/comments
- Search tickets
- Filter by status
- Filter by priority
- Pagination using Kaminari

---

# 📌 Ticket Statuses

- Open
- In Progress
- Closed

---

# ⚡ Ticket Priorities

- Low
- Medium
- High

---

# ✨ Additional Features

- Dashboard with ticket statistics
- Unread comments counter
- Responsive UI using Tailwind CSS
- Role-based access control
- Validation handling
- Flash messages
- Clean modern interface

---

# 🛠️ Tech Stack

## Backend

- Ruby on Rails 8

## Frontend

- Tailwind CSS
- ERB Templates

## Database

- SQLite3

## Authentication

- Devise

## Pagination

- Kaminari

---

# 📦 Gems Used

```ruby
gem "devise"
gem "tailwindcss-rails"
gem "kaminari"
```

---

# ⚙️ Installation Guide

## 1️⃣ Clone Repository

```bash
git clone https://github.com/Syed-Bukhari139/support_ticket_system.git
```

## 2️⃣ Open Project Folder

```bash
cd support_ticket_system
```

## 3️⃣ Install Gems

```bash
bundle install
```

## 4️⃣ Setup Database

```bash
rails db:create
rails db:migrate
```

## 5️⃣ Start Server

```bash
rails server
```

## 6️⃣ Open In Browser

```txt
http://localhost:3000
```

---

# 🔑 Demo Accounts

Use the following demo accounts to test the application.

## 🛠️ Support Staff Account

| Role | Email | Password |
|------|------|------|
| Support Staff | user1@hotmail.com | ticket1 |

## 👤 Customer Accounts

| Role | Email | Password |
|------|------|------|
| Customer | customer1@hotmail.com | ticket1 |
| Customer | customer2@hotmail.com | ticket1 |

---

# 🔄 Application Workflow

## 👤 Customer Flow

1. Customer creates a support ticket
2. Ticket appears in support dashboard
3. Support staff responds and updates status
4. Customer checks responses and conversations

## 🛠️ Support Staff Flow

1. Support staff views assigned tickets
2. Updates ticket status
3. Responds through comments
4. Resolves customer issues

---

# 🗄️ Database Models

## User

- email
- password
- role

## Ticket

- title
- description
- status
- priority
- assigned_to

## Comment

- content
- read_status

---

# ✅ Validations

## Ticket Validations

- Title required
- Description required
- Priority required
- Status required

---

# 🚧 Future Improvements

If given more time, the following features could be added:

- Email notifications
- Real-time chat using ActionCable
- Admin panel
- File attachments
- Ticket categories
- Better dashboard analytics
- Dark mode
- Automated tests using RSpec

---

# 📚 What I Learned

This project helped me practice:

- Rails MVC architecture
- Authentication & Authorization
- ActiveRecord associations
- Role-based systems
- CRUD operations
- UI design with Tailwind CSS
- Pagination & filtering
- Building complete real-world workflows

---

# 👨‍💻 Author

Developed by **Syed Bukhari**

---

# 📄 License

This project is for educational purposes.