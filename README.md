# Online Food Ordering System

## Setup and Run Instructions

### 1. Create the MySQL database

Open MySQL shell or Workbench and run:

```sql
CREATE DATABASE fooddb;
USE fooddb;
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255),
  email VARCHAR(255) UNIQUE,
  password VARCHAR(255)
);
```

### 2. Configure database connection

If your MySQL credentials differ, update `src/controller/db/DBConnection.java`:

```java
con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/fooddb",
    "root",
    "password"
);
```

### 3. Compile the servlets

From the project root:

```powershell
cd "C:\Users\patil\Downloads\2403119\Online-Food-Ordering-Syatem"
javac -cp "C:\Users\patil\Downloads\apache-tomcat-10.1.54-windows-x64\apache-tomcat-10.1.54\lib\servlet-api.jar" -d "WEB-INF\classes" "src\controller\LoginServlet.java" "src\controller\RegisterServlet.java" "src\controller\db\DBConnection.java"
```

### 4. Copy JDBC driver to WEB-INF/lib

```powershell
Copy-Item "lib\mysql-connector-j-9.6.0.jar" -Destination "WEB-INF\lib" -Force
```

### 5. Deploy to Tomcat

Copy the webapp directory into Tomcat's `webapps` folder:

```powershell
$tomcat = "C:\Users\patil\Downloads\apache-tomcat-10.1.54-windows-x64\apache-tomcat-10.1.54"
Remove-Item "$tomcat\webapps\OnlineFoodOrdering" -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Path "$tomcat\webapps\OnlineFoodOrdering" | Out-Null
Copy-Item -Path "*" -Destination "$tomcat\webapps\OnlineFoodOrdering" -Recurse
```

### 6. Start Tomcat

```powershell
$env:JAVA_HOME = "C:\Program Files\Java\jdk-25.0.2"
$env:CATALINA_HOME = "C:\Users\patil\Downloads\apache-tomcat-10.1.54-windows-x64\apache-tomcat-10.1.54"
cd "$env:CATALINA_HOME\bin"
.\startup.bat
```

### 7. Open the app

Visit:

```
http://localhost:8080/OnlineFoodOrdering/
```

### Troubleshooting

- If Tomcat fails, check logs in `C:\Users\patil\Downloads\apache-tomcat-10.1.54-windows-x64\apache-tomcat-10.1.54\logs`
- If login/register fails, verify `fooddb` exists and the `users` table has been created
- If servlet mapping fails, confirm `WEB-INF\web.xml` is present and correct
