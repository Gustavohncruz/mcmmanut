unit MCMParameter;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.ComCtrls;

type
  TfrmMCMParameter = class(TForm)
    dsMCMParameter: TDataSource;
    pnlPesqParametro: TPanel;
    btnPesqParametro: TSpeedButton;
    edPesqParametro: TEdit;
    dbgPesqParametro: TDBGrid;
    sbParametro: TStatusBar;
    Panel1: TPanel;
    BtnGravar: TBitBtn;
    BtnCancelar: TBitBtn;
    procedure dbgPesqParametroDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure btnPesqParametroClick(Sender: TObject);
    procedure BtnGravarClick(Sender: TObject);
    procedure BtnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMCMParameter: TfrmMCMParameter;

implementation

uses uDM;

{$R *.dfm}

procedure TfrmMCMParameter.BtnCancelarClick(Sender: TObject);
begin
  if Application.MessageBox(PChar('Deseja cancelar as alterações realizadas?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
  begin
    if DM.qryMCMParameter.State in[dsEdit,dsInsert] then
      DM.qryMCMParameter.CancelUpdates;

    Close;
    Exit;
  end;
end;

procedure TfrmMCMParameter.BtnGravarClick(Sender: TObject);
begin
  if Application.MessageBox(PChar('Deseja salvar as alterações realizadas?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
  begin
    if DM.qryMCMParameter.State in[dsEdit,dsInsert] then
      DM.qryMCMParameter.CancelUpdates;

    Close;
    Exit;
  end;

  if DM.qryMCMParameter.State in[dsEdit,dsInsert] then
    DM.qryMCMParameter.Post;

  Close;
end;

procedure TfrmMCMParameter.btnPesqParametroClick(Sender: TObject);
var cWhere : String;
begin
  try
    Screen.Cursor := crHourGlass;

    if Trim( edPesqParametro.Text ) = '' then
    begin
      DM.qryMCMParameter.Filter := '';
      DM.qryMCMParameter.Filtered := False;
      Exit;
    end;

    cWhere :=
      '     (CHAVE LIKE %s ) OR '+
      '     (VALOR LIKE %s ) ';

      cWhere := Format( cWhere,
                        [ strToIntDef(edPesqParametro.Text,0),
                          quotedStr( '%' + edPesqParametro.Text + '%' ),
                          quotedStr( '%' + edPesqParametro.Text + '%' ),
                          quotedStr( '%' + edPesqParametro.Text + '%' )
                        ] );

    DM.qryMCMParameter.DisableControls;
    DM.qryMCMParameter.Filter := cWhere;
    DM.qryMCMParameter.Filtered := True;
  finally
    DM.qryMCMParameter.First;
    DM.qryMCMParameter.EnableControls;
    sbParametro.Panels[0].Text := 'Quantidade de Registros: '+ IntToStr(DM.qryMCMParameter.RowsAffected);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMCMParameter.dbgPesqParametroDrawColumnCell(Sender: TObject;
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

end.
