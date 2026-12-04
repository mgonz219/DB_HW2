const express = require("express");
const router = express.Router();
const { getTrace } = require("../services/sqlTrace");

// Retrieve the latest checkout SQL.
router.get("/checkout", (req, res) => {
    const queries = getTrace();

    res.json({
        success: true,
        operation: "checkout",
        count: queries.length,
        queries
    });
});

// Retrieve SQL for a specific purchase.
router.get("/checkout/:purchaseId", (req, res) => {
    const purchaseId = req.params.purchaseId;
    const queries = getTrace(purchaseId);

    if (!queries) {
        return res.status(404).json({
            success: false,
            message: "SQL trace not found"
        });
    }

    res.json({
        success: true,
        purchase_id: purchaseId,
        operation: "checkout",
        count: queries.length,
        queries
    });
});

module.exports = router;