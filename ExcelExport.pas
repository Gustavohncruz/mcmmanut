unit ExcelExport;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, ComCtrls, DB, IniFiles, Buttons, dbgrids, ADODB, ADOX_TLB;


type TScrollEvents = class
    BeforeScroll_Event: TDataSetNotifyEvent;
    AfterScroll_Event: TDataSetNotifyEvent;
    AutoCalcFields_Property: Boolean;
  end;

procedure DisableDependencies(DataSet: TDataSet; var ScrollEvents: TScrollEvents);
procedure EnableDependencies(DataSet: TDataSet; ScrollEvents: TScrollEvents);
procedure DBGridToExcelADO(DBGrid: TDBGrid; FileName: string; SheetName: string); overload;
procedure DBGridToExcelADO(Dados: TDataset; FileName: string; SheetName: string); overload;
function RetiraPonto(Valor: string): string;

implementation

procedure DisableDependencies(DataSet: TDataSet; var ScrollEvents: TScrollEvents);
begin
  with DataSet do
  begin
    DisableControls;
    ScrollEvents := TScrollEvents.Create();
    with ScrollEvents do
    begin
      BeforeScroll_Event := BeforeScroll;
      AfterScroll_Event := AfterScroll;
      AutoCalcFields_Property := AutoCalcFields;
      BeforeScroll := nil;
      AfterScroll := nil;
      AutoCalcFields := False;
    end;
  end;
end;

procedure EnableDependencies(DataSet: TDataSet; ScrollEvents: TScrollEvents);
begin
  with DataSet do
  begin
    EnableControls;
    with ScrollEvents do
    begin
      BeforeScroll := BeforeScroll_Event;
      AfterScroll := AfterScroll_Event;
      AutoCalcFields := AutoCalcFields_Property;
    end;
  end;
end;

function RetiraPonto(Valor: string): string;
var
  i: integer;
begin
  result := '';
  for i := 1 to length(Valor) do
  begin
    if Valor[i] <> '.' then
      Result := Result + Valor[i];
  end;
end;

//This is the procedure which make the work:

procedure DBGridToExcelADO(DBGrid: TDBGrid; FileName: string; SheetName: string);
var
  cat: _Catalog;
  tbl: _Table;
  col: _Column;
  i, j: integer;
  ADOConnection: TADOConnection;
  ADOQuery: TADOQuery;
  ScrollEvents: TScrollEvents;
  SavePlace: TBookmark;
  DS: string;
  Aux, Aux1: string;
begin
  //
  //WorkBook creation (database)
  cat := CoCatalog.Create;
  DS := 'Provider=Microsoft.Jet.OLEDB.4.0; Data Source=' + FileName + ';Extended Properties=Excel 8.0';
  cat.Set_ActiveConnection(Variant(DS));
  //WorkSheet creation (table)
  tbl := CoTable.Create;
  tbl.Set_Name(SheetName);
  //Columns creation (fields)
  DBGrid.DataSource.DataSet.First;
  with DBGrid.Columns do
  begin
    for i := 0 to Count - 1 do
      if DBGrid.Columns.Items[i].Visible then
      begin
        col := nil;
        col := CoColumn.Create;

        with col do
        begin
          Set_Name(DBGrid.Columns.Items[i].Title.Caption);
          if DBGrid.Columns.Items[i].Field.DataType = ftDateTime then
          begin
            Set_Type_(adDate);
            tbl.Columns.Append(col, adDate, DBGrid.Columns[i].Width);
          end
          else if (DBGrid.Columns.Items[i].Field.DataType = ftFloat) then
          begin
            Set_Type_(adDouble);
            tbl.Columns.Append(col, adVarWChar, DBGrid.Columns[i].Width);
          end
          else if (DBGrid.Columns.Items[i].Field.DataType = ftFloat) then
          begin
            Set_Type_(adDouble);
            tbl.Columns.Append(col, adDouble, 4);
          end
          else if (DBGrid.Columns.Items[i].Field.DataType = ftInteger)
            then
          begin
            Set_Type_(adInteger);
            tbl.Columns.Append(col, adVarWChar, DBGrid.Columns[i].Width);
          end
          else
          begin
            Set_Type_(adWChar);
            tbl.Columns.Append(col, adVarWChar, DBGrid.Columns[i].Width);
          end;
        end;
      end;
  end;
  cat.Tables.Append(tbl);

  col := nil;
  tbl := nil;
  cat := nil;

  //exporting
  ADOConnection := TADOConnection.Create(nil);
  ADOConnection.LoginPrompt := False;
  ADOConnection.ConnectionString := 'Provider=Microsoft.Jet.OLEDB.4.0; Data Source=' + FileName + ';Extended Properties=Excel 8.0';
  ADOQuery := TADOQuery.Create(nil);
  ADOQuery.Connection := ADOConnection;
  ADOQuery.SQL.Text := 'Select * from [' + SheetName + '$]';
  ADOQuery.Open;


  DisableDependencies(DBGrid.DataSource.DataSet, ScrollEvents);
  SavePlace := DBGrid.DataSource.DataSet.GetBookmark;
  try
    with DBGrid.DataSource.DataSet do
    begin
      First;
      while not Eof do
      begin
        ADOQuery.Append;
        with DBGrid.Columns do
        begin
          ADOQuery.Edit;
          for i := 0 to Count - 1 do
            if Items[i].Visible then
            begin
              if (UpperCase(DBGRID.Columns.Items[i].Field.FieldName) = 'AREA') then
                ADOQuery.FieldByName(Items[i].Title.Caption).AsFloat := DBGRID.Columns.Items[i].Field.AsFloat
              else if DBGrid.Columns.Items[i].Field.DataType = ftDateTime then
                ADOQuery.FieldByName(Items[i].Title.Caption).AsDateTime := FieldByName(Items[i].FieldName).AsDateTime
              else if DBGrid.Columns.Items[i].Field.DataType = ftFloat then
              begin
                Aux := '';
                Aux1 := FieldByName(Items[i].FieldName).Text;
                for j := 1 to Length(Aux1) do
                begin
                  if ((Aux1[j] = '.') or (Aux1[j] = '%') or (Aux1[j] = ' ')) then
                    continue;
                  Aux := Aux + Aux1[j];
                end;
                try
                  ADOQuery.FieldByName(Items[i].Title.Caption).AsFloat := StrToFloat(Aux)
                except

                end;                                                    
              end
              else if (DBGrid.Columns.Items[i].Field.DataType = ftFloat) then
              begin
                ADOQuery.FieldByName(Items[i].Title.Caption).AsFloat := FieldByName(Items[i].FieldName).AsFloat / 86400;
              end
              else if (DBGrid.Columns.Items[i].Field.DataType = ftInteger)
                then
                ADOQuery.FieldByName(Items[i].Title.Caption).AsInteger := FieldByName(Items[i].FieldName).AsInteger
              else
                ADOQuery.FieldByName(Items[i].Title.Caption).AsString := FieldByName(Items[i].FieldName).Text;
            end;
          ADOQuery.Post;
        end;
        Next;
      end;
    end;

  finally
    DBGrid.DataSource.DataSet.GotoBookmark(SavePlace);
    DBGrid.DataSource.DataSet.FreeBookmark(SavePlace);
    EnableDependencies(DBGrid.DataSource.DataSet, ScrollEvents);

    ADOQuery.Close;
    ADOConnection.Close;

    ADOQuery.Free;
    ADOConnection.Free;

  end;

