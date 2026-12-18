# \# AutoGalleryDB

# 

# A car dealership database management project built with \*\*MySQL 8.4\*\*, \*\*Docker Compose\*\*, and \*\*Python\*\*.

# 

# The project demonstrates relational database design, SQL queries, database views, indexes, user permissions, and Python database connectivity.

# 

# \## Technologies

# 

# \- MySQL 8.4

# \- Docker Desktop and Docker Compose

# \- Python 3.10+

# \- mysql-connector-python

# 

# \## Project structure

# 

# ```text

# AutoGalleryDB/

# │

# ├── app/

# │   ├── main.py

# │   ├── requirements.txt

# │   ├── config.example.json

# │   └── config.json          # Created locally; not committed

# │

# ├── init/

# │   ├── 00\_grant.sh

# │   ├── 01\_schema.sql

# │   └── 02\_data.sql

# │

# ├── .env.example

# ├── .gitignore

# ├── compose.yaml

# └── README.md

# ```

# 

# \## Requirements

# 

# Before starting, install:

# 

# 1\. Docker Desktop

# 2\. Python 3.10 or newer

# 3\. Git (optional, for cloning the repository)

# 

# Make sure Docker Desktop is running.

# 

# \## 1. Download the project

# 

# Clone the repository:

# 

# ```bash

# git clone YOUR\_REPOSITORY\_URL

# cd AutoGalleryDB

# ```

# 

# Alternatively, download the repository as a ZIP file and extract it.

# 

# \## 2. Configure environment variables

# 

# Create your local `.env` file from the example.

# 

# \*\*Windows PowerShell:\*\*

# 

# ```powershell

# Copy-Item .env.example .env

# ```

# 

# \*\*macOS / Linux:\*\*

# 

# ```bash

# cp .env.example .env

# ```

# 

# Open `.env` and set your own passwords:

# 

# ```env

# MYSQL\_ROOT\_PASSWORD=YourRootPassword

# MYSQL\_PROJECT\_PASSWORD=YourProjectPassword

# MYSQL\_APP\_PASSWORD=YourAppPassword

# ```

# 

# Do not commit your `.env` file to GitHub.

# 

# \## 3. Start the database

# 

# Run:

# 

# ```bash

# docker compose up -d

# ```

# 

# Check the database status:

# 

# ```bash

# docker compose ps

# ```

# 

# Wait until the MySQL service shows \*\*healthy\*\*.

# 

# The database is configured to use port `3314` on your local computer.

# 

# If this port is already in use, change the host port in `compose.yaml` and update the port in `app/config.example.json` to match.

# 

# \## 4. Database initialization

# 

# When the database starts for the first time with an empty Docker volume, the initialization scripts run automatically in alphabetical order:

# 

# 1\. `00\_grant.sh` – configures database user permissions.

# 2\. `01\_schema.sql` – creates the database tables, relationships, view, and indexes.

# 3\. `02\_data.sql` – inserts sample data.

# 

# The initialization scripts are not executed again when an existing database volume is reused.

# 

# \## 5. Configure the Python application

# 

# Create a local configuration file:

# 

# \*\*Windows PowerShell:\*\*

# 

# ```powershell

# Copy-Item .\\app\\config.example.json .\\app\\config.json

# ```

# 

# Open `app/config.json` and enter the same application password that you configured as `MYSQL\_APP\_PASSWORD` in `.env`.

# 

# Example:

# 

# ```json

# {

# &#x20;   "host": "127.0.0.1",

# &#x20;   "port": 3314,

# &#x20;   "user": "autogallery\_app",

# &#x20;   "password": "YourAppPassword",

# &#x20;   "database": "AutoGalleryDB"

# }

# ```

# 

# The local `config.json` file is excluded from Git.

# 

# \## 6. Install Python dependencies

# 

# From the project root, run:

# 

# ```powershell

# py -m pip install -r .\\app\\requirements.txt

# ```

# 

# \## 7. Run the application

# 

# Run:

# 

# ```powershell

# py .\\app\\main.py

# ```

# 

# The application connects to MySQL and demonstrates database operations, including the customer sales report and database error handling.

# 

# \## Database design

# 

# The database contains five main tables:

# 

# | Table | Description |

# |---|---|

# | Cars | Stores vehicle information |

# | Customers | Stores customer information |

# | Sales | Stores vehicle sales |

# | Extras | Stores additional vehicle equipment |

# | CarExtras | Connects cars with extras |

# 

# \### Database features

# 

# \- Primary keys and foreign keys

# \- NOT NULL constraints

# \- DEFAULT values

# \- CHECK constraints

# \- UNIQUE constraints where required

# \- A view named `v\_CustomerSalesReport`

# \- An index named `idx\_cars\_status\_brand`

# \- SQL queries using filtering, sorting, aggregation, and joins

# \- Python integration with MySQL

# 

# \## Database users and permissions

# 

# The project uses separate database users:

# 

# \- `root`: administrative database access.

# \- `project`: development and database management access.

# \- `autogallery\_app`: application access with SELECT, INSERT, UPDATE, and DELETE permissions on the project database.

# 

# The application user does not receive administrative privileges.

# 

# \## Useful Docker commands

# 

# Check running services:

# 

# ```powershell

# docker compose ps

# ```

# 

# View database logs:

# 

# ```powershell

# docker compose logs mysql

# ```

# 

# Stop the project:

# 

# ```powershell

# docker compose down

# ```

# 

# Start it again:

# 

# ```powershell

# docker compose up -d

# ```

# 

# \*\*Important:\*\* The following command removes the project's Docker volume, including its database data. Use it only when you intentionally want to reset the database:

# 

# ```powershell

# docker compose down -v

# ```

# 

# \## Backup and restore

# 

# Create a database backup while the database is running:

# 

# ```powershell

# docker compose exec -T mysql sh -c 'exec mysqldump -uroot -p"$MYSQL\_ROOT\_PASSWORD" AutoGalleryDB' > backup.sql

# ```

# 

# Restore a backup into an empty database:

# 

# ```powershell

# Get-Content .\\backup.sql -Raw | docker compose exec -T mysql sh -c 'exec mysql -uroot -p"$MYSQL\_ROOT\_PASSWORD" AutoGalleryDB'

# ```

# 

# The restore procedure should be performed on an empty database to avoid conflicts with existing tables and data. Test backup and restore separately before relying on them.

# 

# \## Security notes

# 

# \- Never commit `.env` or `app/config.json`.

# \- Use your own passwords instead of the example values.

# \- Do not expose the MySQL port publicly.

# \- The database port is bound to `127.0.0.1` for local development.

# \- The application uses a separate database account with limited permissions.

# 

# \## License

# 

# This project was created for educational purposes as part of a Database Techniques course.

