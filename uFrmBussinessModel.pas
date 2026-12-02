unit uFrmBussinessModel;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Buttons, Vcl.Grids,
  Vcl.DBGrids;

type
  TfrmBussinessModel = class(TForm)
    DBGrid1: TDBGrid;
    btnCancelar: TSpeedButton;
    btnSalvar: TSpeedButton;
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmBussinessModel: TfrmBussinessModel;


implementation

uses uDM;

{$R *.dfm}

procedure TfrmBussinessModel.btnCancelarClick(Sender: TObject);
begin
  if DM.qryParametroOperacional.State in [ dsEdit ] then
    DM.qryParametroOperacional.Cancel;

  Close;
end;

procedure TfrmBussinessModel.btnSalvarClick(Sender: TObject);
begin
  if DM.qryParametroOperacional.State in [ dsEdit ] then
    DM.qryParametroOperacional.Post;

  Close;

end;

procedure TfrmBussinessModel.DBGrid1DrawColumnCell(Sender: TObject;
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
