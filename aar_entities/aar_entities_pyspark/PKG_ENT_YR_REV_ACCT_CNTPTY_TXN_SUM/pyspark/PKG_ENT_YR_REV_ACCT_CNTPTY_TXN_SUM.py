import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables, resolve_dynamic_objects_in_query, fetch_connection_string
from call_procedure import execute_procedure


def read_json(path):
    with open(SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)


def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()


def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName(workflow_name).getOrCreate()
    print("Spark session initialized. Application ID: {}".format(spark.sparkContext.applicationId))
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print("Variables for the workflow {}".format(variables))
    variables_data = read_json(variables_path)

    # Call utility to resolve runtime variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = "{}.json".format(workflow_name)
    print("data_file_path", data_file_path)
    sql_data = read_json(data_file_path)
    print("Steps for the workflow {}".format(list(sql_data.keys())))

    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print("Executing procedure: {}".format(value))
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary), SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print("Insert Query {}".format(insert_sql))
                spark.sql(insert_sql)
    except Exception as Error:
        print("Exception while running the pyspark job {}".format(Error))
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()


if __name__ == "__main__":
    variables = [
        'REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD',
        'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD',
        'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
        'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
        'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD'
    ]
    workflow_name = 'PKG_ENT_YR_REV_ACCT_CNTPTY_TXN_SUM'
    cli_args = eval(sys.argv[1])
    print("{} started with arguments: {}".format(workflow_name, cli_args))
    main(cli_args)
    print("{} finished.".format(workflow_name))
