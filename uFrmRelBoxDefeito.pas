unit uFrmRelBoxDefeito;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.ComCtrls, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.StrUtils, FireDAC.Comp.Client;

type
  TfrmRelBoxDefeito = class(TForm)
    pnlPesq: TPanel;
    btnPesqBoxDefeito: TSpeedButton;
    btnExcel: TSpeedButton;
    edPesqBoxDefeito: TEdit;
    dbgPesqBoxDefeito: TDBGrid;
    sbRel: TStatusBar;
    dsRelBoxDefeito: TDataSource;
    procedure dbgPesqBoxDefeitoDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
    procedure btnPesqBoxDefeitoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbgPesqBoxDefeitoCellClick(Column: TColumn);
    procedure dbgPesqBoxDefeitoTitleClick(Column: TColumn);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRelBoxDefeito: TfrmRelBoxDefeito;

implementation

uses uDM, util;

{$R *.dfm}

procedure TfrmRelBoxDefeito.btnPesqBoxDefeitoClick(Sender: TObject);
var
  cWhere,filter : String;
const
  SQL_BOXDEFEITO : string =
    'SELECT DISTINCT  M.IDMCM, M.DSMCM, M.IP, B.IDBOX, B.TAG, NC.DSNOTIFCODEEXT '+
    'FROM MLNOTIFBOXDEFEITO BD WITH(NOLOCK) '+
    'JOIN MLMCM M WITH(NOLOCK) ON M.IDMCM = BD.IDMCM '+
    'JOIN MLBOX B WITH(NOLOCK) ON BD.IDBOX = B.IDBOX '+
    'JOIN MLNOTIFCODE NC WITH(NOLOCK) ON NC.CDNOTIF = BD.CDNOTIF '+
    'WHERE ISNULL(BD.BOXNORMALIZADO,0) = 0 ';
begin
  try
    Screen.Cursor := crHourGlass;

    cWhere := '';
    filter := edPesqBoxDefeito.Text;

    if Trim( filter ) <> '' then
    begin
      cWhere :=
        '   AND '+
        '     ((TAG = %d ) OR '+
        '     (DSMCM LIKE %s ) OR '+
        '     (DSNOTIFCODEEXT LIKE %s ))  ';

      cWhere := Format( cWhere,
                        [ strToIntDef(filter,0),
                          quotedStr( '%' + filter + '%' ),
                          quotedStr( '%' + filter + '%' )
                        ] );
    end;

    DM.qryRelBoxDefeito.DisableControls;
    DM.qryRelBoxDefeito.Close;
    DM.qryRelBoxDefeito.SQL.Text := SQL_BOXDEFEITO + cWhere;
    DM.qryRelBoxDefeito.Open;

  finally
    DM.qryRelBoxDefeito.First;
    DM.qryRelBoxDefeito.EnableControls;
    sbRel.Panels[0].Text := 'Quantidade de Registros: '+ IntToStr(DM.qryRelBoxDefeito.RowsAffected);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmRelBoxDefeito.dbgPesqBoxDefeitoCellClick(Column: TColumn);
var
  lsJson : String;
  ID: Integer;

  conn: TFDConnection;
  qry: TFDQuery;
const

  ActionJson : String = ' { ' +
                        '    "tid": %d, ' +
                        '    "action": 1, '  +
                        '    "args": { ' +
                        '        "list":[ ' +
                        '            {"tag":%d,"scenario":1} ' +
                        '        ] ' +
                        '        } ' +
                        '    } ';

  CommandJson : String  =' { "tid": %d, "command": 7, "args": { "box": %d } } ';

  SQL_INSERT_MLTASKQUEUE : String =
    ' INSERT INTO MLQUEUECMD ( DTCMD, STCMD, URL, BODY, HEADER, HOST ) ' +
    ' VALUES ( GETDATE(), :STCMD, :URL, :BODY, :HEADER, :HOST ); ';

  SQL_UPDATE_MLNOTIFBOXDEFEITO : String =
    ' UPDATE MLNOTIFBOXDEFEITO SET  BOXNORMALIZADO = 1 WHERE IDBOX = :IDBOX';

