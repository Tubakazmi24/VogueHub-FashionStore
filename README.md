# VogueHub 🛍️

VogueHub is an elegant, premium, and fully featured Java Servlet & JSP-based e-commerce web application designed for fashion retailing. It features interactive shopping experiences, user profiles, a dynamic shopping cart, a wishlist system, and live order tracking.

---

## 🚀 Key Features

*   **User Account & Security**: 
    *   Sign Up / Registration (`src/main/webapp/register.jsp`)
    *   Secure Login / Logout (`src/main/webapp/login.jsp` / `LogoutServlet.java`)
    *   User Profile Management (`src/main/webapp/profile.jsp`)
    *   Forgot & Reset Password workflow (`forgot-password.jsp` / `reset-password.jsp`)
*   **Product Catalog**:
    *   Dynamic homepage displaying featured items, curated categories, and custom filtering (`index.jsp`)
    *   Detailed product view pages featuring descriptions, inventory status, and imagery (`product-details.jsp`)
*   **Wishlist & Shopping Cart**:
    *   Personalized wishlist to save favorite items (`wishlist.jsp`)
    *   Fully editable shopping cart to modify quantities and manage items (`cart.jsp`)
*   **Checkout & Order Management**:
    *   Comprehensive checkout flow with shipping and payment verification (`checkout.jsp`)
    *   Order placement confirmation and status updates (`order-success.jsp`)
    *   Customer order history portal (`my-orders.jsp`)
*   **System Utilities**:
    *   Connection Test dashboard (`test-connection.jsp`)
    *   Data Restore / Reset controller (`restore-data.jsp`)

---

## 🛠️ Technology Stack

*   **Backend**: Java 11, Jakarta Servlet API 6.0 (Tomcat 11 native spec), JDBC (Java Database Connectivity)
*   **Frontend**: JSP (Jakarta Server Pages), Vanilla HTML5, CSS3, JavaScript
*   **Database**: MySQL 8.0
*   **Dependency Management & Build**: Apache Maven
*   **Application Server**: Apache Tomcat 11.x

---

## 📂 Project Structure

```text
├── .github/                 # Github action workflows & upgrade scripts
├── src/
│   └── main/
│       ├── java/
│       │   └── com/ecommerce/
│       │       ├── dao/     # Data Access Objects (User, Product, Order)
│       │       ├── model/   # Entity classes
│       │       ├── servlet/ # Web controllers handling HTTP requests
│       │       └── util/    # DB helpers, Seed data runners
│       ├── resources/
│       │   ├── schema.sql   # Database tables setup schema
│       │   └── sample_data.sql # Mock products & users dataset
│       └── webapp/
│           ├── css/         # Styling assets
│           ├── images/      # Product images
│           ├── js/          # Client-side validation & animations
│           └── WEB-INF/     # Deployment descriptor (web.xml)
├── pom.xml                  # Maven Configuration profile
└── .gitignore               # Root exclusions config
```

---

## ⚙️ Setup & Installation

### 1. Prerequisites
Ensure you have the following installed locally:
*   [Java SE Development Kit (JDK) 11](https://oracle.com)
*   [Apache Maven 3.6+](https://apache.org)
*   [MySQL Community Server 8.0+](https://mysql.com)

### 2. Database Configuration
1.  Launch your MySQL CLI or workbench.
2.  Create the e-commerce database:
    ```sql
    CREATE DATABASE ecommerce_db;
    ```
3.  Execute the tables schema script located at `src/main/resources/schema.sql` to initialize tables:
    ```sql
    USE ecommerce_db;
    SOURCE src/main/resources/schema.sql;
    ```
4.  Optionally seed mock data:
    ```sql
    SOURCE src/main/resources/sample_data.sql;
    ```
5.  Open `DBConnection.java` (`src/main/java/com/ecommerce/util/DBConnection.java`) and verify/update your credentials:
    ```java
    private static final String URL = "jdbc:mysql://localhost:3306/ecommerce_db?useSSL=false&allowPublicKeyRetrieval=true";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "your_mysql_password";
    ```

### 3. Run Locally with Apache Tomcat
This project runs inside your IDE environment using an Apache Tomcat application server container.

1. Ensure your IDE's Tomcat Server container extension is active.
2. Open your environment **Servers panel**, locate **Tomcat 11.x**.
3. Right-click the server entry and select **Start** or **Publish**.
4. Once initialized, navigate to your local entry endpoint:
   👉 **[http://localhost:8080/ecommerce-app/home](http://localhost:8080/ecommerce-app/home)**

---

## 🧪 Database & Connectivity Verification
*   **Test Database Connection**: Visit `http://localhost:8080/ecommerce-app/test-connection.jsp` to verify connection validity.
*   **Reset/Restore Database**: Visit `http://localhost:8080/ecommerce-app/restore-data.jsp` to automatically wipe and reseed the DB.
