unit uMCMCad;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Mask, Vcl.DBCtrls, Vcl.StdCtrls, Data.DB, Vcl.Grids, Vcl.DBGrids;

type
  TfrmCadModulocker = class(TForm)
    pgcMCM: TPageControl;
    Panel1: TPanel;
    tsContratante: TTabSheet;
    tsMCM: TTabSheet;
    tsInstalacao: TTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    GroupBox2: TGroupBox;
    Label28: TLabel;
    DBEdit21: TDBEdit;
    Label29: TLabel;
    DBEdit22: TDBEdit;
    Label30: TLabel;
    DBEdit23: TDBEdit;
    Label31: TLabel;
    DBEdit24: TDBEdit;
    GroupBox3: TGroupBox;
    DBGrid2: TDBGrid;
    SpeedButton3: TSpeedButton;
    GroupBox4: TGroupBox;
    DBEdit19: TDBEdit;
    Label26: TLabel;
    Label23: TLabel;
    Label20: TLabel;
    Label18: TLabel;
    Label15: TLabel;
    Label12: TLabel;
    Label8: TLabel;
    DBEdit1: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit11: TDBEdit;
    DBEdit13: TDBEdit;
    DBEdit16: TDBEdit;
    Label21: TLabel;
    DBEdit14: TDBEdit;
    Label25: TLabel;
    DBEdit18: TDBEdit;
    DBEdit15: TDBEdit;
    DBEdit12: TDBEdit;
    Label19: TLabel;
    DBEdit9: TDBEdit;
    Label16: TLabel;
    Label13: TLabel;
    DBEdit6: TDBEdit;
    Label14: TLabel;
    DBEdit7: TDBEdit;
    DBEdit10: TDBEdit;
    Label17: TLabel;
    DBEdit4: TDBEdit;
    Label11: TLabel;
    Label9: TLabel;
    edtRazaoSocial: TDBEdit;
    DBEdit36: TDBEdit;
    GroupBox1: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label22: TLabel;
    DBEdit39: TDBEdit;
    DBEdit40: TDBEdit;
    DBEdit41: TDBEdit;
    DBEdit42: TDBEdit;
    DBGrid1: TDBGrid;
    SpeedButton2: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    Label32: TLabel;
    DBLookupComboBox2: TDBLookupComboBox;
    Label4: TLabel;
    DBLookupComboBox3: TDBLookupComboBox;
    DBGrid3: TDBGrid;
    SpeedButton10: TSpeedButton;
    SpeedButton11: TSpeedButton;
    SpeedButton12: TSpeedButton;
    Label27: TLabel;
    edtSite: TDBEdit;
    Label33: TLabel;
    DBEdit25: TDBEdit;
    DBLookupComboBox4: TDBLookupComboBox;
    Label34: TLabel;
    SpeedButton1: TSpeedButton;
    GroupBox5: TGroupBox;
    SpeedButton6: TSpeedButton;
    Label3: TLabel;
    SpeedButton7: TSpeedButton;
    SpeedButton8: TSpeedButton;
    SpeedButton9: TSpeedButton;
    DBGrid4: TDBGrid;
    DBLookupComboBox1: TDBLookupComboBox;
    SpeedButton13: TSpeedButton;
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure SpeedButton6Click(Sender: TObject);
    procedure SpeedButton7Click(Sender: TObject);
    procedure SpeedButton8Click(Sender: TObject);
    procedure SpeedButton9Click(Sender: TObject);
    procedure SpeedButton10Click(Sender: TObject);
    procedure SpeedButton11Click(Sender: TObject);
    procedure SpeedButton12Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure pgcMCMChange(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton13Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBGrid4DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCadModulocker: TfrmCadModulocker;

implementation

uses uDM, uFrmModule;

{$R *.dfm}

procedure TfrmCadModulocker.DBGrid4DrawColumnCell(Sender: TObject;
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

procedure TfrmCadModulocker.FormActivate(Sender: TObject);
begin
  pgcMCM.ActivePage := tsContratante;
end;

procedure TfrmCadModulocker.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  DM.qryMCM.Close;
  DM.qryMCM.Open;

  DM.qryModule.Close;
  DM.qryModule.Open;

end;

procedure TfrmCadModulocker.pgcMCMChange(Sender: TObject);
begin
  if pgcMCM.ActivePage = tsMCM then
  begin
    if DM.qryMCM.State in [dsInsert] then
    begin
      DM.qryMCMCONNID.AsString := 'bc:dd:c2:d1:b8:ae';
      DM.qryMCMSNMCM.AsString := IntToStr(Random(MAXINT));
      DM.qryMCMIDINSTALL.AsInteger := DM.qryInstallIDINSTALL.AsInteger;
    end;

  end;
end;

procedure TfrmCadModulocker.SpeedButton10Click(Sender: TObject);
begin
  DM.qryInstall.Insert;
end;

procedure TfrmCadModulocker.SpeedButton11Click(Sender: TObject);
begin
  DM.qryInstall.Post;
end;

procedure TfrmCadModulocker.SpeedButton12Click(Sender: TObject);
begin
  DM.qryInstall.Cancel;
end;

procedure TfrmCadModulocker.SpeedButton13Click(Sender: TObject);
var
  SQLString : String;
begin
  if DM.qryMCMEndereco.State in [ dsEdit, dsInsert ] then
    DM.qryMCMEndereco.Post;

  if DM.qryMCMIDENDERECO.AsInteger = 0 then
  begin

    SQLString := Format(' UPDATE MLMCM SET IDENDERECO = %d WHERE IDMCM = %d ',[DM.qryMCMEnderecoIDENDERECO.AsInteger, DM.qryMCMIDMCM.AsInteger]);

    DM.FDConnection.ExecSQL(SQLString);

    DM.qryMCM.Refresh;

    DM.qryMCMEndereco.Close;
    DM.qryMCMEndereco.Open;

  end;


end;

procedure TfrmCadModulocker.SpeedButton1Click(Sender: TObject);
var
  SQLString : String;
  MCMString : String;

const
  SQLMCM : String = ' select IDMCM,IDENDERECO,IDMODELOMCM,SNMCM,DHINSTALACAO,DHATIVACAO,DHDESINSTALACAO,UID, ' +
                    ' SEED,DSMCM,OBS,CONNID,LAT,LON,IP,STMCM,IDINSTALL,CAHTAVALIDITYMIN,UUIDMCM ' +
                    ' from MLMCM M ' +
                    ' WHERE M.DSMCM like %s or  M.IDMCM = %d  ' +
                    ' ORDER BY DSMCM ';

begin
  MCMString := DM.qryMCMDSMCM.AsString;
  if DM.qryMCM.State in [ dsInsert, dsEdit ] then
    DM.qryMCM.Post;
  if DM.qryMCMIDENDERECO.AsInteger = 0 then
  begin
    DM.qryEndereco.Close;
    DM.qryEndereco.Open;
    DM.qryEndereco.Insert;
    DM.qryEnderecoIDCIDADE.AsInteger := DM.qryOwnerEnderecoIDCIDADE.AsInteger;
    DM.qryEnderecoLOGRADOURO.AsString := DM.qryOwnerEnderecoLOGRADOURO.AsString;
    DM.qryEnderecoNUMERO.AsString := DM.qryOwnerEnderecoNUMERO.AsString;
    DM.qryEnderecoBAIRRO.AsString := DM.qryOwnerEnderecoBAIRRO.AsString;
    DM.qryEnderecoCEP.AsString := DM.qryOwnerEnderecoCEP.AsString;
    DM.qryEndereco.Post;

    SQLString := Format(' UPDATE MLMCM SET IDENDERECO = %d WHERE IDMCM = %d ',[DM.qryEnderecoIDENDERECO.AsInteger, DM.qryMCMIDMCM.AsInteger]);

    DM.FDConnection.ExecSQL(SQLString);

    SQLString := Format( SQLMCM, [ quotedStr( '%' + MCMString + '%' ), strToIntDef(MCMString,0) ] );

    DM.qryMCM.Close;
    DM.qryMCM.SQL.Text := SQLString;
    DM.qryMCM.Open;

    DM.qryMCMEndereco.Close;
    DM.qryMCMEndereco.Open;

  end;
end;

procedure TfrmCadModulocker.SpeedButton2Click(Sender: TObject);
begin
  DM.qryOwner.Insert;
  edtRazaoSocial.SetFocus;
end;

procedure TfrmCadModulocker.SpeedButton3Click(Sender: TObject);
var
  frmModule: TfrmModule;
  SQLString : String;
  IDENDERECO : Integer;
  NRORDER : Integer;
const
  SQLINSPARAM : String = ' INSERT INTO MLPARAMETROOPERACIONAL (CHAVE,IDMCM,VALOR) select CHAVE,%d,VALOR from MLPARAMETROOPERACIONAL where IDMCM = 1060 ';
  SQLPARAM : String = 'select * from MLPARAMETROOPERACIONAL where IDMCM = %d';
begin
  if DM.qryMCM.State in [ dsInsert, dsEdit ] then
    DM.qryMCM.Post;

(*
    if DM.qryMCMEndereco.State in [ dsInsert ] then
    begin
      DM.qryMCMEndereco.Post;

      DM.qryAux.Close;
      DM.qryAux.Open('SELECT MAX(IDENDERECO) ID FROM MLENDERECO  ');
      IDENDERECO := DM.qryAux.FieldByName('ID').AsInteger
    end
    else
    begin
      if DM.qryMCMEndereco.State in [ dsEdit ] then
        DM.qryMCMEndereco.Post;

      IDENDERECO := DM.qryMCMEnderecoIDENDERECO.AsInteger;
    end;


    DM.qryMCMEndereco.Close;
    DM.qryMCMEndereco.Open;

    DM.qryMCM.Edit;
    DM.qryMCMIDENDERECO.AsInteger := IDENDERECO;
    DM.qryMCM.Post;

*)
  DM.qryAux.Close;
  DM.qryAux.SQL.Text := format( SQLPARAM, [ DM.qryMCMIDMCM.AsInteger ] );
  DM.qryAux.Open;

  if DM.qryAux.Eof and DM.qryAux.Bof then
  begin
    SQLString := format( SQLINSPARAM, [ DM.qryMCMIDMCM.AsInteger ] );
    DM.FDConnection.ExecSQL(SQLString);
  end;

  DM.qryAux.Close;
  DM.qryAux.SQL.Text := format( 'SELECT MAX(NRORDER) NRORDER FROM MLMODULE WHERE IDMCM = %d ', [ DM.qryMCMIDMCM.AsInteger ] );
  DM.qryAux.Open;

  NRORDER := DM.qryAux.FieldByName('NRORDER').AsInteger + 1;


  DM.qryModule.Insert;
  DM.qryModuleNRORDER.AsInteger := NRORDER;
  DM.qryModuleBRIDGEADDR.AsInteger := NRORDER;
//  DM.FDQueryModuleIDMCM.AsInteger := DM.FDQueryMCMIDMCM.AsInteger;
//  DM.FDQueryModuleIDTEMPLATEBOX.AsInteger := 1;
//  DM.FDQueryModule.Post;

  frmModule := TfrmModule.Create(nil);
  frmModule.ShowModal;
end;

procedure TfrmCadModulocker.SpeedButton4Click(Sender: TObject);
begin
  DM.qryOwner.Cancel;
end;

procedure TfrmCadModulocker.SpeedButton5Click(Sender: TObject);
begin
  if DM.qryOwnerEndereco.State in [ dsEdit, dsInsert] then
    DM.qryOwnerEndereco.Post;
  DM.qryOwnerIDENDERECO.AsInteger := DM.qryOwnerEnderecoIDENDERECO.AsInteger;
  DM.qryOwner.Post;
end;

procedure TfrmCadModulocker.SpeedButton6Click(Sender: TObject);
begin
  DM.qryMCMComplemento.Insert;
end;

procedure TfrmCadModulocker.SpeedButton7Click(Sender: TObject);
begin
  DM.qryMCMComplemento.Post;
  DM.qryMCMComplemento.Close;
  DM.qryMCMComplemento.Open;
end;

procedure TfrmCadModulocker.SpeedButton8Click(Sender: TObject);
begin
  DM.qryMCMComplemento.Cancel;
end;

procedure TfrmCadModulocker.SpeedButton9Click(Sender: TObject);
begin
  DM.qryMCMComplemento.Delete;
end;

end.
