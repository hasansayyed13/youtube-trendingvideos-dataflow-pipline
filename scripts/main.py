from extract import extract
from load import load
from transform import transform_data
from config import YOUTUBE_URL,REGION_CODE, MAXIMUM_RESULT
from log import logger
from datetime import datetime
from gold_layer import gold_layer_insight


def run_pipeline():
    try:
        logger.info(f"YOUTUBE PIPLINE STARTED {datetime.now()}")
        url_path=YOUTUBE_URL
        r_code=REGION_CODE
        m_result=MAXIMUM_RESULT
        for r in r_code:
            data = extract(YOUTUBE_URL, r, MAXIMUM_RESULT)
            load(data,r)
            transform_data()
        gold_layer_insight()

    except Exception as e:
        logger.error(f"YOUTUBE PIPLINE-FAILED::{e}")
        raise e



if __name__ == "__main__":
    run_pipeline()