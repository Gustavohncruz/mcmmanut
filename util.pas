unit util;

interface

uses SysUtils, System.Hash, System.Classes, Windows, IdTCPConnection, IdTCPClient, SvcMgr,
  LbClass, LbCipher, Constantes, idGlobal, DateUtils, Variants, Data.DB,
  DBClient, Data.SqlExpr, SimpleDS, System.Inifiles, XmlDoc, XMLIntf, Forms,
  IdContext, AdoDb, ActiveX, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef,
  FireDAC.VCLUI.Wait, FireDAC.Comp.Client, FireDAC.DApt, ComObj, DbGrids,
  comctrls, IdSSLOpenSSL, IdExplicitTLSClientServerBase, DbCtrls,
  Mask, stdCtrls, Graphics, MConnect, SConnect, TlHelp32, IdHashSHA,
  Redis.Client, Redis.Commons, Redis.NetLib.INDY, REdis.Values,
  System.JSON, uRESTObjects,
  REST.Utils,
  REST.Types,
  REST.Client,
  REST.Response.Adapter,
  REST.Authenticator.Simple,
  REST.Authenticator.Basic,
  REST.Authenticator.OAuth, IPPeerClient, Data.Bind.Components, System.RegularExpressions;


function ValidaCNPJ(str_cnpj: string): Boolean;
procedure AbreArquivoConfig(ConfigAcesso: pConfigAcesso);
procedure Crypt(inBuffer: array of byte; var outBuffer: array of byte; Key: array of byte; Modo: Integer);
function PegarInicias(Valor : String):String;
function SoNumero(fField : String): String;
function IIf(Expressao: Variant; ParteTRUE, ParteFALSE: Variant): Variant;
function IsValidCelular(aCelNumber: string): boolean;
function GetStrNumber(const S: string): string;
procedure SendCommand(Host, Url, Body: string;TPTASK: Integer; IDMCM: Integer;Header: string = 'token=0123456789ABCDEF');
function CreateFDConnection: TFDConnection;
function CreateFDQuery(AConnection: TFDConnection; const Sql: String = ''): TFDQuery;
function LoadDatFileFireDac: string; overload;
function RetornaHoraGMT: TDateTime;
function RemoveAcento(const pText: string): string;

implementation

function RemoveAcento(const pText: string): string;
type
  USAscii20127 = type AnsiString(20127);
begin
  Result := string(USAscii20127(pText));
end;

function RetornaHoraGMT: TDateTime;
var
  Aux: TDateTime;
  GMT: TSystemTime;
begin
  GetSystemTime(GMT);
  Aux := EncodeDate(GMT.wYear, GMT.wMonth, GMT.wDay) +
    EncodeTime(GMT.wHour, GMT.wMinute, 0, 0);
  Result := Aux;
end;

function CreateFDConnection: TFDConnection;
begin
  Result := TFDConnection.Create(nil);
  Result.LoginPrompt := False;
  Result.FetchOptions.Mode := fmAll;
  Result.ResourceOptions.AutoReconnect := True;
  Result.ConnectionString := LoadDatFileFireDac();
end;

function CreateFDQuery(AConnection: TFDConnection;
  const Sql: String): TFDQuery;
begin
  Result := TFDQuery.Create(AConnection);
  Result.SQL.Text := Sql;
  Result.Connection := AConnection;
end;

procedure SendCommand(Host, Url, Body: string;TPTASK: Integer; IDMCM: Integer; Header: string = 'token=0123456789ABCDEF');
var conn: TFDConnection;
  qry: TFDQuery;
  qryIns: TFDQuery;
  IDTASKTRAY: integer;
  IDUSUARIO: Integer;

  const
  SQL_INSERTTASK : String = ' INSERT INTO MLTASKTRAY ( TPTASK, STTASK, IDUSUARIO, DTTASK, OBS, IDMCM ) ' +
                            ' VALUES (:TPTASK, :STTASK, :IDUSUARIO, GETUTCDATE(), :OBS, :IDMCM )'+
                            ' SELECT SCOPE_IDENTITY() AS ID; ';

  SQL_INSERT_MLTASKQUEUE : String =
    ' INSERT INTO MLQUEUECMD ( DTCMD, STCMD, URL, BODY, HEADER, HOST, IDMCM ) ' +
    ' VALUES ( GETDATE(), :STCMD, :URL, :BODY, :HEADER, :HOST, :IDMCM ); ' +
    ' SELECT SCOPE_IDENTITY() AS ID; ';

  SQL_INSERT_MLQUEUECMDTASKTRAY : String = ' INSERT INTO MLQUEUECMDTASKTRAY (IDTASKTRAY, IDQUEUECMD) VALUES ( :IDTASKTRAY, :IDQUEUECMD ) ';

  SQL_SELECT_MLUSUARIO : String =
    ' SELECT TOP 1 U.IDUSUARIO ' +
    ' FROM MLUSUARIO U ' +
    '   JOIN MLUSUARIO_MLENDERECO UE ON ( UE.IDUSUARIO = U.IDUSUARIO AND UE.IDMCM = :IDMCM1 ) ' +
    '   JOIN MLGRUPOUSUARIO_MLUSUARIO GU ON ( GU.IDUSUARIO = U.IDUSUARIO)' +
    '   JOIN MLGRUPOUSUARIO GRUS ON ( GRUS.IDGRUPOUSUARIO = GU.IDGRUPOUSUARIO ) ' +
    '   JOIN MLUNIDADELOGICA UL ON ( GRUS.IDUNIDADELOGICA = UL.IDUNIDADELOGICA  ) ' +
    '   JOIN MLMODULE MD ON ( UL.IDMODULE = MD.IDMODULE ) ' +
    '   JOIN MLMCM MCM ON ( MD.IDMCM = MCM.IDMCM ) ' +
    ' WHERE ISNULL(GU.STUSUARIO,0) = 0 AND ISNULL(GU.FLUSERADM,0) = 1 AND '+
    ' MCM.IDMCM = :IDMCM2 AND ISNULL(MCM.STMCM,0) = 0 AND ISNULL(MCM.IP,''0.0.0.0'') <>''0.0.0.0''';
