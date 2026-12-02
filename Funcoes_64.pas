
//
// 21/10/2016 - Vanderlei - Criar
unit Funcoes_64;

interface

uses SysUtils, System.Hash, Classes, Windows, IdTCPConnection, IdTCPClient, SvcMgr,
  LbClass, LbCipher, Constantes, idGlobal, DateUtils, Variants, Data.DB,
  DBClient, Data.SqlExpr, SimpleDS, System.Inifiles, XmlDoc, XMLIntf, Forms,
  IdContext, AdoDb, ActiveX, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef,
  FireDAC.VCLUI.Wait, FireDAC.Comp.Client, FireDAC.DApt, ComObj, DbGrids,
  comctrls, Util, IdSSLOpenSSL, IdExplicitTLSClientServerBase, DbCtrls,
  Mask, stdCtrls, Graphics, MConnect, SConnect, TlHelp32, IdHashSHA,
  Redis.Client, Redis.Commons, Redis.NetLib.INDY, REdis.Values,
  System.JSON, uRESTObjects, System.Character,
  REST.Utils,
  REST.Types,
  REST.Client,
  REST.Response.Adapter,
  REST.Authenticator.Simple,
  REST.Authenticator.Basic,
  REST.Authenticator.OAuth, IPPeerClient, Data.Bind.Components;

function GetStrNumber(const S: string): string;
function RetornaHoraGMTMinutos(ClientMode: Boolean = True): TDateTime; overload;
procedure InsereErroLog(FunctionLabel: string; Msg: string; GeraEvento: Boolean = False; TipoEvento: Integer = EVENTLOG_ERROR_TYPE);
function RetornaHoraGMT(ClientMode: Boolean = True): TDateTime;
function RetornaHoraGMTSegundos(ClientMode: Boolean = True): TDateTime;
procedure ExportaTexto(Dados: TDbGrid; NomeArquivo: string; TipoExportacao: Integer); overload;

procedure DbGridToCSV(Dados: TDbGrid; NomeArquivo: string; TipoExportacao: Integer; UseFieldDisplayLabel : Boolean = False; ProgressBar : TProgressBar = nil); overload;

procedure DataSetToCSV(Dados: TDataSet; NomeArquivo: string; TipoExportacao: Integer; UseFieldDisplayLabel : Boolean = False; ProgressBar : TProgressBar = nil); overload;
function GuidCreate: string;
function DateTimeToUTC(DateTime: TDateTime): int64;

implementation

function DateTimeToUTC(DateTime: TDateTime): int64;
var
  tzi: TTimeZoneInformation;
begin
  Result := DateTimeToUnix(DateTime);
  GetTimeZoneInformation(tzi);
  Result := Result + tzi.Bias * 60;
end;

function GuidCreate: string;
var
  ID: TGUID;
begin
  Result := '';
  if CoCreateGuid(ID) = S_OK then
     Result := GUIDToString(ID);
  Result := Copy(Result,2,length(Result)-2);
end;

procedure DbGridToCSV(Dados: TDbGrid; NomeArquivo: string; TipoExportacao: Integer; UseFieldDisplayLabel : Boolean; ProgressBar : TProgressBar);
var
  Arquivo: TextFile;
  Aux, Aux1, Aux2: string;
  i, j: Integer;
  Registro: Integer;
begin
  Registro := Dados.DataSource.DataSet.RecNo;
  try
    if ProgressBar <> nil then
    begin
    end;

    Dados.DataSource.DataSet.DisableControls;
    AssignFile(Arquivo, NomeArquivo);
    Rewrite(Arquivo);
    Aux := '';
    Dados.DataSource.DataSet.First;

    if TipoExportacao = 1 then
    begin
      for i := 0 to Dados.Columns.Count - 1 do
      begin
        if not Dados.Columns[i].Visible then
          Continue;
        if UseFieldDisplayLabel then
        begin
          Aux := Aux + Dados.DataSource.Dataset.Fields.FieldByName(Dados.Columns[i].FieldName).DisplayLabel + ';'
        end
        else
        begin
          Aux := Aux + Dados.Columns[i].DisplayName + ';'
        end;
      end;
      Writeln(Arquivo, Aux);
    end;
    Aux := '';

    while not Dados.DataSource.DataSet.Eof do
    begin
      for i := 0 to Dados.Columns.Count - 1 do
      begin
        if not Dados.Columns[i].Visible then
          Continue;

        if Dados.Columns[i].Field.DataType = ftFloat then
        begin
          //Aux1 := FloatToStrF(Trunc(Dados.Columns[i].Field.AsFloat * 100) / 100, ffFixed, 20, 2);

          Aux1 := FloatToStr(Dados.Columns[i].Field.AsFloat);

          if TipoExportacao = 0 then
          begin
            for j := 0 to 19 - Length(Aux1) do
              Aux := Aux + ' ';
            Aux := Aux + Aux1;
          end
          else
          begin
            Aux1 := Trim(Aux1);
            Aux2 := '';
            for j := 1 to length(trim(Aux1)) do
              if Aux1[j] <> ';' then
                Aux2 := Aux2 + Aux1[j];
            Aux := Aux + Aux2 + ';';
          end;
        end
        else
          if (Dados.Columns[i].Field.DataType = ftDateTime) then
            Aux := Aux + FormatDateTime('DD/MM/YYYY hh:nn:ss ', Dados.Columns[i].Field.AsDateTime)
          else
          begin
            if TipoExportacao = 0 then
            begin
              Aux := Aux + Dados.Columns[i].Field.AsString;
              for j := Length(Dados.Columns[i].Field.Asstring) to Dados.Columns[i].Field.size do
              begin
                Aux := Aux + ' '
              end;
            end
            else
            begin
              Aux1 := Dados.Columns[i].Field.AsString;

              Aux1 := Trim(Aux1);
              Aux2 := '';
              for j := 1 to length(trim(Aux1)) do
                if Aux1[j] <> ';' then
                  Aux2 := Aux2 + Aux1[j];
              Aux := Aux + Aux2 + ';';
            end;
          end;
        Aux1 := '';
      end;
      Writeln(Arquivo, Aux);
      Aux := '';

      Dados.DataSource.DataSet.Next;
    end;
    CloseFile(Arquivo);
  finally
    if Registro <= Dados.DataSource.DataSet.RecordCount then
      Dados.DataSource.DataSet.RecNo := Registro;
    Dados.DataSource.DataSet.EnableControls;
  end;
