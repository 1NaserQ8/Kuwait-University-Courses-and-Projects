# CS223 – Systems Programming (Spring 2026)

Systems programming in **C on Linux**: processes, signals, Unix I/O, networking (sockets) and threads.

📁 **Files:** [github.com/1NaserQ8/program](https://github.com/1NaserQ8/program)

| Folder | What's in it |
|---|---|
| [labs/](https://github.com/1NaserQ8/program/tree/main/labs) | 16 labs (lab03 – lab20), C code |
| [homework/](https://github.com/1NaserQ8/program/tree/main/homework) | HW2, HW3, HW4 |
| [project-netquiz/](https://github.com/1NaserQ8/program/tree/main/project-netquiz) | NetQuiz team project (2 milestones + reports) |

## Project – NetQuiz (team of 3)
An online quiz game. Players connect to a server over the network and answer questions in real time.

![NetQuiz design](../images/netquiz-design.png)

- **Server and client:** the server runs the game rooms, and each player uses the client.
- **Shared library:** both programs use the shared game library `libgame.so`.
- **Systems topics:** sockets, threads with mutex locks, memory management and logging.

Team: 1NaserQ8, Abb136, Ali-9005