begin
  conn := CreateFDConnection();
  qry := CreateFDQuery(conn);
  //qryIns := CreateFDQuery(conn);
  try
    {qryIns.Close;
    qryIns.SQL.Text := SQL_INSERT_MLTASKQUEUE;
    qryIns.ParamByName('STCMD').AsInteger := 0;
    qryIns.ParamByName('URL').AsString := Url;
    qryIns.ParamByName('BODY').AsString := Body;
    qryIns.ParamByName('HEADER').AsString := Header;
    qryIns.ParamByName('HOST').AsString := Host;
    qryIns.ParamByName('IDMCM').AsInteger := IDMCM;
    qryIns.Open;}

    qry.Close;
    qry.SQL.Text := SQL_SELECT_MLUSUARIO;
    qry.ParamByName('IDMCM1').AsInteger := IDMCM;
    qry.ParamByName('IDMCM2').AsInteger := IDMCM;
    qry.Open;

    IDUSUARIO := qry.FieldByName('IDUSUARIO').AsInteger;

    qry.Close;
    qry.SQL.Text := SQL_INSERTTASK;
    qry.ParamByName('TPTASK').AsInteger := TPTASK;
    qry.ParamByName('STTASK').AsInteger := 0;
    qry.ParamByName('IDUSUARIO').AsInteger := IDUSUARIO;
    qry.ParamByName('OBS').AsString := 'Client';
    qry.ParamByName('IDMCM').AsInteger := IDMCM;
    qry.Open;
          {
    IDTASKTRAY := qry.FieldByName('ID').AsInteger;

    qry.Close;
    qry.SQL.Text := SQL_INSERT_MLQUEUECMDTASKTRAY;
    qry.ParamByName('IDTASKTRAY').AsInteger := IDTASKTRAY;
    qry.ParamByName('IDQUEUECMD').AsInteger := qryIns.FieldByName('ID').AsInteger;
    qry.ExecSQL; }

  finally
    qry.Close;
    //qryIns.Close;
    conn.Close;

    qry.Free;
    //qryIns.Free;
    conn.Free;
  end;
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

function IsValidCelular(aCelNumber: string): boolean;
var
  ipRegExp, vFone: string;
begin
  Result := False;

  { Recuperando somente os numeros }
  vFone := GetStrNumber(aCelNumber);
  try
    ipRegExp := '^[5]{2}[1-9]{2}(?:[6-9]|9[1-9])[0-9]{3}[0-9]{4}$';
    if TRegEx.IsMatch(vFone, ipRegExp) then
      Result := True;
  except

  end;
end;

function IIf(Expressao: Variant; ParteTRUE, ParteFALSE: Variant): Variant;
begin
  if Expressao then
     Result := ParteTRUE
  else
     Result := ParteFALSE;
end;

function SoNumero(fField : String): String;
var
  I : Byte;
begin
   Result := '';
   for I := 1 To Length(fField) do
       if fField [I] In ['0'..'9'] Then
            Result := Result + fField [I];
end;

function PegarInicias(Valor : String):String;
var I : Integer;
begin
  Result := '';

  for I := 1 to Length(Valor) do
  begin
    if (Length(Trim(Valor[I-1]))=0) then
      Result := Result + Copy(Valor,I,1);
  end;
end;

function ValidaCNPJ(str_cnpj: string): Boolean;
var
  d1, d4, xx, nCount, fator, resto, digito1, digito2: Integer;
  Check: string;