end;

procedure DBGridToExcelADO(Dados: TDataSet; FileName: string; SheetName: string);
var
  cat: _Catalog;
  tbl: _Table;
  col: _Column;
  i: integer;
  ADOConnection: TADOConnection;
  ADOQuery: TADOQuery;
  ScrollEvents: TScrollEvents;
  SavePlace: TBookmark;
  DS: string;
begin
  //
  //WorkBook creation (database)
  cat := CoCatalog.Create;
  DS := 'Provider=Microsoft.Jet.OLEDB.4.0; Data Source=' + FileName + ';Extended Properties=Excel 8.0';
  cat.Set_ActiveConnection(Variant(DS));
  //WorkSheet creation (table)
  tbl := CoTable.Create;
  tbl.Set_Name(SheetName);
  Dados.First;
  for i := 0 to Dados.Fields.Count - 1 do
    if Dados.fields[i].Visible then
    begin
      col := nil;
      col := CoColumn.Create;

      with col do
      begin
        Set_Name(dados.Fields[i].DisplayName);

        Set_Name(dados.Fields[i].DisplayName);
        if Dados.Fields[i].DataType = ftDateTime then
        begin
          Set_Type_(adDate);
          tbl.Columns.Append(col, adDate, Dados.Fields[i].Size);
        end
        else if (Dados.Fields[i].DataType = ftFloat) then
        begin
          Set_Type_(adDouble);
          tbl.Columns.Append(col, adDouble, 4);
        end
        else if (Dados.Fields[i].DataType = ftInteger)
          then
        begin
          Set_Type_(adInteger);
          tbl.Columns.Append(col, adVarWChar, Dados.Fields[i].Size);
        end
        else
        begin
          Set_Type_(adWChar);
          tbl.Columns.Append(col, adVarWChar, Dados.Fields[i].Size);
        end;
      end;
    end;
  cat.Tables.Append(tbl);

  col := nil;
  tbl := nil;
  cat := nil;

  //exporting
  ADOConnection := TADOConnection.Create(nil);
  ADOConnection.LoginPrompt := False;
  ADOConnection.ConnectionString := 'Provider=Microsoft.Jet.OLEDB.4.0; Data Source=' + FileName + ';Extended Properties=Excel 8.0';
  ADOQuery := TADOQuery.Create(nil);
  ADOQuery.Connection := ADOConnection;
  ADOQuery.SQL.Text := 'Select * from [' + SheetName + '$]';
  ADOQuery.Open;


  DisableDependencies(dados, ScrollEvents);
  SavePlace := Dados.GetBookmark;
  try
    with dados do
    begin
      dados.First;
      while not Dados.Eof do
      begin
        ADOQuery.Append;
        ADOQuery.Edit;
        for i := 0 to Dados.Fields.Count - 1 do
          if Dados.Fields[i].Visible then
          begin
            if Dados.Fields[i].DataType = ftDateTime then
              ADOQuery.FieldByName(dados.Fields[i].DisplayName).AsDateTime := Dados.Fields[i].AsDateTime
            else if (Dados.Fields[i].DataType = ftFloat) then
            begin
              ADOQuery.FieldByName(dados.Fields[i].DisplayName).AsFloat := Dados.Fields[i].AsFloat;
            end
            else if (Dados.Fields[i].DataType = ftInteger)
              then
              ADOQuery.FieldByName(dados.Fields[i].DisplayName).AsInteger := dados.Fields[i].AsInteger
            else
              ADOQuery.FieldByName(dados.Fields[i].DisplayName).AsString := Dados.Fields[i].AsString;
          end;
        ADOQuery.Post;
        //end;
        Dados.Next;
      end;
    end;

  finally
    Dados.GotoBookmark(SavePlace);
    Dados.FreeBookmark(SavePlace);
    EnableDependencies(Dados, ScrollEvents);

    ADOQuery.Close;
    ADOConnection.Close;

    ADOQuery.Free;
    ADOConnection.Free;

  end;

end;


end.

