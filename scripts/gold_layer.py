
def gold_layer_insight():
    from utils import run_sql
    #generate daily region _kpis
    run_sql("gold/01_daily_region_kpis.sql")
    #generate daily video performance
    run_sql("gold/02_video_performance.sql")