begin
  Result := False;

  if Trim(str_cnpj) = '' then
    Exit;

  d1 := 0;
  d4 := 0;
  xx := 1;

  for nCount := 1 to Length(str_cnpj) - 2 do
  begin
    if Pos(Copy(str_cnpj, nCount, 1), '/-.') = 0 then
    begin
      if xx < 5 then
        fator := 6 - xx
      else
        fator := 14 - xx;

      d1 := d1 + StrToInt(Copy(str_cnpj, nCount, 1)) * fator;

      if xx < 6 then
        fator := 7 - xx
      else
        fator := 15 - xx;

      d4 := d4 + StrToInt(Copy(str_cnpj, nCount, 1)) * fator;
      xx := xx + 1;
    end;
  end;

  resto := (d1 mod 11);

  if resto < 2 then
    digito1 := 0
  else
    digito1 := 11 - resto;

  d4 := d4 + 2 * digito1;
  resto := (d4 mod 11);

  if resto < 2 then
    digito2 := 0
  else
    digito2 := 11 - resto;

  Check := IntToStr(Digito1) + IntToStr(Digito2);

  Result := Check = Copy(str_cnpj, succ(Length(str_cnpj) - 2), 2);
end;

function LoadDatFileFireDac(): string; overload;
var
  ConfigAcesso: TConfigAcesso;
  OutBuffer: array[0..63] of byte;
  str_linha, hn, db, un, pw: string;
  rabbit, cahta : string;

  function BufferToString(Buffer: array of byte): String;
  var
    i: Integer;
  begin
    for i := 0 to Length(Buffer) - 1 do begin
      if Buffer[i] = 0 then
        break;

      Result := Result + Char(Buffer[i]);
    end;
  end;

begin
  try
    Fillchar(ConfigAcesso, SizeOf(TconfigAcesso), #0);

    AbreArquivoConfig(pConfigAcesso(@ConfigAcesso));

    FillChar(outBuffer, length(outBuffer), $00);
    Crypt(ConfigAcesso.DBHostName, OutBuffer, ChaveCrypt, DECRYPT);
    hn := BufferToString(OutBuffer);

    FillChar(outBuffer, length(outBuffer), $00);
    Crypt(ConfigAcesso.DBDataBase, OutBuffer, ChaveCrypt, DECRYPT);
    db := BufferToString(OutBuffer);

    FillChar(outBuffer, length(outBuffer), $00);
    Crypt(ConfigAcesso.DBUserName, OutBuffer, ChaveCrypt, DECRYPT);
    un := BufferToString(OutBuffer);

    FillChar(outBuffer, length(outBuffer), $00);
    Crypt(ConfigAcesso.DBPassword, OutBuffer, ChaveCrypt, DECRYPT);
    pw := BufferToString(OutBuffer);

    FillChar(outBuffer, length(outBuffer), $00);
    Crypt(ConfigAcesso.ComServerAddress, OutBuffer, ChaveCrypt, DECRYPT);
    rabbit := BufferToString(OutBuffer);

    FillChar(outBuffer, length(outBuffer), $00);
    Crypt(ConfigAcesso.AppServerAddress, OutBuffer, ChaveCrypt, DECRYPT);
    cahta := BufferToString(OutBuffer);



  finally
    Result :=  Format(CONNECTIONSTRINGFIREDAC, [pw, un, db, hn]);
  end;
end;

procedure AbreArquivoConfig(ConfigAcesso: pConfigAcesso);
var
  ArquivoConfig: TFileStream;
  i : integer;
begin
  if (not Assigned(ConfigAcesso)) then
    Exit;

  try
    for i := 1 to 10 do begin
      try
        ArquivoConfig := nil;
        ArquivoConfig := TFileStream.Create(ExtractFilePath(GetModuleName(HInstance)) + '\' + NomeArquivoConfig, fmShareDenyWrite);
        ArquivoConfig.Seek(0, soBeginning);
        ArquivoConfig.ReadBuffer(ConfigAcesso^, SizeOf(ConfigAcesso^));

        break;
      Except
        on E:Exception do
        begin
          {FreeAndNil(ArquivoConfig);

          if i = 10
            then break
            Else Sleep(10000);}
        end;
      end;
    end;
  finally
    if (Assigned(ArquivoConfig)) then
      ArquivoConfig.Free;
  end;
end;

procedure Crypt(inBuffer: array of byte; var outBuffer: array of byte; Key: array of byte; Modo: Integer) overload;
var
  LbRijndael: TLbRijndael;
  //  TamanhoCrypt: Integer;
  i: Integer;
  //  TextIn, TextOut: string;
  outAux: array[0..1024] of byte;
  outAuxDecript: array[0..15] of byte;
begin
  LbRijndael := TLbRijndael.Create(nil);

  try
    LbRijndael.KeySize := ks128;
    LbRijndael.CipherMode := cmECB;
    LbRijndael.SetKey(key);
    FillChar(outBuffer, length(outBuffer), $00);
    FillChar(outAux, length(outAux), $00);
    FillChar(outAuxDecript, length(outAuxDecript), $00);

    if Modo = ENCRYPT then
      LbRijndael.EncryptBuffer(inBuffer, sizeof(inBuffer), outAux)
    else
      LbRijndael.DecryptBuffer(inBuffer, sizeof(inBuffer), outAux);

    for i := 0 to length(inBuffer) do
    begin
      outBuffer[i] := outAux[i];
    end;

  finally
    FreeAndNil(LbRijndael);
  end;

end;

end.

