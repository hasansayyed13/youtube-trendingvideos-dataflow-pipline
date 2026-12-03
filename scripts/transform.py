import pandas as pd
from log import logger
from sqlalchemy import create_engine
from utils import run_sql
from exceptions import Staging_InsertionError,Staging_Table_Creation_Error

def transform_data():
    logger.info(f"Transforming Started")
    try:
        silver_staging_layer="dml/02_staging_layer.sql"
        run_sql(silver_staging_layer)
        logger.info(f"New Data Loaded Successfully in Staging Layer")
    except Exception as e:
        logger.error("Loading Staging Layer Failed")
        raise Staging_InsertionError("Loading Staging Layer Failed")

    try:
        silver_layer_table="ddl/03_SIlver_layer_schema.sql"
        run_sql(silver_layer_table)
        load_silver_layer="dml/03_load_silver.sql"
        run_sql(load_silver_layer)
        logger.info(f"New Data Loaded Successfully in Staging Layer")
    except Exception as e:
        logger.error("Staging Insertion Failed")
        raise Staging_InsertionError("Staging Insertion Failed")

