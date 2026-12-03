import requests
import json
from datetime import date as dt
from log import logger
from config import YOUTUBE_API_KEY,YOUTUBE_URL


def extract(YOUTUBE_URL:str,REGION_CODE:str,MAXIMUM_RESULT:int):
    params = {
        'part': 'snippet,statistics,contentDetails',
        'chart': 'mostPopular',
        'regionCode': REGION_CODE,
        'maxResults': MAXIMUM_RESULT,
        "key": YOUTUBE_API_KEY}

    try:
        response = requests.get(
            YOUTUBE_URL,
            params=params,
            timeout=30)
        data=response.json()
        logger.info(f" STATUS  | {response.status_code}")
        logger.info(f"Total Data Found | {len(data.get('items',[]))}")
        return data
    except requests.exceptions.HTTPError as e:
        logger.error(f" Extraction failed | HTTP status : {e.response.status_code}")
    except requests.exceptions.Timeout as e:
        logger.error(f" Extraction failed | API Request Timeout : {e}")
    except requests.exceptions.RequestException as e:
        logger.error(f" Extraction failed | API Request Failed : {e}")
    except ValueError as e:
        logger.error(f" Extraction failed | Invalid JSON response: {e}")
        raise RuntimeError("Extraction failed")





