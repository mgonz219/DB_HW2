let latestTrace = [];
const transactionTraces = new Map();

async function tracedQuery(client, trace, database, sql, parameters = []) {
    const entry = {
        database,
        operation: sql.trim().split(/\s+/)[0].toUpperCase(),
        sql: sql.trim(),
        parameters,
        status: "PENDING"
    };

    trace.push(entry);

    try {
        const result = await client.query(sql, parameters);
        entry.status = "SUCCESS";
        entry.rowCount = result.rowCount;
        return result;
    } catch (error) {
        entry.status = "FAILED";
        entry.error = error.message;
        throw error;
    }
}

function saveTrace(trace, purchaseId = null) {
    latestTrace = trace;

    if (purchaseId !== null) {
        transactionTraces.set(String(purchaseId), trace);
    }
}

function getTrace(purchaseId = null) {
    if (purchaseId === null) {
        return latestTrace;
    }

    return transactionTraces.get(String(purchaseId)) || null;
}

module.exports = {
    tracedQuery,
    saveTrace,
    getTrace
};