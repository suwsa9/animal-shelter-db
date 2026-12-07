const oracledb = require('oracledb');
const loadEnvFile = require('./utils/envUtil');

const envVariables = loadEnvFile('./.env');

// Database configuration setup. Ensure your .env file has the required database credentials.
const dbConfig = {
    user: envVariables.ORACLE_USER,
    password: envVariables.ORACLE_PASS,
    connectString: `${envVariables.ORACLE_HOST}:${envVariables.ORACLE_PORT}/${envVariables.ORACLE_DBNAME}`,
    poolMin: 1,
    poolMax: 3,
    poolIncrement: 1,
    poolTimeout: 60
};

// initialize connection pool
async function initializeConnectionPool() {
    try {
        await oracledb.createPool(dbConfig);
        console.log('Connection pool started');
    } catch (err) {
        console.error('Initialization error: ' + err.message);
    }
}

async function closePoolAndExit() {
    console.log('\nTerminating');
    try {
        await oracledb.getPool().close(10); // 10 seconds grace period for connections to finish
        console.log('Pool closed');
        process.exit(0);
    } catch (err) {
        console.error(err.message);
        process.exit(1);
    }
}

initializeConnectionPool();

process
    .once('SIGTERM', closePoolAndExit)
    .once('SIGINT', closePoolAndExit);


// ----------------------------------------------------------
// Wrapper to manage OracleDB actions, simplifying connection handling.
async function withOracleDB(action) {
    let connection;
    try {
        connection = await oracledb.getConnection(); // Gets a connection from the default pool 
        return await action(connection);
    } catch (err) {
        console.error(err);
        throw err;
    } finally {
        if (connection) {
            try {
                await connection.close();
            } catch (err) {
                console.error(err);
            }
        }
    }
}


// ----------------------------------------------------------
// Core functions for database operations
// Modify these functions, especially the SQL queries, based on your project's requirements and design.
async function testOracleConnection() {
    return await withOracleDB(async (connection) => {
        return true;
    }).catch(() => {
        return false;
    });
}

async function fetchAnimalsFromDb() {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute('SELECT ANIMALID, FOSTERPOSTALCODE, FOSTERADDRESS, FOSTERNAME, SHELTERPOSTALCODE, SHELTERADDRESS, NAME, SPECIES FROM ANIMALS');
        return result.rows;
    }).catch(() => {
        return [];
    });
}

async function fetchStaffFromDb() {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute('SELECT * FROM STAFF');
        return result.rows;
    }).catch(() => {
        return [];
    });
}

async function insertAnimalsTable(id, fosterPostalCode, fosterAddress, fosterName, shelterPostalCode, shelterAddress, name, species) {
    console.log(`APPSERVICE: ${id}, ${fosterPostalCode}, ${fosterAddress}, ${fosterName}, ${shelterPostalCode}, ${shelterAddress}, ${name}, ${species}`);
    return await withOracleDB(async (connection) => {
        const result = await connection.execute(
            `INSERT INTO ANIMALS (ANIMALID, FOSTERPOSTALCODE, FOSTERADDRESS, FOSTERNAME, SHELTERPOSTALCODE, SHELTERADDRESS, NAME, SPECIES) 
                VALUES (:id, :fosterPostalCode, :fosterAddress, :fosterName, :shelterPostalCode, :shelterAddress, :name, :species)`,
            [id, fosterPostalCode, fosterAddress, fosterName, shelterPostalCode, shelterAddress, name, species],
            { autoCommit: true }
        );

        return result.rowsAffected && result.rowsAffected > 0;
    }).catch(() => {
        return false;
    });
}

async function countAnimalsTable() {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute('SELECT Count(*) FROM ANIMALS');
        return result.rows[0][0];
    }).catch(() => {
        return -1;
    });
}

async function deleteAnimals(id) {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute('DELETE FROM ANIMALS WHERE ANIMALID = :id', [id], { autoCommit: true });
        return result.rowsAffected > 0;
    }).catch(() => {
        return -1;
    })
}

async function findPartneredVets(postalCode) {
    const areaCode = postalCode.substring(0, 3) + '%';

    return await withOracleDB(async (connection) => {
        const result = await connection.execute('SELECT * FROM PARTNEREDVET WHERE VETPOSTALCODE LIKE :areaCode', [areaCode]);
        return result.rows;
    }).catch(() => {
        return -1;
    })
}

async function joinAnimalsToVetAppointments() {
    return await withOracleDB(async (connection) => {
        const result = await connection.execute('SELECT * FROM ANIMALS A, VETAPPOINTMENT VA WHERE A.ANIMALID = VA.ANIMALID');
        return result.rows;
    }).catch(() => {
        return -1;
    })
}

// Find Animals that has an adoption application from every adopter
async function getPopularAnimals() {
    return await withOracleDB(async (connection) => {
        // Ugly and long but don't want to install a library to format it - Daniel
        const result = await connection.execute('SELECT A.AnimalID, A.Name FROM Animals A WHERE NOT EXISTS ((SELECT DISTINCT AA1.AdopterPostalCode, AA1.AdopterAddress, AA1.AdopterName FROM AdoptionApplication AA1) MINUS (SELECT DISTINCT AA2.AdopterPostalCode, AA2.AdopterAddress, AA2.AdopterName FROM AdoptionApplication AA2 WHERE A.AnimalID = AA2.AnimalID))');
        return result.rows;
    }).catch(() => {
        return -1;
    })
}

// Returns vets with fewer than the specified number of appointments
async function findAvailableVets(totalAppointments) {
    return await withOracleDB(async (connection) => {
        // Ugly and long but don't want to install a library to format it - Daniel
        const result = await connection.execute('SELECT Name, VetPostalCode, VetAddress, count(AppointmentDate) FROM VETAPPOINTMENT NATURAL JOIN PARTNEREDVET GROUP BY NAME, VETPOSTALCODE, VETADDRESS HAVING count(APPOINTMENTDATE) < :totalAppointments', [totalAppointments]);
        return result.rows;
    }).catch(() => {
        return -1;
    })
}
const animalUpdateColumns = new Set([
    'FOSTERPOSTALCODE', 'FOSTERADDRESS', 'FOSTERNAME',
    'SHELTERPOSTALCODE', 'SHELTERADDRESS', 'NAME', 'SPECIES'
]);

async function updateAnimalTable(animalId, updates) {
    const entries = Object.entries(updates).map(([column, value]) => [column.toUpperCase(), value]);
    if (!entries.length || entries.some(([column]) => !animalUpdateColumns.has(column))) return false;

    const binds = { id: animalId };
    const assignments = entries.map(([column, value], index) => {
        binds[`value${index}`] = value;
        return `${column} = :value${index}`;
    });
    return withOracleDB(async (connection) => {
        const result = await connection.execute(
            `UPDATE ANIMALS SET ${assignments.join(', ')} WHERE ANIMALID = :id`,
            binds,
            { autoCommit: true }
        );
        return result.rowsAffected > 0;
    }).catch(() => false);
}

module.exports = {
    animalUpdateColumns,
    testOracleConnection,
    insertAnimalsTable,
    countAnimalsTable,
    fetchAnimalsFromDb,
    fetchStaffFromDb,
    deleteAnimals,
    findPartneredVets,
    joinAnimalsToVetAppointments,
    getPopularAnimals,
    findAvailableVets,
    updateAnimalTable
};