end;

procedure DataSetToCSV(Dados: TDataSet; NomeArquivo: string; TipoExportacao: Integer; UseFieldDisplayLabel : Boolean; ProgressBar : TProgressBar);
var
  Arquivo: TextFile;
  Aux, Aux1, Aux2: string;
  i, j: Integer;
  Registro: Integer;
begin
  try
    AssignFile(Arquivo, NomeArquivo);
    Rewrite(Arquivo);
    Aux := '';
    Dados.First;

    if TipoExportacao = 1 then
    begin
      for i := 0 to Dados.Fields.Count - 1 do
      begin
        if not Dados.Fields[i].Visible then
          Continue;
        if UseFieldDisplayLabel then
        begin
          Aux := Aux + Dados.Fields.FieldByName(Dados.Fields[i].FieldName).DisplayLabel + ';'
        end
        else
        begin
          Aux := Aux + Dados.Fields[i].DisplayName + ';'
        end;
      end;
      Writeln(Arquivo, Aux);
    end;
    Aux := '';

    while not Dados.Eof do
    begin
      for i := 0 to Dados.Fields.Count - 1 do
      begin
        if not Dados.Fields[i].Visible then
          Continue;

        if Dados.Fields[i].DataType = ftFloat then
        begin
          //Aux1 := FloatToStrF(Trunc(Dados.Fields[i].AsFloat * 100) / 100, ffFixed, 20, 2);
          Aux1 := FloatToStr( Dados.Fields[i].AsFloat );
          if TipoExportacao = 0 then
          begin
            for j := 0 to 19 - Length(Aux1) do
              Aux := Aux + ' ';
            Aux := Aux + Aux1;
          end
          else
          begin
            Aux1 := Trim(Aux1);
            Aux2 := '';
            for j := 1 to length(trim(Aux1)) do
              if Aux1[j] <> ';' then
                Aux2 := Aux2 + Aux1[j];
            Aux := Aux + Aux2 + ';';
          end;
        end
        else
          if (Dados.Fields[i].DataType = ftDateTime) then
            Aux := Aux + FormatDateTime('DD/MM/YYYY hh:nn:ss ', Dados.Fields[i].AsDateTime)
          else
          begin
            if TipoExportacao = 0 then
            begin
              Aux := Aux + Dados.Fields[i].AsString;
              for j := Length(Dados.Fields[i].Asstring) to Dados.Fields[i].size do
              begin
                Aux := Aux + ' '
              end;
            end
            else
            begin
              Aux1 := Dados.Fields[i].AsString;

              Aux1 := Trim(Aux1);
              Aux2 := '';
              for j := 1 to length(trim(Aux1)) do
                if Aux1[j] <> ';' then
                  Aux2 := Aux2 + Aux1[j];
              Aux := Aux + Aux2 + ';';
            end;
          end;
        Aux1 := '';
      end;
      Writeln(Arquivo, Aux);
      Aux := '';

      Dados.Next;
    end;
    CloseFile(Arquivo);
  finally
  end;
end;

procedure ExportaTexto(Dados: TDbGrid; NomeArquivo: string; TipoExportacao: Integer);
var
  Arquivo: TextFile;
  Aux, Aux1, Aux2: string;
  i, j: Integer;
  Registro: Integer;
