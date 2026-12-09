
from flask import Flask, jsonify, request

app = Flask(__name__)

employees = [
    {
        "id": 1,
        "name": "Arjun",
        "role": "DevOps Engineer",
        "department": "Engineering"
    },
    {
        "id": 2,
        "name": "Priya",
        "role": "Python Developer",
        "department": "Engineering"
    }
]


@app.route("/", methods=["GET"])
def home():
    return jsonify({
        "message": "Employee Management API",
        "status": "Running"
    })


@app.route("/health", methods=["GET"])
def health():
    return jsonify({"status": "Healthy"}), 200


# Get all employees
@app.route("/employees", methods=["GET"])
def get_employees():
    return jsonify(employees), 200


# Get employee by ID
@app.route("/employees/<int:employee_id>", methods=["GET"])
def get_employee(employee_id):
    employee = next(
        (emp for emp in employees if emp["id"] == employee_id),
        None
    )

    if employee is None:
        return jsonify({"error": "Employee not found"}), 404

    return jsonify(employee), 200


# Add a new employee
@app.route("/employees", methods=["POST"])
def add_employee():
    data = request.get_json(silent=True)

    if not isinstance(data, dict):
        return jsonify({"error": "JSON request body required"}), 400

    required_fields = ["name", "role", "department"]

    if any(
        not isinstance(data.get(field), str) or not data[field].strip()
        for field in required_fields
    ):
        return jsonify({"error": "Valid name, role and department are required"}), 400

    new_employee = {
        "id": max((emp["id"] for emp in employees), default=0) + 1,
        "name": data["name"].strip(),
        "role": data["role"].strip(),
        "department": data["department"].strip()
    }

    employees.append(new_employee)

    return jsonify(new_employee), 201


# Update employee
@app.route("/employees/<int:employee_id>", methods=["PUT"])
def update_employee(employee_id):
    employee = next(
        (emp for emp in employees if emp["id"] == employee_id),
        None
    )

    if employee is None:
        return jsonify({"error": "Employee not found"}), 404

    data = request.get_json(silent=True)

    if not isinstance(data, dict):
        return jsonify({"error": "JSON request body required"}), 400

    for field in ["name", "role", "department"]:
        if field in data:
            if not isinstance(data[field], str) or not data[field].strip():
                return jsonify({"error": f"Valid {field} is required"}), 400
            employee[field] = data[field].strip()

    return jsonify(employee), 200


# Delete employee
@app.route("/employees/<int:employee_id>", methods=["DELETE"])
def delete_employee(employee_id):
    employee = next(
        (emp for emp in employees if emp["id"] == employee_id),
        None
    )

    if employee is None:
        return jsonify({"error": "Employee not found"}), 404

    employees.remove(employee)

    return jsonify({"message": "Employee deleted successfully"}), 200


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
