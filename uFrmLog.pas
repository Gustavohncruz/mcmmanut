unit uFrmLog;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Buttons, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls;

type
  TfrmLog = class(TForm)
    DBGrid1: TDBGrid;
    SpeedButton1: TSpeedButton;
    lblDatabase: TLabel;
    btnAtualizar: TSpeedButton;
    procedure SpeedButton1Click(Sender: TObject);
    procedure DBGrid1CellClick(Column: TColumn);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure btnAtualizarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmLog: TfrmLog;

implementation

uses uDM, ufrmMessage;

{$R *.dfm}

procedure TfrmLog.btnAtualizarClick(Sender: TObject);
begin
  DM.qryLog.Close;
  DM.qryLog.Open;

  DM.qrySystem.Close;
  DM.qrySystem.Open;

  frmLog.lblDatabase.Caption := DM.qrySystem.FieldByName('database_name').AsString + ' - ' + DM.qrySystem.FieldByName('database_size').AsString;

end;

procedure TfrmLog.DBGrid1CellClick(Column: TColumn);
var
  msg : String;
  frmMessage : TfrmMessage;
begin
  if Column.Field.DataType = ftMemo then
  begin
    if Column.Field.AsString <> '' then
    begin
      msg := Column.Field.AsString;
      frmMessage := TfrmMessage.Create(nil);
      frmMessage.Memo1.Text := msg;
      frmMessage.ShowModal;
    end
    else
    begin
      ShowMessage('Sem Conteúdo');
    end;
//    ShowMessage(msg);
  end;
end;

procedure TfrmLog.DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  BUTTON: Integer;
  R: TRect;
  bcolor: TColor;
  msg : String;
begin
  if Column.Field.DataType = ftMemo then
  begin
    if Column.Field.AsString <> '' then
    begin
      DBGrid1.Canvas.FillRect(Rect);
      BUTTON := 0;
      R:=Rect;
      msg := copy(Column.Field.AsString,1,8) + ' ...';
//      InflateRect(R,-1,-1); //Diminue o tamanho do Botão
      DrawFrameControl(DBGrid1.Canvas.Handle,R,BUTTON, BUTTON or BUTTON);
      bcolor := DBGrid1.Canvas.Brush.Color; // guarda a cor de fundo original
      DBGrid1.Canvas.Brush.Color := clBtnFace; // muda a cor de fundo
      DrawText(DBGrid1.Canvas.Handle,msg,11,R,DT_VCENTER or DT_CENTER);
      DBGrid1.Canvas.Brush.Color := bcolor; // devolve a cor original


(*
        DBGrid1.Canvas.FillRect(Rect);
        BUTTON := 0;
        R:=Rect;
        InflateRect(R,-2,-2); //Diminue o tamanho do Botão
        DrawFrameControl(DBGrid1.Canvas.Handle,R,BUTTON, BUTTON or BUTTON);

*)
    end
    else
    begin
      DBGrid1.Canvas.FillRect(Rect);
      BUTTON := 0;
      R:=Rect;
      msg := 'Sem conteúdo';
//      InflateRect(R,-1,-1); //Diminue o tamanho do Botão
      DrawFrameControl(DBGrid1.Canvas.Handle,R,BUTTON, BUTTON or BUTTON);
      bcolor := DBGrid1.Canvas.Brush.Color; // guarda a cor de fundo original
      DBGrid1.Canvas.Brush.Color := clBtnFace; // muda a cor de fundo
      DrawText(DBGrid1.Canvas.Handle,msg,12,R,DT_VCENTER or DT_CENTER);
      DBGrid1.Canvas.Brush.Color := bcolor; // devolve a cor original

    end;
  end;
end;

procedure TfrmLog.SpeedButton1Click(Sender: TObject);
begin
  Close;
end;

end.
