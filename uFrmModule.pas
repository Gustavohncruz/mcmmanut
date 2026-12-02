unit uFrmModule;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons, Vcl.ExtCtrls, Vcl.StdCtrls,
  Vcl.DBCtrls, Vcl.Mask, Data.DB;

type
  TfrmModule = class(TForm)
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    DBEdit28: TDBEdit;
    Label35: TLabel;
    Label36: TLabel;
    DBEdit29: TDBEdit;
    Label1: TLabel;
    GroupBox1: TGroupBox;
    pnlSite: TPanel;
    DBLookupComboBox1: TDBLookupComboBox;
    dsModule: TDataSource;
    Label2: TLabel;
    DBEdit1: TDBEdit;
    dslstTemplateBox: TDataSource;
    procedure dsModuleDataChange(Sender: TObject; Field: TField);
    procedure SpeedButton1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmModule: TfrmModule;

implementation

uses uDM;

{$R *.dfm}

procedure TfrmModule.dsModuleDataChange(Sender: TObject; Field: TField);
Var
  Armario : TGroupBox;
  Box : TSpeedButton;
  Coluna1 : TPanel;
  Coluna2 : TPanel;
  i : integer;
  QtdArm : Integer;
  AlturaArmario : Integer;
  AlturaBOx : Integer;
  idxArm : Integer;
  TopColuna1 : Integer;
  TopColuna2 : Integer;
  Tag : Integer;
begin
  if not DM.qryModule.Active then exit;

  for I := 0 to pnlSite.ComponentCount-1 do
    pnlSite.Components[0].Free;

  pnlSite.Caption := '';

  QtdArm := 1;
  idxArm := 0;

  Tag := 1;

  if DM.qryTemplateBoxDetail.ParamByName('IDTEMPLATEBOX').AsInteger <> DM.qryModuleIDTEMPLATEBOX.AsInteger then
  begin
    DM.qryTemplateBoxDetail.Close;
    DM.qryTemplateBoxDetail.ParamByName('IDTEMPLATEBOX').AsInteger := DM.qryModuleIDTEMPLATEBOX.AsInteger;
    DM.qryTemplateBoxDetail.Open;
  end;

   // Disable Panel1 paint
  try
    SendMessage(pnlSite.Handle, WM_SETREDRAW, Integer(False), 0);
    pnlSite.DisableAlign;

//  DM.FDQueryModule.First;
//  while not DM.FDQueryModule.Eof do
  begin
    Armario := TGroupBox.Create(pnlSite);
    Armario.Parent := pnlSite;
    Armario.Caption := DM.qryModuleDSMODULE.AsString;
    Armario.Height := pnlSite.Height;
    Armario.Left := Trunc(idxArm * ( pnlSite.Width / QtdArm  ));
    idxArm := idxArm + 1;
    Armario.Top := 0;
//    Armario.Align := alLeft;
    Armario.Width := Trunc( pnlSite.Width / QtdArm  );

    AlturaArmario := Armario.Height;
    AlturaBox := Trunc(AlturaArmario/14);

    Coluna1 := TPanel.Create(Armario);
    Coluna1.Parent := Armario;
    Coluna1.Width  := Trunc( Armario.Width/2 );
    Coluna1.Height := Armario.Height;
    Coluna1.Top := 15;
    Coluna1.Left := 0;

    Coluna2 := TPanel.Create(Armario);
    Coluna2.Parent := Armario;
    Coluna2.Width  := Trunc( Armario.Width/2 );
    Coluna2.Height := Armario.Height;
    Coluna2.Top := 15;
    Coluna2.Left := Trunc( Armario.Width/2 );

    TopColuna1 := 0;
    TopColuna2 := 0;


    DM.qryTemplateBoxDetail.First;
    while not DM.qryTemplateBoxDetail.Eof do
    begin
      if DM.qryTemplateBoxDetailCOLUNA.AsInteger = 1 then
      begin
        Box := TSpeedButton.Create(Coluna1);
        Box.Parent := Coluna1;
        Box.Height := Trunc( ((DM.qryTemplateBoxDetailSLOT_FIM.AsInteger-DM.qryTemplateBoxDetailSLOT_INIC.AsInteger)+1) * AlturaBox);
        Box.Left := 0;
        Box.Top := TopColuna1;
        TopColuna1 := TopColuna1 + Box.Height;
      end
      else
      begin
        Box := TSpeedButton.Create(Coluna2);
        Box.Parent := Coluna2;
        Box.Height := Trunc( ((DM.qryTemplateBoxDetailSLOT_FIM.AsInteger-DM.qryTemplateBoxDetailSLOT_INIC.AsInteger)+1) * AlturaBox);
        Box.Left := 0;
        Box.Top := TopColuna2;
        TopColuna2 := TopColuna2 + Box.Height;
      end;
      if DM.qryTemplateBoxDetailORDEM.AsInteger = $FF then
      begin
        Box.Caption := 'MCM';
      end
      else
      begin
        Box.Caption := Tag.ToString;
        Tag := Tag + 1;
      end;
      Box.Width := Trunc( Armario.Width/2 );


