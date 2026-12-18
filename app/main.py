
import json
import mysql.connector


def main():
    # Read database configuration
    with open("app/config.json", "r") as file:
        config = json.load(file)

    connection = None

    try:
        # Connect to MySQL
        connection = mysql.connector.connect(**config)

        print("Successfully connected to AutoGalleryDB!")

        # Read customer sales report
        with connection.cursor(dictionary=True) as cursor:
            sql = """
                SELECT *
                FROM v_CustomerSalesReport
            """

            cursor.execute(sql)
            results = cursor.fetchall()

            print("\n--- Customer Sales Report ---")

            for row in results:
                print(row)

        # Test error handling with an invalid customer ID
        try:
            with connection.cursor() as cursor:
                sql = """
                    INSERT INTO Sales (car_id, customer_id, sale_date, sale_price)
                    VALUES (%s, %s, %s, %s)
                """

                values = (1, 99999, "2026-12-12", 100000)

                cursor.execute(sql, values)

            connection.commit()

        except mysql.connector.Error:
            connection.rollback()
            print("\nError test successful!")
            print("The database rejected the invalid sale operation.")

        # Ask if the user wants to add a customer
        choice = input("\nDo you want to add a new customer? (y/n): ")

        if choice.lower() == "y":
            full_name = input("Full name: ")
            phone = input("Phone: ")
            email = input("Email: ")

            try:
                # Parameterized INSERT query
                with connection.cursor() as cursor:
                    sql = """
                        INSERT INTO Customers (full_name, phone, email)
                        VALUES (%s, %s, %s)
                    """

                    values = (full_name, phone, email)

                    cursor.execute(sql, values)
                    new_customer_id = cursor.lastrowid

                connection.commit()

                print("\nCustomer added successfully!")
                print("New customer ID:", new_customer_id)

            except mysql.connector.Error as error:
                connection.rollback()
                print("\nCould not add customer:", error)

        elif choice.lower() == "n":
            print("\nNo new customer added.")

        else:
            print("\nInvalid choice.")

        # Ask if the user wants to update a customer
        choice = input("\nDo you want to update a customer? (y/n): ")

        if choice.lower() == "y":
            try:
                customer_id = int(input("Customer ID to update: "))

                full_name = input("New full name: ")
                phone = input("New phone: ")
                email = input("New email: ")

                # Parameterized UPDATE query
                with connection.cursor() as cursor:
                    sql = """
                        UPDATE Customers
                        SET full_name = %s,
                            phone = %s,
                            email = %s
                        WHERE customer_id = %s
                    """

                    values = (full_name, phone, email, customer_id)

                    cursor.execute(sql, values)
                    affected_rows = cursor.rowcount

                connection.commit()

                if affected_rows > 0:
                    print("\nCustomer updated successfully!")
                else:
                    print("\nNo customer found with that ID.")

            except ValueError:
                print("\nInvalid customer ID. Please enter a number.")

            except mysql.connector.Error as error:
                connection.rollback()
                print("\nCould not update customer:", error)

        elif choice.lower() == "n":
            print("\nNo customer updated.")

        else:
            print("\nInvalid choice.")

        # Ask if the user wants to delete a customer
        choice = input("\nDo you want to delete a customer? (y/n): ")

        if choice.lower() == "y":
            try:
                customer_id = int(input("Customer ID to delete: "))

                confirmation = input(
                    "Are you sure you want to delete this customer? (y/n): "
                )

                if confirmation.lower() == "y":
                    # Parameterized DELETE query
                    with connection.cursor() as cursor:
                        sql = """
                            DELETE FROM Customers
                            WHERE customer_id = %s
                        """

                        cursor.execute(sql, (customer_id,))
                        affected_rows = cursor.rowcount

                    connection.commit()

                    if affected_rows > 0:
                        print("\nCustomer deleted successfully!")
                    else:
                        print("\nNo customer found with that ID.")

                else:
                    print("\nDelete operation cancelled.")

            except ValueError:
                print("\nInvalid customer ID. Please enter a number.")

            except mysql.connector.Error as error:
                connection.rollback()
                print("\nCould not delete customer:", error)
                print("The database may have blocked the operation.")

        elif choice.lower() == "n":
            print("\nNo customer deleted.")

        else:
            print("\nInvalid choice.")

    except mysql.connector.Error as error:
        print("Database error:", error)

    finally:
        if connection is not None and connection.is_connected():
            connection.close()
            print("\nDatabase connection closed.")


if __name__ == "__main__":
    main()
