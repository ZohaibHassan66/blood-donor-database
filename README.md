# 🩸 Blood Donor Database

A relational database system designed to manage blood donors, blood banks, hospitals, patients, and blood orders. This was developed as a 2nd semester university project at **The Islamia University of Bahawalpur (IUB)**.

---

## 📋 Project Overview

This database system keeps track of:
- Blood donors and their donated blood
- Blood banks and the blood types they store
- Hospitals and patients who need blood
- Blood orders from patients via hospitals
- Receptionists and blood bank managers

---

## 🗃️ Database Tables

| Table | Description |
|---|---|
| `donor` | Stores donor personal info and age |
| `blood` | Blood records linked to donors |
| `blood_bank` | Blood bank branches and their orders |
| `blood_bank_blood_types` | Normalized table for blood types per bank |
| `blood_bank_manager` | Managers assigned to each blood bank |
| `blood_order` | Orders placed by patients via hospitals |
| `hospital` | Hospital name, address, contact |
| `patient` | Patient personal information |
| `receptionist` | Receptionists linked to donors and blood banks |

---

## 🔗 Relationships

- A **Donor** donates **Blood**
- A **Receptionist** registers **Donors** and works at a **Blood Bank**
- A **Blood Bank** has a **Manager** and stores multiple **Blood Types**
- A **Patient** places a **Blood Order** via a **Hospital**
- A **Blood Order** is fulfilled by a **Blood Bank**

---

## 📐 Diagrams

| Diagram | File |
|---|---|
| ER Diagram | `Erd_diagram.jpg` |
| Entity Relationship Diagram | `Entity_relationship_diagram.jpg` |
| Relationship Diagram | `Relationship_diagram.jpg` |

---

## 🚀 How to Import

1. Open **XAMPP** and start **Apache + MySQL**
2. Go to `http://localhost/phpmyadmin`
3. Click **New** → Create database named `blood donor database`
4. Click **Import** → Choose `blood_donor_database.sql`
5. Click **Go** ✅

---

## 💻 Technologies Used

- **MySQL** — Database
- **phpMyAdmin** — Database Management
- **XAMPP** — Local Server
- **draw.io** — ER Diagrams

---

## 👨‍💻 Author

**Zohaib Hassan**
BS Computer Science — 6th Semester
The Islamia University of Bahawalpur (IUB)