//      Box.Align := alTop;

      Application.ProcessMessages;
      DM.qryTemplateBoxDetail.Next;
    end;

//    DM.FDQueryModule.Next;
  end;
  finally
    pnlSite.EnableAlign;
    // Enable Panel1 paint
    SendMessage(pnlSite.Handle, WM_SETREDRAW, Integer(True), 0);
    // Update client area
    RedrawWindow(pnlSite.Handle, nil, 0, RDW_INVALIDATE or RDW_UPDATENOW or RDW_ALLCHILDREN);
  end;

end;

procedure TfrmModule.FormShow(Sender: TObject);
begin
  DM.qrylstTemplateBox.Close;
  DM.qrylstTemplateBox.Open;
end;

procedure TfrmModule.SpeedButton1Click(Sender: TObject);
var
  TAG : Integer;
  SQLString : String;
const
  SQL_MAX_TAG : String =
    ' SELECT MAX(B.TAG) TAG ' +
    ' FROM MLBOX B WITH(NOLOCK) ' +
    ' JOIN MLUNIDADELOGICA UL WITH(NOLOCK) ON ( B.IDUNIDADELOGICA = UL.IDUNIDADELOGICA ) ' +
    ' JOIN MLMODULE MD WITH(NOLOCK) ON ( MD.IDMODULE = UL.IDMODULE ) ' +
    ' WHERE MD.IDMCM = %d AND B.TAG <> 255 ';
