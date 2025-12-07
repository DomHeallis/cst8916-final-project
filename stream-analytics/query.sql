WITH AggregatedData AS (
    SELECT
        location,
        System.Timestamp AS windowEndTime,

        AVG(iceThickness) AS avgIceThickness,
        MIN(iceThickness) AS minIceThickness,
        MAX(iceThickness) AS maxIceThickness,

        AVG(surfaceTemperature) AS avgSurfaceTemperature,
        MIN(surfaceTemperature) AS minSurfaceTemperature,
        MAX(surfaceTemperature) AS maxSurfaceTemperature,

        MAX(snowAccumulation) AS maxSnowAccumulation,
        AVG(externalTemperature) AS avgExternalTemperature,

        COUNT(*) AS readingCount,

        CASE
            WHEN AVG(iceThickness) >= 30 AND AVG(surfaceTemperature) <= -2 THEN 'Safe'
            WHEN AVG(iceThickness) >= 25 AND AVG(surfaceTemperature) <= 0 THEN 'Caution'
            ELSE 'Unsafe'
        END AS safetyStatus

    FROM iothubinput

 
    GROUP BY
        location,
        TUMBLINGWINDOW(minute, 5)
)

-- Output to Cosmos DB
SELECT
    CONCAT(location, '-', CAST(windowEndTime AS NVARCHAR(MAX))) AS id,


    location,
    windowEndTime,
    windowEndTime AS timestamp,

    avgIceThickness,
    minIceThickness,
    maxIceThickness,

    avgSurfaceTemperature,
    minSurfaceTemperature,
    maxSurfaceTemperature,

    maxSnowAccumulation,
    avgExternalTemperature,

    readingCount,
    safetyStatus

INTO CosmosOutput
FROM AggregatedData;

-- Output to Blob Storage (historical archive)
SELECT
    *
INTO BlobOutput
FROM AggregatedData;