begin
  Registro := Dados.DataSource.DataSet.RecNo;
  try
    Dados.DataSource.DataSet.DisableControls;
    AssignFile(Arquivo, NomeArquivo);
    Rewrite(Arquivo);
    Aux := '';
    Dados.DataSource.DataSet.First;

    if TipoExportacao = 1 then
    begin
      for i := 0 to Dados.Columns.Count - 1 do
      begin
        if not Dados.Columns[i].Visible then
          Continue;
        Aux := Aux + Dados.Columns[i].DisplayName + ';'
      end;
      Writeln(Arquivo, Aux);
    end;
    Aux := '';

    while not Dados.DataSource.DataSet.Eof do
    begin
      for i := 0 to Dados.Columns.Count - 1 do
      begin
        if not Dados.Columns[i].Visible then
          Continue;

        if Dados.Columns[i].Field.DataType = ftFloat then
        begin
          Aux1 := FloatToStrF(Trunc(Dados.Columns[i].Field.AsFloat * 100) / 100, ffFixed, 20, 2);
          if TipoExportacao = 0 then
          begin
            for j := 0 to 19 - Length(Aux1) do
              Aux := Aux + ' ';
            Aux := Aux + Aux1;
          end
          else
          begin
            Aux1 := Trim(Aux1);
            Aux2 := '';
            for j := 1 to length(trim(Aux1)) do
              if Aux1[j] <> ';' then
                Aux2 := Aux2 + Aux1[j];
            Aux := Aux + Aux2 + ';';
          end;
        end
        else
          if (Dados.Columns[i].Field.DataType = ftDateTime) then
            Aux := Aux + FormatDateTime('DD/MM/YYYY hh:nn:ss ', Dados.Columns[i].Field.AsDateTime)
          else
          begin
            if TipoExportacao = 0 then
            begin
              Aux := Aux + Dados.Columns[i].Field.AsString;
              for j := Length(Dados.Columns[i].Field.Asstring) to Dados.Columns[i].Field.size do
              begin
                Aux := Aux + ' '
              end;
            end
            else
            begin
              Aux1 := Dados.Columns[i].Field.AsString;

              Aux1 := Trim(Aux1);
              Aux2 := '';
              for j := 1 to length(trim(Aux1)) do
                if Aux1[j] <> ';' then
                  Aux2 := Aux2 + Aux1[j];
              Aux := Aux + Aux2 + ';';
            end;
          end;
        Aux1 := '';
      end;
      Writeln(Arquivo, Aux);
      Aux := '';

      Dados.DataSource.DataSet.Next;
    end;
    CloseFile(Arquivo);
  finally
    if Registro <= Dados.DataSource.DataSet.RecordCount then
      Dados.DataSource.DataSet.RecNo := Registro;
    Dados.DataSource.DataSet.EnableControls;
  end;
end;

function RetornaHoraGMT(ClientMode: Boolean = True): TDateTime;
var
  Aux: TDateTime;
  GMT: TSystemTime;
begin
  GetSystemTime(GMT);
  Aux := EncodeDate(GMT.wYear, GMT.wMonth, GMT.wDay) +
    EncodeTime(GMT.wHour, GMT.wMinute, 0, 0);
  Result := Aux;
end;

function RetornaHoraGMTSegundos(ClientMode: Boolean = True): TDateTime;
var
  Aux: TDateTime;
  GMT: TSystemTime;
begin
  GetSystemTime(GMT);
  Aux := EncodeDate(GMT.wYear, GMT.wMonth, GMT.wDay) +
    EncodeTime(GMT.wHour, GMT.wMinute, GMT.wSecond, 0);
  Result := Aux;
end;

function GetStrNumber(const S: string): string;
var
  vText : PChar;
begin
  vText := PChar(S);
  Result := '';

  while (vText^ <> #0) do
  begin
    {$IFDEF UNICODE}
    if CharInSet(vText^, ['0'..'9']) then
    {$ELSE}
    if vText^ in ['0'..'9'] then
    {$ENDIF}
      Result := Result + vText^;

    Inc(vText);
  end;
end;

function RetornaHoraGMTMinutos(ClientMode: Boolean = True): TDateTime;
var
  GMT: TSystemTime;
  Aux: TDateTime;
begin
  {$IFNDEF FUNCTIONCLIENT}
  Result := now;
  {$ENDIF}
  if ClientMode then
    {$IFDEF FUNCTIONCLIENT}
    //Result := StrToDateTime(ClassePrincipal.RetornaDataHora)
    Result := now
    {$ENDIF}
  else
  begin
    GetSystemTime(GMT);
    Aux := EncodeDate(GMT.wYear, GMT.wMonth, GMT.wDay) +
      EncodeTime(GMT.wHour, GMT.wMinute, 0, 0);
    Result := Aux;
  end;
end;

procedure InsereErroLog(FunctionLabel: string; Msg: string; GeraEvento: Boolean = False; TipoEvento: Integer = EVENTLOG_ERROR_TYPE);
begin
  try
    if GeraEvento then
      with TEventLogger.Create(ExtractFileName(GetModuleName(HInstance)) + ' - ' + FunctionLabel) do
      begin
        LogMessage(Msg, TipoEvento, 0, 1);
        Free;
      end;
  except

  end;
end;


end.

