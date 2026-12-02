unit uFrmRelModulocker;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.ComCtrls, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client,System.StrUtils;

type
  TfrmRelModulocker = class(TForm)
    pnlPesq: TPanel;
    btnPesqModulocker: TSpeedButton;
    edPesqParametro: TEdit;
    dbgPesqModulocker: TDBGrid;
    sbRel: TStatusBar;
    btnExcel: TSpeedButton;
    SaveDialog: TSaveDialog;
    dsRelMCM: TDataSource;
    FDQuery1: TFDQuery;
    Label1: TLabel;
    cmbRede: TComboBox;
    Label2: TLabel;
    cmbStatus: TComboBox;
    Label3: TLabel;
    procedure btnPesqModulockerClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure dbgPesqModulockerDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
    procedure dbgPesqModulockerTitleClick(Column: TColumn);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRelModulocker: TfrmRelModulocker;

implementation
uses uDM, Funcoes_64,ExcelExport, System.Win.ComObj;

{$R *.dfm}

procedure TfrmRelModulocker.btnExcelClick(Sender: TObject);
var
  Aux: string;
  Extensao: string;

  procedure ExportarToExcel;
  var
    linha, coluna : integer;
    planilha : variant;
    valorcampo : string;
  begin

    planilha:= CreateoleObject('Excel.Application');
    planilha.WorkBooks.add(1);
    planilha.caption := 'Exportando dados do dbGrid, dataset ou query para o Excel';
    planilha.visible := true;

    DM.qryRelMCM.First;
    for linha := 0 to DM.qryRelMCM.RecordCount - 1 do
    begin
      for coluna := 1 to DM.qryRelMCM.FieldCount do
      begin
        valorcampo := DM.qryRelMCM.Fields[coluna - 1].AsString;
        planilha.cells[linha + 2,coluna] := valorCampo;
      end;
      DM.qryRelMCM.Next;
    end;

    for coluna := 1 to DM.qryRelMCM.FieldCount do
    begin
      valorcampo := DM.qryRelMCM.Fields[coluna - 1].DisplayLabel;
      planilha.cells[1,coluna] := valorcampo;
    end;
    planilha.columns.Autofit;
  end;
begin
  inherited;
  ExportarToExcel;
  {
  Aux := 'Relat_MCM';
  SaveDialog.DefaultExt := 'xls';
  SaveDialog.FileName := Aux + FormatDateTime('YYYYMMDDhhnnss', RetornaHoraGMT);
  if SaveDialog.Execute then
  begin
    try
      Screen.Cursor := crHourGlass;
      //        frmMenu.msgEspera.ShowMsg('Processando...');
      Application.ProcessMessages;
      Extensao := UpperCase(Copy(SaveDialog.FileName, length(SaveDialog.FileName) - 2, length(SaveDialog.FileName)));
      if Extensao = 'XLS' then
        DBGridToExcelADO(dbgPesqModulocker, SaveDialog.FileName, Aux)
      else
        if Extensao = 'TXT' then
          ExportaTexto(dbgPesqModulocker, SaveDialog.FileName, 0)
        else
          if Extensao = 'CSV' then
            ExportaTexto(dbgPesqModulocker, SaveDialog.FileName, 1);

    finally
      Screen.Cursor := crDefault;
      //        frmMenu.msgEspera.FreeMsg;
    end;
  end;}
end;

procedure TfrmRelModulocker.btnPesqModulockerClick(Sender: TObject);
var cFiltro1, cFiltro2, cFiltro3, cOrder, cAnd, cAnd2, cWhere: string;
const
  SQL: string =
    ' SELECT M.IDMCM,M.SNMCM, M.DHINSTALACAO, M.DHATIVACAO, M.DSMCM, M.IP, CASE ISNULL(M.STMCM,0) WHEN 0 THEN ''ATIVO'' ELSE ''EXCLUIDO'' END STMCM, '+
    ' M.UUIDMCM, CASE ISNULL(M.APROVACAOAUTOMATICA,0) WHEN 0 THEN ''SIM'' ELSE ''NAO'' END APROVACAOAUTOMATICA, MM.DSMODELOMCM, MM.QTDBOX, '+
    ' P.DESCR, '+
    ' CASE WHEN ((ISNULL(DTSENDNOTIF,0) = 0) AND (ISNULL(M.IP,''0.0.0.0'') <> ''0.0.0.0''))  THEN ''ONLINE'' ELSE ''OFFLINE'' END REDE, DATEADD(HOUR,-3,DTLASTKEEPALIVE) ULTIMOKEEPALIVE '+
    ' FROM MLMCM M WITH(NOLOCK) '+
    ' LEFT JOIN MLMODELOMCM MM WITH(NOLOCK) ON M.IDMODELOMCM = MM.IDMODELOMCM '+
    ' LEFT JOIN MLENDERECO E WITH(NOLOCK) ON M.IDENDERECO = E.IDENDERECO '+
    ' LEFT JOIN MLINSTALL I WITH(NOLOCK) ON M.IDINSTALL = I.IDINSTALL '+
    ' LEFT JOIN MLPARCEIRO P WITH(NOLOCK) ON M.IDPARCEIRO = P.IDPARCEIRO '+
    ' LEFT JOIN MLMCMKEEPALIVE K WITH(NOLOCK) ON K.IDMCM = M.IDMCM ';
