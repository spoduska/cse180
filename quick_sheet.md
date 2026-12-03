# CSE 180 Quick Commands Reference

1. Open Docker Desktop (Mac/Windows). On Linux: `sudo systemctl start docker`

2. Go to your lab folder

```
cd ~/repos/github/edu/cse180
```

3. Start the database container (leave this terminal open)

```
docker compose -f cse180-compose.yml up
```

4. In a second terminal, connect to the database

```
docker exec -it container-psql psql -U cse180 -d cse180
```

5. Inside psql, go to your lab folder and run a script

```
\cd /CSE180-lab
\! ls
\i create_lab1.sql
\d
```

If the prompt shows `cse180-#` instead of `cse180=#`, you forgot a semicolon. Type `\r` to reset.

6. Set the default schema (once per lab, then \q and reconnect)

```
ALTER ROLE cse180 SET SEARCH_PATH TO Lab1;
```

7. Quit psql and stop the container

```
\q
```

then in the first terminal Ctrl+C and

```
docker compose -f cse180-compose.yml down
```