begin
  //
  DM.qryModuleBRIDGEADDR.AsInteger := DM.qryModuleNRORDER.AsInteger;
  DM.qryModule.Post;

  (*
  if (DM.qryGrupo.eof and DM.qryGrupo.Bof) then
  begin
    DM.qryGrupo.Insert;
    DM.qryGrupoDSGRUPOUSUARIO.AsString := DM.qryMCMDSMCM.AsString;
    DM.qryGrupo.Post;

    //SQLString := Format(' INSERT INTO MLOWNER_MLUNIDADELOGICA values (%d,%d) ',[DM.qryUnidadeLogicaIDUNIDADELOGICA.AsInteger,DM.qryOwnerIDOWNER.AsInteger]);
    //DM.FDConnection.ExecSQL(SQLString);

    {TODO : Inserir um usuário ADM}
    //DM.qryEndereco.Close;
    //DM.qryEndereco.Params.ParamByName('IDENDERECO').AsInteger := -1;
    //DM.qryEndereco.Open;

    //DM.qryEndereco.Insert;
    //DM.qryEnderecoIDCIDADE.AsInteger := DM.qryMCMEnderecoIDCIDADE.AsInteger;
    //DM.qryEnderecoLOGRADOURO.AsString := DM.qryMCMEnderecoLOGRADOURO.AsString;
    //DM.qryEnderecoNUMERO.AsString := DM.qryMCMEnderecoNUMERO.AsString;
    //DM.qryEnderecoBAIRRO.AsString := DM.qryMCMEnderecoBAIRRO.AsString;
    //DM.qryEnderecoCEP.AsString := DM.qryMCMEnderecoCEP.AsString;
    //DM.qryEndereco.Post;

    //DM.qryNewUser.Close;
    //DM.qryNewUser.Params.ParamByName('IDUSUARIO').AsInteger := -1;
    //DM.qryNewUser.Open;

    //DM.qryUsuario.Insert;
    //DM.qryUsuarioTELEFONE.AsString := IntToStr(Random(MAXINT));
    //DM.qryUsuario.Post;

    //SQLString := Format('INSERT INTO MLMCMPARAMETER (IDMCM, CHAVE, VALOR)  VALUES (%d, %s, 1440)',[DM.qryMCMIDMCM.AsInteger,Quotedstr('VALIDITY ADD USER TOKEN')]);
    //DM.FDConnection.ExecSQL(SQLString);

    //SQLString := Format('INSERT INTO MLMCMPARAMETER (IDMCM, CHAVE, VALOR)  VALUES (%d, %s, 1)',[DM.qryMCMIDMCM.AsInteger,Quotedstr('VIEW QRCODE')]);
    //DM.FDConnection.ExecSQL(SQLString);


    //SQLString := Format(' INSERT INTO MLUSUARIO_MLENDERECO VALUES (%d,%d,%d) ',
              //[DM.qryEnderecoIDENDERECO.AsInteger,DM.qryNewUserIDUSUARIO.AsInteger, DM.qryMCMIDMCM.AsInteger]);
    //DM.FDConnection.ExecSQL(SQLString);

    //DM.qryEnderecoUsuario.Insert;
    //DM.qryEnderecoUsuarioIDENDERECO.AsInteger := DM.qryEnderecoIDENDERECO.AsInteger;
    //DM.qryEnderecoUsuarioIDUSUARIO.AsInteger := DM.qryUsuarioIDUSUARIO.AsInteger;
    //DM.qryEnderecoUsuarioIDMCM.AsInteger := DM.qryMCMIDMCM.AsInteger;
    //DM.qryEnderecoUsuario.Post;

    //SQLString := Format(' INSERT INTO MLGRUPOUSUARIO_MLUSUARIO (IDGRUPOUSUARIO, IDUSUARIO, FLUSERADM ) VALUES (%d,%d,1) ',
              //[DM.qryGrupoIDGRUPOUSUARIO.AsInteger,  DM.qryNewUserIDUSUARIO.AsInteger]);
    //DM.FDConnection.ExecSQL(SQLString);

    {DM.qryGrupoUsuario_Usuario.Insert;
    DM.qryGrupoUsuario_UsuarioIDGRUPOUSUARIO.AsInteger := DM.qryGrupoIDGRUPOUSUARIO.AsInteger;
    DM.qryGrupoUsuario_UsuarioIDUSUARIO.AsInteger := DM.qryUsuarioIDUSUARIO.AsInteger;
    DM.qryGrupoUsuario_UsuarioFLUSERADM.AsString := '1';
    DM.qryGrupoUsuario_Usuario.Post;}

    {DM.qryMCMComplemento.First;
    while not DM.qryMCMComplemento.Eof do
    begin
      SQLString := Format(' INSERT INTO MLCOMPLEMENTO (IDENDERECO, IDTIPOCOMPLEMENTO) VALUES (%d,%d) ',
                [DM.qryEnderecoIDENDERECO.AsInteger,  DM.qryMCMComplementoIDTIPOCOMPLEMENTO.AsInteger]);
      DM.FDConnection.ExecSQL(SQLString);

      DM.qryMCMComplemento.Next;
    end;}



  end;*)

  DM.qryAux.Close;
  DM.qryAux.SQL.Text := Format(SQL_MAX_TAG,[DM.qryMCMIDMCM.AsInteger]);
  DM.qryAux.Open;
  TAG := DM.qryAux.FieldByName('TAG').AsInteger + 1;

  DM.qryTemplateBoxDetail.First;
  while not DM.qryTemplateBoxDetail.Eof do
  begin
    DM.qryBox.Insert;
    DM.qryBoxIDPARAMETRO.AsInteger := 1;
    DM.qryBoxIDUNIDADELOGICA.AsInteger := DM.qryModule.RecordCount;
    DM.qryBoxIDTAMANHOBOX.AsInteger := DM.qryTemplateBoxDetailIDTAMANHOBOX.AsInteger;
    DM.qryBoxLINHA.AsInteger := DM.qryTemplateBoxDetailLINHA.AsInteger;
    DM.qryBoxCOLUNA.AsInteger := DM.qryTemplateBoxDetailCOLUNA.AsInteger;
    DM.qryBoxNUMERO.AsInteger := DM.qryTemplateBoxDetailORDEM.AsInteger;
    DM.qryBoxIDTEMPLATEBOXDETAIL.AsInteger := DM.qryTemplateBoxDetailIDTEMPLATEBOXDETAIL.AsInteger;

    if DM.qryTemplateBoxDetailCHANNEL.AsInteger = 255 then
      DM.qryBoxTAG.AsInteger := 255
    else
    begin
      DM.qryBoxTAG.AsInteger := TAG;
      TAG := TAG + 1;
    end;

    DM.qryBox.Post;
    DM.qryTemplateBoxDetail.Next;
  end;

  Close;

end;

end.