begin
  try
    Screen.Cursor := crHourGlass;

    cOrder := ' ORDER BY M.DSMCM ';
    cAnd := '';
    cAnd2 := '';
    cWhere := '';

    if Trim( edPesqParametro.Text ) <> '' then
    begin
      cFiltro3 :=
        '     ((M.IDMCM = %d ) OR '+
        '     (DSMCM LIKE %s ) OR '+
        '     (IP LIKE %s ) OR '+
        '     (STMCM LIKE %s ) OR '+
        '     (UUIDMCM LIKE %s ) OR '+
        '     (DSMODELOMCM LIKE %s ) OR '+
        '     (SNMCM LIKE %s ))  ';


      cFiltro3 := Format( cFiltro3,
                        [ strToIntDef(edPesqParametro.Text,0),
                          quotedStr( '%' + edPesqParametro.Text + '%' ),
                          quotedStr( '%' + edPesqParametro.Text + '%' ),
                          quotedStr( '%' + edPesqParametro.Text + '%' ),
                          quotedStr( '%' + edPesqParametro.Text + '%' ),
                          quotedStr( '%' + edPesqParametro.Text + '%' ),
                          quotedStr( '%' + edPesqParametro.Text + '%' )
                        ] );
    end;

    case cmbRede.ItemIndex of
      0: cFiltro1 := '';
      1: cFiltro1 := ' CASE WHEN ((ISNULL(DTSENDNOTIF,0) = 0) AND (ISNULL(M.IP,''0.0.0.0'') <> ''0.0.0.0''))  THEN ''ONLINE'' ELSE ''OFFLINE'' END = ''ONLINE''';
      2: cFiltro1 := ' CASE WHEN ((ISNULL(DTSENDNOTIF,0) = 0) AND (ISNULL(M.IP,''0.0.0.0'') <> ''0.0.0.0''))  THEN ''ONLINE'' ELSE ''OFFLINE'' END = ''OFFLINE''';
    end;

    case cmbStatus.ItemIndex of
      0: cFiltro2 := '';
      1: cFiltro2 := ' ISNULL(STMCM,0) = 0 ';
      2: cFiltro2 := ' ISNULL(STMCM,0) <> 0 ';
    end;

    if ((cFiltro1 <> '') and (cFiltro2 <> ''))then
      cAnd := ' AND ';

    if (((cFiltro1 <> '') and (cFiltro3 <> '')) or  ((cFiltro2 <> '') and (cFiltro3 <> '')))then
      cAnd2 := ' AND ';

    if ((cFiltro1 <> '') or (cFiltro2 <> '') or (cFiltro3 <> ''))then
      cWhere := ' WHERE ';

    DM.qryRelMCM.DisableControls;
    DM.qryRelMCM.Close;
    DM.qryRelMCM.SQL.Text := SQL + cWhere + cFiltro1 + cAnd + cFiltro2 + cAnd2 +cFiltro3 + cOrder;
    DM.qryRelMCM.Open;
  finally
    DM.qryRelMCM.First;
    DM.qryRelMCM.EnableControls;
    sbRel.Panels[0].Text := 'Quantidade de Registros: '+ IntToStr(DM.qryRelMCM.RowsAffected);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmRelModulocker.dbgPesqModulockerDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  if not odd(TDbgrid(Sender).DataSource.DataSet.RecNo) then
    if not (gdSelected in State) then
      begin
      TDbgrid(Sender).Canvas.Brush.Color := clMoneyGreen;
      TDbgrid(Sender).Canvas.FillRect(Rect);
      TDbgrid(Sender).DefaultDrawDataCell(rect,Column.Field,state);
    end;
end;

procedure TfrmRelModulocker.dbgPesqModulockerTitleClick(Column: TColumn);
var
  vlbMesmoCampo: Boolean;
  vloIndices: TStrings;
  vliCont: Integer;
begin
  inherited;
  vlbMesmoCampo := False;
  vloIndices := TStringList.Create;
  TFDQuery(Column.Grid.DataSource.DataSet).GetIndexNames(vloIndices);
  TFDQuery(Column.Grid.DataSource.DataSet).IndexName := EmptyStr;
  vliCont := vloIndices.IndexOf('idx' + Column.FieldName);
  if vliCont >= 0 then
  begin
    vlbMesmoCampo := not (ixDescending in TFDQuery(Column.Grid.DataSource.DataSet).IndexDefs[vliCont].Options);
    TFDQuery(Column.Grid.DataSource.DataSet).DeleteIndex('idx' + Column.FieldName);
  end;
  TFDQuery(Column.Grid.DataSource.DataSet).AddIndex('idx' + Column.FieldName, Column.FieldName,  IfThen(vlbMesmoCampo, Column.FieldName),[]);
  TFDQuery(Column.Grid.DataSource.DataSet).IndexName := 'idx' + Column.FieldName;
end;

procedure TfrmRelModulocker.FormShow(Sender: TObject);
begin
  btnPesqModulockerClick(Sender);
end;

end.




