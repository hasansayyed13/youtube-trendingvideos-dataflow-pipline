from log import logger
import json
from connectors.postgres import engine
from utils import run_sql
from sqlalchemy.exc import SQLAlchemyError
from exceptions import SchemaCreationError,Bronze_InsertionError



def load(response_data,region_code):
    logger.info(f"Loading Started")
    try:
        schema_sql="ddl/01_create_schemas.sql"
        run_sql(schema_sql)
    except SQLAlchemyError as e:
        logger.error(f"Schema Creation Failed ")
        raise SchemaCreationError("Schema Creation Failed") from e

    try:
        schema_sql="ddl/02_Bronze_layer.sql"
        run_sql(schema_sql)
    except SQLAlchemyError as e:
        logger.error(f"Bronze Table Creation Failed ")
    try:
        if isinstance(response_data, (dict, list)):
            data=json.dumps(response_data)
        elif isinstance(response_data, str):
            json.loads(response_data)
            data=response_data
        else:
            logger.error(f"Response Data Type {type(response_data)}")
            raise TypeError ("Invalid response tdata type")

        insert_bronze_layer="dml/01_load_bronze.sql"
        run_sql(insert_bronze_layer,
                {"payload":data,
                 "region_code":region_code,
                 "total_count":len(response_data.get('items', []))})
        logger.info(f"Inserted Into Bronze Layer")

    except SQLAlchemyError as e:
        logger.error(f"Schema Creation Failed ")
        raise Bronze_InsertionError("Bronze Insertion Failed") from e
    return response_data


