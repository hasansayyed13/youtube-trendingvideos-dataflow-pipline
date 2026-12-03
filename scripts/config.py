import os
from dotenv import load_dotenv
load_dotenv()

YOUTUBE_API_KEY= os.getenv("YOUTUBE_API_KEY")
YOUTUBE_URL= os.getenv("URL")
POSTGRES_DB_URL=os.getenv("POSTGRES_DB_URL")

REGION_CODE=["IN","US","ID","BR",'MX']
MAXIMUM_RESULT=100
RAW_FILE_PATH=fr"..\raw_data\raw_trending_{REGION_CODE}"
CLEAN_FILE_PATH=fr"..\clean_data\raw_trending_{REGION_CODE}"
