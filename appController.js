const express = require('express');
const appService = require('./appService');

const router = express.Router();

// ----------------------------------------------------------
// API endpoints
// Modify or extend these routes based on your project's needs.
router.get('/check-db-connection', async (req, res) => {
    const isConnect = await appService.testOracleConnection();
    if (isConnect) {
        res.send('connected');
    } else {
        res.send('unable to connect');
    }
});

router.get('/animals-table', async (req, res) => {
    const tableContent = await appService.fetchAnimalsFromDb();
    res.json({ data: tableContent });
});

router.get('/staff-table', async (req, res) => {
    const tableContent = await appService.fetchStaffFromDb();
    res.json({ data: tableContent });
});

router.get('/find-partnered-vets',async (req, res) => {
    const { postalCode } = req.query;
    if (typeof postalCode !== 'string' || !/^[a-z0-9]{3,6}$/i.test(postalCode)) {
        return res.status(400).json({ message: 'A valid postalCode is required.' });
    }
    const tableContent = await appService.findPartneredVets(postalCode.toUpperCase());
    res.json({ data: tableContent });
})

router.get('/find-available-vets', async (req, res) =>{
    const totalAppointments = Number(req.query.totalAppointments);
    if (!Number.isSafeInteger(totalAppointments) || totalAppointments <= 0) {
        return res.status(400).json({ message: 'totalAppointments must be a positive integer.' });
    }
    const tableContent = await appService.findAvailableVets(totalAppointments);
    res.json({ data: tableContent })
})

router.get('/get-animals-and-vet-appointments', async (req, res) => {
    const tableContent = await appService.joinAnimalsToVetAppointments();
    res.json({ data: tableContent });
})

router.get('/get-popular-animals', async (req, res) => {
    const tableContent = await appService.getPopularAnimals();
    res.json({ data: tableContent });
})

router.post("/insert-animals-table", async (req, res) => {
    const { id, fosterPostalCode, fosterAddress, fosterName, shelterPostalCode, shelterAddress, name, species } = req.body || {};
    const animalId = Number(id);
    if (!Number.isSafeInteger(animalId) || animalId <= 0 ||
        ![shelterPostalCode, shelterAddress, species].every((value) => typeof value === 'string' && value.trim())) {
        return res.status(400).json({ success: false });
    }
    const insertResult = await appService.insertAnimalsTable(
        animalId, fosterPostalCode || null, fosterAddress || null, fosterName || null,
        shelterPostalCode, shelterAddress, name || null, species
    );
    if (insertResult) {
        res.json({ success: true });
    } else {
        res.status(500).json({ success: false });
    }
});

router.delete("/delete-animals", async (req, res) => {
    const id = Number(req.body?.id);
    if (!Number.isSafeInteger(id) || id <= 0) return res.status(400).json({ success: false });
    const deleteResult = await appService.deleteAnimals(id);
    if (deleteResult === true) {
        res.json({ success: true });
    } else {
        res.status(500).json({ success: false });
    }
})

router.get('/count-animals-table', async (req, res) => {
    const tableCount = await appService.countAnimalsTable();
    if (tableCount >= 0) {
        res.json({ 
            success: true,  
            count: tableCount
        });
    } else {
        res.status(500).json({ 
            success: false, 
            count: tableCount
        });
    }
});

router.post("/update-animals-table", async (req, res) => {
    const { animalId, updates } = req.body;
    if (!Number.isSafeInteger(Number(animalId)) || Number(animalId) <= 0 || !updates ||
        typeof updates !== 'object' || Array.isArray(updates) || Object.keys(updates).length === 0 ||
        Object.keys(updates).some((column) => !appService.animalUpdateColumns.has(column.toUpperCase()))) {
        return res.status(400).json({
            success: false,
            message: "Invalid request. Please provide an animal ID and updates."
        });
    }

    try {
        const updateResult = await appService.updateAnimalTable(Number(animalId), updates);

        if (updateResult) {
            res.json({ success: true, message: "Animal updated successfully." });
        } else {
            res.status(404).json({ success: false, message: "Animal not found or no changes applied." });
        }
    } catch (error) {
        console.error("Error updating animal:", error);
        res.status(500).json({ success: false, message: "An error occurred while updating the animal." });
    }
});


module.exports = router;