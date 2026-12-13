/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure ('bronze.load_bronze') automates the full-refresh 
    ingestion of raw CSV data from local CRM and ERP directories into the six 
    tables of the 'bronze' schema.

Key Features:
    - Idempotent Full Load: Truncates each target table prior to BULK INSERT 
      to prevent duplicate records across repeated runs.
    - Execution Logging: Prints step-by-step progress messages, per-table 
      load durations (in seconds), and total batch execution time.
    - Error Handling: Wraps execution inside a TRY...CATCH block to capture and 
      display SQL error messages, numbers, and states if a load fails.

Usage Example:
    EXEC bronze.load_bronze;
===============================================================================
*/
CREATE OR ALTER PROCEDURE bronze.load_bronze
AS
BEGIN
DECLARE @start_time date,@end_time date,@start_batch date,@end_batch date;
BEGIN TRY
    PRINT '==============================';
    PRINT 'loading bronze layer';
    PRINT '==============================';
    
   
    set @start_batch=getdate();
    set @start_time =getdate();
    PRINT 'Truncating the table crm_cust_info';
    TRUNCATE TABLE bronze.crm_cust_info;

    PRINT '-------------------------------';
    PRINT 'Loading bronze.crm_cust_info';
    PRINT '-------------------------------';
    BULK INSERT bronze.crm_cust_info FROM 'E:\Project\sql-data-warehouse-project\01_datasets\source_crm\cust_info.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);
    set @end_time = GETDATE();
    print 'time duration '+ cast(datediff(second,@start_time,@end_time ) as nvarchar) +'seconds'; 
    --SELECT *
    --FROM   bronze.crm_cust_info;
      set @start_time =getdate();
     PRINT 'Truncating the table crm_prd_info';
    TRUNCATE TABLE bronze.crm_prd_info;

    PRINT '-------------------------------';
    PRINT 'Loading bronze.crm_prd_info';
    PRINT '-------------------------------';
    BULK INSERT bronze.crm_prd_info FROM 'E:\Project\sql-data-warehouse-project\01_datasets\source_crm\prd_info.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);

    set @end_time = GETDATE();
    print 'time duration '+ cast(datediff(second,@start_time,@end_time ) as nvarchar) +'seconds';

       set @start_time =getdate();
    PRINT 'Truncating the table crm_sales_details';
    TRUNCATE TABLE bronze.crm_sales_details;

    PRINT '-------------------------------';
    PRINT 'Loading bronze.crm_sales_details';
    PRINT '-------------------------------';
    BULK INSERT bronze.crm_sales_details FROM 'E:\Project\sql-data-warehouse-project\01_datasets\source_crm\sales_details.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);

    set @end_time= GETDATE();
    print 'time duration '+ cast(datediff(second,@start_time,@end_time ) as nvarchar) +'seconds';


       set @start_time =getdate();
    PRINT 'Truncating the table erp_cust_az12';
    TRUNCATE TABLE bronze.erp_cust_az12;

    PRINT '-------------------------------';
    PRINT 'Loading bronze.erp_cust_az12';
    PRINT '-------------------------------';
    BULK INSERT bronze.erp_cust_az12 FROM 'E:\Project\sql-data-warehouse-project\01_datasets\source_erp\CUST_AZ12.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);

    set @end_time= GETDATE();
    print 'time duration '+ cast(datediff(second,@start_time,@end_time ) as nvarchar) +'seconds';

       set @start_time =getdate();
    PRINT 'Truncating the table erp_loc_a101';
    TRUNCATE TABLE bronze.erp_loc_a101;
    
    PRINT '-------------------------------';
    PRINT 'Loading bronze.erp_loc_a101';
    PRINT '-------------------------------';
    BULK INSERT bronze.erp_loc_a101 FROM 'E:\Project\sql-data-warehouse-project\01_datasets\source_erp\LOC_A101.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK);

    set @end_time =GETDATE();
    print 'time duration '+ cast(datediff(second,@start_time,@end_time ) as nvarchar) +'seconds';

       set @start_time =getdate();
    PRINT 'Truncating the table erp_px_cat_g1v2';
    TRUNCATE TABLE bronze.erp_px_cat_g1v2;

    PRINT '-------------------------------';
    PRINT 'Loading bronze.erp_px_cat_g1v2';
    PRINT '-------------------------------';
    BULK INSERT bronze.erp_px_cat_g1v2 FROM 'E:\Project\sql-data-warehouse-project\01_datasets\source_erp\PX_CAT_G1V2.csv'
        WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', TABLOCK); 

    set @end_time =GETDATE();
    print 'time duration '+ cast(datediff(second,@start_time,@end_time ) as nvarchar) +'seconds';
 --SELECT   *
 --FROM     bronze.crm_sales_details
 --ORDER BY sls_ord_num;
 --SELECT count(sls_ord_num) total_no_of_columns
 --FROM   bronze.crm_sales_details;

 set @end_batch=getdate();
 print 'total time taken for this batch is ' + cast(datediff(second,@start_batch,@end_batch) as nvarchar) + 'seconds';
 END TRY 
 BEGIN CATCH 
 PRINT '----------------------------------';
 PRINT 'ERROR MESSAGE' + ERROR_MESSAGE ();
 PRINT 'ERROR MESSAGE' + CAST(ERROR_NUMBER () AS NVARCHAR);
 PRINT 'ERROR MESSAGE' + CAST(ERROR_STATE () AS NVARCHAR);
 PRINT '-----------------------------------';
 END CATCH
END