begin
  if dbgPesqBoxDefeito.SelectedField.FieldName = 'BOTAO' then
  begin
    if Application.MessageBox(PChar('Deseja realmente normalizar o Box "'+DM.qryRelBoxDefeitoTAG.AsString+'" do Modulocker '+ dm.qryRelBoxDefeitoDSMCM.AsString+' ?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDYES then
    begin
      lsJson := Format(ActionJson, [Random(MAXINT), DM.qryRelBoxDefeitoTAG.AsInteger]);

      try
        conn := CreateFDConnection();
        qry := CreateFDQuery(conn);

        //Normaliza
        qry.Close;
        qry.SQL.Text := SQL_INSERT_MLTASKQUEUE;
        qry.ParamByName('STCMD').AsInteger := 0;
        qry.ParamByName('URL').AsString := Format('/action/v1/%d',[ DM.qryRelBoxDefeitoIDMCM.AsInteger ]);
        qry.ParamByName('BODY').AsString := lsJson;
        qry.ParamByName('HEADER').AsString := 'token=0123456789ABCDEF';
        qry.ParamByName('HOST').AsString := DM.qryRelBoxDefeitoIP.AsString;
        qry.ExecSQL;

        lsJson := Format(CommandJson, [Random(MAXINT), DM.qryRelBoxDefeitoTAG.AsInteger]);

        //Deleta a Transação
        qry.Close;
        qry.SQL.Text := SQL_INSERT_MLTASKQUEUE;
        qry.ParamByName('STCMD').AsInteger := 0;
        qry.ParamByName('URL').AsString := Format('/command/v1/%d',[ DM.qryRelBoxDefeitoIDMCM.AsInteger ]);
        qry.ParamByName('BODY').AsString := lsJson;
        qry.ParamByName('HEADER').AsString := 'token=0123456789ABCDEF';
        qry.ParamByName('HOST').AsString := DM.qryRelBoxDefeitoIP.AsString;
        qry.ExecSQL;

        qry.Close;
        qry.SQL.Text := SQL_UPDATE_MLNOTIFBOXDEFEITO;
        qry.ParamByName('IDBOX').AsInteger := DM.qryRelBoxDefeitoIDBOX.AsInteger;
        qry.ExecSQL;
      finally
        FreeAndNil( qry );
        conn.Close;
        FreeAndNil( conn );
      end;

      btnPesqBoxDefeitoClick(btnPesqBoxDefeito);
    end;
  end;

  if dbgPesqBoxDefeito.SelectedField.FieldName = 'BOTAO2' then
  begin
    if Application.MessageBox(PChar('Deseja realmente finalizar a análise do Box "'+DM.qryRelBoxDefeitoTAG.AsString+'" do Modulocker '+ dm.qryRelBoxDefeitoDSMCM.AsString+' ?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDYES then
    begin
      try
        conn := CreateFDConnection();
        qry := CreateFDQuery(conn);

        qry.Close;
        qry.SQL.Text := SQL_UPDATE_MLNOTIFBOXDEFEITO;
        qry.ParamByName('IDBOX').AsInteger := DM.qryRelBoxDefeitoIDBOX.AsInteger;
        qry.ExecSQL;
      finally
        FreeAndNil( qry );
        conn.Close;
        FreeAndNil( conn );
      end;

      btnPesqBoxDefeitoClick(btnPesqBoxDefeito);
    end;
  end;
end;

procedure TfrmRelBoxDefeito.dbgPesqBoxDefeitoDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  BUTTON: Integer;
  R: TRect;
  SCapt : string;
begin
  if not odd(TDbgrid(Sender).DataSource.DataSet.RecNo) then
    if not (gdSelected in State) then
    begin
      TDbgrid(Sender).Canvas.Brush.Color := clMoneyGreen;
      TDbgrid(Sender).Canvas.FillRect(Rect);
      TDbgrid(Sender).DefaultDrawDataCell(rect,Column.Field,state);
    end;

  if Column.FieldName = 'BOTAO' then
  begin
    dbgPesqBoxDefeito.Canvas.FillRect(Rect);
    BUTTON := 0;
    R:=Rect;
    SCapt := 'Normaliza';
    InflateRect(R,-2,-2); //Diminue o tamanho do Botão
    DrawFrameControl(dbgPesqBoxDefeito.Canvas.Handle,R,BUTTON, BUTTON or BUTTON);
    with dbgPesqBoxDefeito.Canvas do
    begin
      Brush.Style := bsClear;
      Font.Color := clBtnText;
      TextRect(Rect, (Rect.Left + Rect.Right - TextWidth(SCapt)) div 2, (Rect.Top + Rect.Bottom - TextHeight(SCapt)) div 2, SCapt);
    end;
  end;

  if Column.FieldName = 'BOTAO2' then
  begin
    dbgPesqBoxDefeito.Canvas.FillRect(Rect);
    BUTTON := 0;
    R:=Rect;
    SCapt := 'Finaliza Análise';
    InflateRect(R,-2,-2); //Diminue o tamanho do Botão
    DrawFrameControl(dbgPesqBoxDefeito.Canvas.Handle,R,BUTTON, BUTTON or BUTTON);
    with dbgPesqBoxDefeito.Canvas do
    begin
      Brush.Style := bsClear;
      Font.Color := clBtnText;
      TextRect(Rect, (Rect.Left + Rect.Right - TextWidth(SCapt)) div 2, (Rect.Top + Rect.Bottom - TextHeight(SCapt)) div 2, SCapt);
    end;
  end;
end;

procedure TfrmRelBoxDefeito.dbgPesqBoxDefeitoTitleClick(Column: TColumn);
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

procedure TfrmRelBoxDefeito.FormShow(Sender: TObject);
begin
  btnPesqBoxDefeitoClick(Sender);
end;

end.
