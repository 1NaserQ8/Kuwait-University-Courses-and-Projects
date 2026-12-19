# 🎓 Kuwait University – Courses & Projects

**Naser Salamat · Computer Science · Kuwait University**

| Course | Labs / HW | Project | Repo |
|---|---|---|---|
| **CS223** Systems Programming | 16 labs · 3 HW | NetQuiz | [program](https://github.com/1NaserQ8/program) |
| **CS470** Database Systems | 23 labs · 5 HW | Car Crash database | [database](https://github.com/1NaserQ8/database) |
| **CS390** Software Engineering | 3 reports | CS ARCS | [CS-ARCS](https://github.com/1NaserQ8/CS-ARCS-Peer-Tutoring-System) 🔒 |
| **Web Development** | – | Trip Kuwait · MERN map app | [web-development](https://github.com/1NaserQ8/web-development) |
| **Bioinformatics** | – | Bacteria patterns → disease | [Bioinformatics](https://github.com/1NaserQ8/Bioinformatics-Microbe-Disease-Pipeline) 🔒 |
| **CS491** Capstone I | – | ProofYouKnow | private team repo |

🔒 = private

---

## Projects

### 🧩 CS ARCS – Peer-Tutoring System (CS390, individual)
A website where a **junior** student asks for help, a **senior** in a related course accepts and tutors them in a library room, and a **faculty member** checks the proof before giving the senior extra credit.

| Senior accepts a request | Faculty reviews the session |
|---|---|
| ![Accept](images/cs-arcs-accept.png) | ![Review](images/cs-arcs-review.png) |

- **Built with:** Python, SQLite, HTML/CSS/JS, using a layered design (controllers → services → database).
- **Safe accept:** when two seniors click at the same moment, only one gets the request (50 of 50 test runs correct).
- **Testing:** 47 automated tests (API, browser, accessibility, load and security). 43 passed, 0 failed, and 4 need real servers.

### 📡 NetQuiz – Online Quiz Game (CS223, team of 3)
A quiz game in **C** where many players connect to a server over the network and answer questions in real time.

![NetQuiz design](images/netquiz-design.png)

- **Server and client:** the server runs game rooms, and each player uses the client program.
- **Shared library:** the game logic (`libgame.so`) is shared by both programs.
- **Systems topics:** sockets, threads with mutex locks, dynamic memory and logging.

### 🚗 Car Crash Database (CS470, team of 2)
A relational database built from the **City of Chicago's real traffic-crash data**.

![ER diagram](images/car-crash-er.png)

- **Design:** an ER diagram centred on *Crash*, linked to location, weather, lighting, road condition, injuries and causes.
- **Phases:** 0 → 3, then a final report and SQL queries on the real data.

### 🌐 Trip Kuwait & MERN Map App (Web Development, teams)
- **Trip Kuwait:** a travel website with hotels, restaurants, events, reviews, user accounts and an admin page (React, Node.js, Express, MongoDB).
- **MERN map app:** an interactive OpenLayers map with user accounts, contact messages and an admin page.

### 🧬 Bacteria Patterns → Human Disease (Bioinformatics, team of 8)
Do bacteria that share the same genetic pattern also share the same human diseases?
- **Data:** a Python tool collected 50,388 bacteria–disease records from 6 databases, then the team cleaned and analysed them.
- **My part:** the Shigella phage tables, and checking whether bacteria in the same pattern go up or down together for the same disease. They don't: only 60% agree.

### 🎓 ProofYouKnow – Capstone I (CS491, team of 4)
A system that checks that a student really understands the code they submitted on Moodle.
- **My part:** the Moodle test server (Docker), access rules and safe logs, the camera/face-check study, and the Moodle LTI 1.3 launch (21/21 checks passed).

---
Hackathons: [Hackathons-and-Competitions](https://github.com/1NaserQ8/Hackathons-and-Competitions)
