# Find a double assignment

**Hotel operations** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3101) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#find-a-double-assignment)

**Who else has this room tonight?** A hotel prints keys for the night. Two bookings might be perfectly valid on separate dates, but our file is for a single night.

Lay every key under its room number. The second key in one pile tells us to check with reception.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-find-a-double-assignment.git
cd example-find-a-double-assignment
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | room | guest |
| --- | --- | --- |
| A | 201 | Mina |
| B | 202 | Sol |
| C | 201 | Jin |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.stays` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT room, guest
FROM unishop.stays
ORDER BY room, guest;
```

Look at room two hundred and one. Mina and Jin have separate references for the same room.

### 2. Answer the question

```sql
SELECT room, COUNT(*) AS bookings
FROM unishop.stays
GROUP BY room HAVING COUNT(*) > 1;
```

Count bookings per room and keep counts above one. Only that room needs a review.

```json
[
  {
    "room": "201",
    "bookings": 2
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Add a checkout date before you apply this idea to an entire season.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
