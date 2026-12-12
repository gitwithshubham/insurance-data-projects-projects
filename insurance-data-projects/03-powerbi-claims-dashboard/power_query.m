// Power Query (M) for the "Claims" table.
// How to use: Power BI Desktop > Home > Transform data > New Source > Blank Query
//   > Advanced Editor > paste everything below > Done > rename the query to "Claims".
// Change the file path on the Source line to where Claims_Data.xlsx is saved on your PC.
let
    Source = Excel.Workbook(File.Contents("C:\Users\YourName\Documents\insurance-data-projects\03-powerbi-claims-dashboard\Claims_Data.xlsx"), null, true),
    Claims = Source{[Item = "ClaimsTable", Kind = "Table"]}[Data],
    Typed = Table.TransformColumnTypes(
        Claims,
        {
            {"Claim_ID", type text},
            {"Policy_Type", type text},
            {"Region", type text},
            {"Claim_Date", type date},
            {"Claim_Amount", Int64.Type},
            {"Status", type text},
            {"Settlement_Date", type date},
            {"Approved_Amount", Int64.Type}
        }
    ),
    AddSettlementDays = Table.AddColumn(
        Typed,
        "Settlement_Days",
        each if [Settlement_Date] = null then null else Duration.Days([Settlement_Date] - [Claim_Date]),
        Int64.Type
    )
in
    AddSettlementDays
