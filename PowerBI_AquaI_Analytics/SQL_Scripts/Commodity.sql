SELECT import.[C_ID]
      ,commodity.[C_COMMODITYNUMBER]
      ,commodity.[C_DESCRIPTION]
      ,commodity.[C_CN8CODE]
      ,commodity.[C_DEFAULTPRODUCTINTRASTATSETTINGS]
      ,commodity.[C_D_RATE]
      ,coalesce(orig.[C_CODE], orig.[C_NAME]) AS [Country of Origin]
      ,coalesce(dest.[C_CODE], dest.[C_NAME]) AS [Country of Destination]
  FROM [Intact_IQ_Walter_Tipper_Ltd].[dbo].[T_PRODUCT_IMPORTDUTYSETTINGS] import
    LEFT JOIN [Intact_IQ_Walter_Tipper_Ltd].[dbo].[T_IS_COMMODITYCODE] commodity
        ON import.[C_COMMODITYCODE] = commodity.[C_ID]
    LEFT JOIN [Intact_IQ_Walter_Tipper_Ltd].[dbo].[T_COUNTRY] orig
        ON import.[C_COUNTRYOFORIGIN] = orig.[C_ID]
    LEFT JOIN [Intact_IQ_Walter_Tipper_Ltd].[dbo].[T_COUNTRY] dest
        ON import.[C_DESTINATIONCOUNTRY] = dest.[C_ID]
  WHERE import.[C_COMMODITYCODE] is not null