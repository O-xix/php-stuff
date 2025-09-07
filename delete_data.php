<?php
require_once 'config.inc.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $table = $_POST['table'];
    $primaryKeyValues = $_POST['primary_keys'];

    // Prepare the SQL statement for deletion
    $sql = "DELETE FROM $table WHERE ";

    // Build the WHERE clause based on primary key values
    $conditions = [];
    foreach ($primaryKeyValues as $key => $value) {
        if (!empty($value)) {
            $conditions[] = "$key = '" . $conn->real_escape_string($value) . "'";
        }
    }
    $sql .= implode(" AND ", $conditions);

    // Execute the deletion
    if ($conn->query($sql) === TRUE) {
        echo "Record(s) deleted successfully.";
    } else {
        echo "Error deleting record(s): " . $conn->error;
    }
}

$tables = [
    'Accounts' => ['AccountID'],
    'Game' => ['GameID'],
    'PlatformRelease' => ['ReleaseID'],
    'Item' => ['ItemID'],
    'Classes' => ['ClassName'],
    'Characters' => ['AccountID', 'Studio', 'Title', 'CharName'],
    'Inventory' => ['AccountID', 'Studio', 'Title', 'CharName', 'ItemID'],
    // Add other tables and their primary keys as needed
];

?>

<html>
<head>
    <title>Delete Data</title>
    <link rel="stylesheet" href="base.css">
</head>
<body>
<?php require_once 'header.inc.php'; ?>
<div>
    <h2>Delete Data</h2>
    <form method="post">
        <label for="table">Select Table:</label>
        <select name="table" id="table" onchange="updatePrimaryKeys()">
            <option value="">--Select a table--</option>
            <?php foreach ($tables as $tableName => $primaryKeys): ?>
                <option value="<?php echo $tableName; ?>"><?php echo $tableName; ?></option>
            <?php endforeach; ?>
        </select>
        <div id="primaryKeyInputs"></div>
        <input type="submit" value="Delete">
    </form>
</div>

<script>
function updatePrimaryKeys() {
    const tableSelect = document.getElementById('table');
    const primaryKeyInputs = document.getElementById('primaryKeyInputs');
    primaryKeyInputs.innerHTML = '';

    const selectedTable = tableSelect.value;
    const primaryKeys = <?php echo json_encode($tables); ?>;

    if (selectedTable && primaryKeys[selectedTable]) {
        primaryKeys[selectedTable].forEach(key => {
            const inputDiv = document.createElement('div');
            inputDiv.innerHTML = `<label for="${key}">${key}:</label>
                                  <input type="text" name="primary_keys[${key}]" id="${key}">`;
            primaryKeyInputs.appendChild(inputDiv);
        });
    }
}
</script>
</body>
</html>