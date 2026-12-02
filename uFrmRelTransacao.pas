unit uFrmRelTransacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.ComCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.StrUtils, Vcl.Menus;

type
  TfrmRelTransacao = class(TForm)
    dsRelTransacao: TDataSource;
    pnlPesq: TPanel;
    btnPesqTransacao: TSpeedButton;
    edPesqTransacao: TEdit;
    cbStatus: TComboBox;
    Label1: TLabel;
    grbEntrega: TGroupBox;
    Label2: TLabel;
    dtDaEntrega: TDateTimePicker;
    dtAteEntrega: TDateTimePicker;
    Label3: TLabel;
    ckbEntrega: TCheckBox;
    ckbRetirada: TCheckBox;
    grbRetirada: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    dtDaRetirada: TDateTimePicker;
    dtAteRetirada: TDateTimePicker;
    Label6: TLabel;
    PageControl1: TPageControl;
    tsTransacao: TTabSheet;
    dbgPesqTransacao: TDBGrid;
    sbRel: TStatusBar;
    tsCredencial: TTabSheet;
    dbCredencial: TDBGrid;
    stCredencial: TStatusBar;
    dsRelCredencial: TDataSource;
    tsLogTransacao: TTabSheet;
    dbgLogTransacao: TDBGrid;
    dsRelLogTransacao: TDataSource;
    PopupMenu1: TPopupMenu;
    ExcluirdoModulocker1: TMenuItem;
    btnExcel: TSpeedButton;
    ExcluirApenasdoBackEnd1: TMenuItem;
    procedure btnPesqTransacaoClick(Sender: TObject);
    procedure dbgPesqTransacaoDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure FormShow(Sender: TObject);
    procedure ckbRetiradaClick(Sender: TObject);
    procedure ckbEntregaClick(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure dbgPesqTransacaoTitleClick(Column: TColumn);
    procedure dbgLogTransacaoTitleClick(Column: TColumn);
    procedure dbCredencialTitleClick(Column: TColumn);
    procedure btnExcelClick(Sender: TObject);
    procedure ExcluirdoModulocker1Click(Sender: TObject);
    procedure ExcluirApenasdoBackEnd1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRelTransacao: TfrmRelTransacao;

implementation

uses uDM,ExcelExport, System.Win.ComObj, util;

{$R *.dfm}

procedure TfrmRelTransacao.btnExcelClick(Sender: TObject);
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
    planilha.visible := false;

    try
      DM.qryRelTransacao.DisableControls;
      DM.qryRelTransacao.First;
      for linha := 0 to DM.qryRelTransacao.RecordCount - 1 do
      begin
        for coluna := 1 to DM.qryRelTransacao.FieldCount do
        begin
          valorcampo := DM.qryRelTransacao.Fields[coluna - 1].AsString;
          planilha.cells[linha + 2,coluna] := valorCampo;
        end;
       DM.qryRelTransacao.Next;
      end;

      for coluna := 1 to DM.qryRelTransacao.FieldCount do
      begin
        valorcampo := DM.qryRelTransacao.Fields[coluna - 1].DisplayLabel;
        planilha.cells[1,coluna] := valorcampo;
      end;
      planilha.columns.Autofit;
      planilha.visible := True;
    finally
      DM.qryRelTransacao.EnableControls;
    end;
  end;
begin
  inherited;
  ExportarToExcel;
end;

procedure TfrmRelTransacao.btnPesqTransacaoClick(Sender: TObject);
var
  cWhere,filter, cDataEntrega, cDataRetirada, cStatus, cAnd: String;
const
  SQL_TRANSACAO : string =
    ' SELECT TOP 50000 T.IDTRANSACAO, L.DHINICIO, L.DHFIM, ST.NOME STATUS, MCM.IDMCM,  MCM.DSMCM, B.TAG, TB.DESCRICAO SIZE,  U.NMUSUARIO '+
    ' FROM MLTRANSACAO T WITH(NOLOCK) '+
    ' JOIN MLSTTRANSACAO ST WITH(NOLOCK) ON ( T.STTRANSACAO = ST.IDSTTRANSACAO ) '+
    ' JOIN MLUSUARIO U WITH(NOLOCK) ON ( T.IDUSUARIODEST = U.IDUSUARIO ) '+
    ' JOIN MLLOCACAO L WITH(NOLOCK) ON ( T.IDTRANSACAO = L.IDTRANSACAO ) '+
    ' JOIN MLBOX B WITH(NOLOCK) ON ( L.IDBOX = B.IDBOX ) '+
    ' JOIN MLMCM MCM WITH(NOLOCK) ON ( MCM.IDMCM = L.IDMCM ) '+
    ' JOIN MLTAMANHOBOX TB WITH(NOLOCK) ON ( B.IDTAMANHOBOX = TB.IDTAMANHOBOX ) '+
    ' WHERE ISNULL(MCM.STMCM,0) = 0';
begin
  try
    Screen.Cursor := crHourGlass;

    cWhere := '';
    cDataEntrega := '';
    cDataRetirada := '';
    cAnd := '';
    filter := edPesqTransacao.Text;

    if Trim( filter ) <> '' then
    begin
      cWhere :=
        '     ((TAG = %d ) OR '+
        '     (DSMCM LIKE %s )  '+
        '     )  ';

      cWhere := Format( cWhere,
                        [ strToIntDef(filter,0),
                          quotedStr( '%' + filter + '%' )
                        ] );
    end;

    if ckbEntrega.Checked then
    begin
      cDataEntrega := '(CAST( DHINICIO AS DATE) >= CAST('+ QuotedStr( FormatDateTime('yyyy-mm-dd', dtDaEntrega.Date ) ) + ' AS DATE)';
      cDataEntrega := cDataEntrega + ' AND CAST( DHINICIO AS DATE) <= CAST('+ QuotedStr( FormatDateTime('yyyy-mm-dd', dtAteEntrega.Date ) ) + ' AS DATE))';
    end;

    if ckbRetirada.Checked then
    begin
      cDataRetirada := '(CAST( DHFIM AS DATE) >= CAST('+ QuotedStr( FormatDateTime('yyyy-mm-dd', dtDaRetirada.Date ) )+ ' AS DATE)';
      cDataRetirada := cDataRetirada + ' AND CAST( DHFIM AS DATE) <= CAST('+ QuotedStr( FormatDateTime('yyyy-mm-dd', dtAteRetirada.Date  ))+ ' AS DATE))';
    end;

    cAnd := ' AND ';

    case cbStatus.ItemIndex of
      0: cStatus := cAnd + ' (STTRANSACAO = 0)';
      1: cStatus := cAnd + ' (STTRANSACAO = 4)';
      2: cStatus := cAnd + ' (STTRANSACAO = 5)';
      3: cStatus := cAnd + ' (STTRANSACAO IN( 6,9,12))';
    end;

    DM.qryRelTransacao.DisableControls;
    DM.qryRelTransacao.Close;
    DM.qryRelTransacao.SQL.Text := SQL_TRANSACAO;

    if (cWhere <> '') then
    begin
      DM.qryRelTransacao.SQL.Text := DM.qryRelTransacao.SQL.Text + cAnd + cWhere;
      cAnd := ' AND ';
    end;

    if (cDataEntrega <> '') then
    begin
      DM.qryRelTransacao.SQL.Text := DM.qryRelTransacao.SQL.Text + cAnd + cDataEntrega;
      cAnd := ' AND ';
    end;

    if (cDataRetirada <> '') then
    begin
      DM.qryRelTransacao.SQL.Text := DM.qryRelTransacao.SQL.Text + cAnd + cDataRetirada;
      cAnd := ' AND ';
    end;

    DM.qryRelTransacao.SQL.Text := DM.qryRelTransacao.SQL.Text + cStatus + 'ORDER BY T.IDTRANSACAO';
    DM.qryRelTransacao.Open;

  finally
    DM.qryRelTransacao.First;
    DM.qryRelTransacao.EnableControls;
    sbRel.Panels[0].Text := 'Quantidade de Registros: '+ IntToStr(DM.qryRelTransacao.RowsAffected);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmRelTransacao.ckbEntregaClick(Sender: TObject);
begin
  if ckbEntrega.Checked then
  begin
    grbEntrega.Enabled := True;
    dtDaEntrega.Color := clBtnFace;
    dtAteEntrega.Color := clBtnFace;
  end
  else
  begin
    grbEntrega.Enabled := False;
    dtDaEntrega.Color := clWindow;
    dtAteEntrega.Color := clWindow;
  end;
end;

procedure TfrmRelTransacao.ckbRetiradaClick(Sender: TObject);
begin
  if ckbRetirada.Checked then
  begin
    grbRetirada.Enabled := True;
    dtDaRetirada.Color := clBtnFace;
    dtAteRetirada.Color := clBtnFace;
  end
  else
  begin
    grbRetirada.Enabled := False;
    dtDaRetirada.Color := clWindow;
    dtAteRetirada.Color := clWindow;
  end;
end;

procedure TfrmRelTransacao.dbCredencialTitleClick(Column: TColumn);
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

procedure TfrmRelTransacao.dbgLogTransacaoTitleClick(Column: TColumn);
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

procedure TfrmRelTransacao.dbgPesqTransacaoDrawColumnCell(Sender: TObject;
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

procedure TfrmRelTransacao.dbgPesqTransacaoTitleClick(Column: TColumn);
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

procedure TfrmRelTransacao.ExcluirApenasdoBackEnd1Click(Sender: TObject);
var
  conn: TFDConnection;
  qry: TFDQuery;
const

  ActionJson : String = '{"IDMCM":%d,"IDBOX":%d,"IDTRANSACAO":%d,"OBS":"DELETE REALIZADO PELO CLIENT"} ';

  UPDATE_MLLOCACAO : String =
    ' UPDATE MLLOCACAO SET DHFIM = GETUTCDATE() ' +
    ' WHERE IDTRANSACAO = %d AND DHFIM IS NULL ';

  UPDATE_MLTRANSACAO : String =
    ' UPDATE MLTRANSACAO SET STTRANSACAO = 12 ' +
    ' WHERE IDTRANSACAO = %d AND ISNULL(STTRANSACAO,0) IN(0,4)  ';
begin
  if Application.MessageBox(PChar('Deseja realmente Excluir a transação '+ DM.qryRelTransacaoIDTRANSACAO.AsString +
    ' apenas e BackEnd?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  try
    conn := CreateFDConnection();
    qry := CreateFDQuery(conn);

    qry.Close;
    qry.SQL.Text := Format(UPDATE_MLLOCACAO, [ DM.qryRelTransacaoIDTRANSACAO.AsInteger ]);
    qry.ExecSQL;

    qry.Close;
    qry.SQL.Text := Format(UPDATE_MLTRANSACAO, [ DM.qryRelTransacaoIDTRANSACAO.AsInteger ]);
    qry.ExecSQL;

  finally
    FreeAndNil( qry );
    conn.Close;
    FreeAndNil( conn );
  end;

  btnPesqTransacaoClick(btnPesqTransacao);
end;

procedure TfrmRelTransacao.ExcluirdoModulocker1Click(Sender: TObject);
var
  lsJson : String;

  conn: TFDConnection;
  qry: TFDQuery;
const

  ActionJson : String = '{"IDMCM":%d,"IDBOX":%d,"IDTRANSACAO":%d,"OBS":"DELETE REALIZADO PELO CLIENT"} ';

  SQL_INSERT_MLTASKQUEUE : String =
    ' INSERT INTO MLQUEUECMD ( DTCMD, STCMD, URL, BODY, HEADER, HOST ) ' +
    ' VALUES ( GETDATE(), :STCMD, :URL, :BODY, :HEADER, :HOST ); ';
begin
  if Application.MessageBox(PChar('Deseja realmente Excluir a transação '+ DM.qryRelTransacaoIDTRANSACAO.AsString +
    'do Modulocker e BackEnd?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  try
    conn := CreateFDConnection();
    qry := CreateFDQuery(conn);

    lsJson := Format(ActionJson, [DM.qryRelTransacaoIDMCM.AsInteger, DM.qryRelTransacaoTAG.AsInteger, DM.qryRelTransacaoIDTRANSACAO.AsInteger]);

    qry.Close;
    qry.SQL.Text := SQL_INSERT_MLTASKQUEUE;
    qry.ParamByName('STCMD').AsInteger := 0;
    qry.ParamByName('URL').AsString := Format('/modulockerrest/v1/api/DeleteTransaction',[ DM.qryRelBoxDefeitoIDMCM.AsInteger ]);
    qry.ParamByName('BODY').AsString := lsJson;
    qry.ParamByName('HEADER').AsString := 'token=0123456789ABCDEF';
    qry.ParamByName('HOST').AsString := '127.0.0.1';
    qry.ExecSQL;

  finally
    FreeAndNil( qry );
    conn.Close;
    FreeAndNil( conn );
  end;

  btnPesqTransacaoClick(btnPesqTransacao);
end;

procedure TfrmRelTransacao.FormShow(Sender: TObject);
begin
  dtDaEntrega.Date := Now;
  dtAteEntrega.Date := Now;
  dtDaRetirada.Date := Now;
  dtAteRetirada.Date := Now;
  ckbEntrega.Checked := True;
  ckbRetirada.Checked := False;

  ckbEntregaClick(Sender);
  ckbRetiradaClick(Sender);
end;

procedure TfrmRelTransacao.PageControl1Change(Sender: TObject);
begin
  if PageControl1.ActivePage = tsCredencial then
  begin
    dm.qryRelCredencial.Close;
    dm.qryRelCredencial.Params.ParamByName('IDTRANSACAO').AsInteger := DM.qryRelTransacaoIDTRANSACAO.AsInteger;
    dm.qryRelCredencial.Open;

    stCredencial.Panels[0].Text := 'Quantidade de Registros: '+ IntToStr(DM.qryRelCredencial.RowsAffected);
  end;

  if PageControl1.ActivePage = tsLogTransacao then
  begin
    DM.qryRelLogTransacao.Close;
    DM.qryRelLogTransacao.Params.ParamByName('IDTRANSACAO').AsInteger := DM.qryRelTransacaoIDTRANSACAO.AsInteger;
    DM.qryRelLogTransacao.Open;
  end;
end;

end.
