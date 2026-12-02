unit ufrmModulocker;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.StdCtrls, Vcl.Mask, Vcl.Buttons,
  Vcl.Menus,FireDAC.Comp.Client, JvExStdCtrls, JvCombobox, JvDBCombobox, System.StrUtils;

type
  TfrmModulocker = class(TForm)
    dsMCM: TDataSource;
    PopupMenuEncomendas: TPopupMenu;
    FinalizarTransao1: TMenuItem;
    PopupMenuUsuarios: TPopupMenu;
    InativarUsuario1: TMenuItem;
    AtivaUsuario1: TMenuItem;
    pnlTitulo: TPanel;
    pgcModulocker: TPageControl;
    tsPesquisa: TTabSheet;
    dbgPesquisa: TDBGrid;
    Panel4: TPanel;
    edtPesquisar: TEdit;
    btnPesquisar: TSpeedButton;
    tsManutencao: TTabSheet;
    pcDetalhe: TPageControl;
    tsOwner: TTabSheet;
    Label15: TLabel;
    Label16: TLabel;
    edtRazaoSocial: TDBEdit;
    GroupBox9: TGroupBox;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label22: TLabel;
    Label32: TLabel;
    DBEdit39: TDBEdit;
    DBEdit40: TDBEdit;
    DBEdit41: TDBEdit;
    DBEdit42: TDBEdit;
    DBLookupComboBox2: TDBLookupComboBox;
    tsMCM: TTabSheet;
    pgComplementos: TPageControl;
    tsArmario: TTabSheet;
    tsUsuario: TTabSheet;
    Panel3: TPanel;
    pnlSite: TPanel;
    DBGrid7: TDBGrid;
    Panel5: TPanel;
    Label26: TLabel;
    Label21: TLabel;
    Label25: TLabel;
    Label28: TLabel;
    Label30: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    pnSite: TPanel;
    Label27: TLabel;
    Label33: TLabel;
    edtSite: TDBEdit;
    DBEdit25: TDBEdit;
    DBEdit19: TDBEdit;
    DBEdit15: TDBEdit;
    DBEdit16: TDBEdit;
    DBEdit18: TDBEdit;
    DBEdit23: TDBEdit;
    DBEdit24: TDBEdit;
    DBEdit28: TDBEdit;
    DBEdit29: TDBEdit;
    DBEdit30: TDBEdit;
    DBEdit31: TDBEdit;
    btnIncluir: TBitBtn;
    btnCancelar: TBitBtn;
    btnExcluir: TBitBtn;
    btnSair: TBitBtn;
    Panel6: TPanel;
    btnPesqUsuarios: TSpeedButton;
    edPesqUsuarios: TEdit;
    btnSalvar: TBitBtn;
    sbPesquisa: TStatusBar;
    sbUsuario: TStatusBar;
    dsOwnerEndereco: TDataSource;
    dsOwner: TDataSource;
    dsInstall: TDataSource;
    dsModule: TDataSource;
    dsBox: TDataSource;
    dsUsuario: TDataSource;
    dsMCMEndereco: TDataSource;
    dsMCMComplemento: TDataSource;
    dsCidade: TDataSource;
    DBLookupComboBox5: TDBLookupComboBox;
    Label47: TLabel;
    dsIntegrador: TDataSource;
    DBLookupComboBox6: TDBLookupComboBox;
    Label48: TLabel;
    dsSTMCM: TDataSource;
    Label20: TLabel;
    Label23: TLabel;
    DBLookupComboBox4: TDBLookupComboBox;
    Label24: TLabel;
    DBLookupComboBox7: TDBLookupComboBox;
    DBLookupComboBox8: TDBLookupComboBox;
    Label29: TLabel;
    Label31: TLabel;
    DBLookupComboBox9: TDBLookupComboBox;
    dsTipoComplemento: TDataSource;
    Panel7: TPanel;
    SpeedButton4: TSpeedButton;
    SpeedButton9: TSpeedButton;
    btnExcluirArmario: TSpeedButton;
    SpeedButton11: TSpeedButton;
    tsParametro: TTabSheet;
    pnlPesqParametro: TPanel;
    btnPesqParametro: TSpeedButton;
    edPesqParametro: TEdit;
    dbgPesqParametro: TDBGrid;
    dsMCMParameter: TDataSource;
    tsEncomenda: TTabSheet;
    tsUltComunicacao: TTabSheet;
    DBGrid12: TDBGrid;
    GroupBox3: TGroupBox;
    grdEncomendas: TDBGrid;
    GroupBox7: TGroupBox;
    DBGrid10: TDBGrid;
    GroupBox8: TGroupBox;
    DBGrid11: TDBGrid;
    GroupBox6: TGroupBox;
    Label34: TLabel;
    DBEdit17: TDBEdit;
    DBEdit20: TDBEdit;
    Label40: TLabel;
    DBEdit21: TDBEdit;
    Label46: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    Label49: TLabel;
    Label50: TLabel;
    DBEdit22: TDBEdit;
    GroupBox10: TGroupBox;
    SpeedButton12: TSpeedButton;
    SpeedButton13: TSpeedButton;
    SpeedButton14: TSpeedButton;
    SpeedButton15: TSpeedButton;
    DBGrid2: TDBGrid;
    DBComboBox2: TDBComboBox;
    sbParametro: TStatusBar;
    edOwnerCNPJ: TEdit;
    dsEndereco: TDataSource;
    dsEnderecoUsuario: TDataSource;
    lblValidade: TLabel;
    dsParceiro: TDataSource;
    dsModalidade: TDataSource;
    dsTipoContrato: TDataSource;
    dsTipoPortaria: TDataSource;
    btnCopiar: TBitBtn;
    dsSimNao: TDataSource;
    DBLookupComboBox10: TDBLookupComboBox;
    dsComplementoUsuario: TDataSource;
    DBEdit1: TDBEdit;
    Label1: TLabel;
    GroupBox1: TGroupBox;
    dbgModelo: TDBGrid;
    DBLookupComboBox: TDBLookupComboBox;
    dbgBox: TDBGrid;
    GroupBox2: TGroupBox;
    btEditar: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    sbAdicionaItem: TSpeedButton;
    DBGrid3: TDBGrid;
    dsOwnerComplemento: TDataSource;
    DBLookupComboBox11: TDBLookupComboBox;
    Label2: TLabel;
    DBLookupComboBox12: TDBLookupComboBox;
    Label3: TLabel;
    DBLookupComboBox3: TDBLookupComboBox;
    Label4: TLabel;
    DBLookupComboBox13: TDBLookupComboBox;
    dsParametroEntregador: TDataSource;
    dsParametroSirene: TDataSource;
    dsParametroTipoEntrega: TDataSource;
    dsEntregador: TDataSource;
    dsSirene: TDataSource;
    dsTipoEntrega: TDataSource;
    btnBox: TButton;
    tsParametroOperacional: TTabSheet;
    Panel1: TPanel;
    btnPesqParametroOperacional: TSpeedButton;
    edPesqParametroOperacional: TEdit;
    dbgPesqParametroOperacional: TDBGrid;
    sbParametroOperacional: TStatusBar;
    dsParametroOperacional: TDataSource;
    btnDelIntegrador: TSpeedButton;
    Label5: TLabel;
    DBLookupComboBox14: TDBLookupComboBox;
    dsParametroQrCode: TDataSource;
    dsNotifMCM: TDataSource;
    PopupMenu1: TPopupMenu;
    EnviarAtualizaodeUsurios1: TMenuItem;
    EnviarAtualizaodeConfigurao1: TMenuItem;
    EnviarReset1: TMenuItem;
    Panel2: TPanel;
    btnUltimaComunicacao: TSpeedButton;
    edPesqUltimaComunicacao: TEdit;
    Label6: TLabel;
    DBLookupComboBox15: TDBLookupComboBox;
    procedure dbgPesquisaDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure SpeedButton2Click(Sender: TObject);
    procedure sbAdicionaItemClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnPesquisarClick(Sender: TObject);
    procedure edtPesquisarKeyPress(Sender: TObject; var Key: Char);
    procedure SpeedButton7Click(Sender: TObject);
    procedure SpeedButton8Click(Sender: TObject);
    procedure btEditarClick(Sender: TObject);
    procedure dbgBoxColExit(Sender: TObject);
    procedure dbgBoxKeyPress(Sender: TObject; var Key: Char);
    procedure DBLookupComboBoxExit(Sender: TObject);
    procedure FinalizarTransao1Click(Sender: TObject);
    procedure InativarUsuario1Click(Sender: TObject);
    procedure AtivaUsuario1Click(Sender: TObject);
    procedure grdUsuarioTitleClick(Column: TColumn);
    procedure grdEncomendasTitleClick(Column: TColumn);
    procedure dbgPesquisaDblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure pgcModulockerChange(Sender: TObject);
    procedure dsMCMStateChange(Sender: TObject);
    procedure pgComplementosChange(Sender: TObject);
    procedure edPesqUsuariosKeyPress(Sender: TObject; var Key: Char);
    procedure btnPesqUsuariosClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure edtRazaoSocialExit(Sender: TObject);
    procedure sbAdicionaItemMCMClick(Sender: TObject);
    procedure btDeletarClick(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure btnPesqParametroClick(Sender: TObject);
    procedure dbgPesqParametroDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid7DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure edOwnerCNPJExit(Sender: TObject);
    procedure DBEdit42Exit(Sender: TObject);
    procedure DBEdit23Exit(Sender: TObject);
    procedure pcDetalheChange(Sender: TObject);
    procedure SpeedButton15Click(Sender: TObject);
    procedure SpeedButton12Click(Sender: TObject);
    procedure SpeedButton13Click(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure dsModuleDataChange(Sender: TObject; Field: TField);
    procedure btnBoxClick(Sender: TObject);
    procedure dsParametroEntregadorDataChange(Sender: TObject; Field: TField);
    procedure dsParametroSireneDataChange(Sender: TObject; Field: TField);
    procedure dsParametroTipoEntregaDataChange(Sender: TObject; Field: TField);
    procedure btnSairClick(Sender: TObject);
    procedure btnPesqParametroOperacionalClick(Sender: TObject);
    procedure btnDelIntegradorClick(Sender: TObject);
    procedure dsParametroQrCodeDataChange(Sender: TObject; Field: TField);
    procedure DBEdit30Exit(Sender: TObject);
    procedure dsParametroEntregadorStateChange(Sender: TObject);
    procedure dsParametroSireneStateChange(Sender: TObject);
    procedure dsParametroTipoEntregaStateChange(Sender: TObject);
    procedure dsParametroQrCodeStateChange(Sender: TObject);
    procedure dbgPesquisaTitleClick(Column: TColumn);
    procedure EnviarAtualizaodeUsurios1Click(Sender: TObject);
    procedure EnviarAtualizaodeConfigurao1Click(Sender: TObject);
    procedure EnviarReset1Click(Sender: TObject);
    procedure btnUltimaComunicacaoClick(Sender: TObject);
    procedure btnExcluirArmarioClick(Sender: TObject);
    procedure DBGrid12DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
  private
    { Private declarations }
    procedure UpdateStateBtn;
    procedure CreateModulocker;
    procedure ValidadeCredencial;
    function ValidarCampoObrigatorio: Boolean;
  public
    procedure FilterMCM( Filter : String );
    procedure FilterUser( Filter : String );
    procedure AlteraStatusUsuario(Status : Integer);
    { Public declarations }
  end;

var
  frmModulocker: TfrmModulocker;

implementation

{$R *.dfm}
uses uDM, uMCMCad, uFrmBussinessModel, ufrmLog, util, uFrmModule;

procedure TfrmModulocker.AlteraStatusUsuario(Status: Integer);
var
  SQLString : String;

const
  SQL_INSERT_MLTASKQUEUE : String =
    ' INSERT INTO MLQUEUECMD ( DTCMD, STCMD, URL, BODY, HEADER, HOST ) ' +
    ' VALUES ( GETDATE(), %d, %s, %s, %s, %s ); ';

begin
  (*SQLString := Format(' update MLGRUPOUSUARIO_MLUSUARIO SET STUSUARIO = %d where IDGRUPOUSUARIO = %d AND IDUSUARIO = %d ',
                [  Status, grdGrupoUsuario.DataSource.DataSet.FieldByName('IDGRUPOUSUARIO').AsInteger, grdUSuario.DataSource.DataSet.FieldByName('IDUSUARIO').AsInteger ]);
  DM.FDConnection.ExecSQL( SQLString  );

  SQLString := Format(' update MLUSUARIO SET DTUPDATE = GETUTCDATE() where IDUSUARIO = %d ',[grdUSuario.DataSource.DataSet.FieldByName('IDUSUARIO').AsInteger]);
  DM.FDConnection.ExecSQL( SQLString  );

  SQLString := Format(SQLString,[
    0,
    Format('/action/v1/%d',[ DM.qryMCM.FieldByName('IDMCM').AsInteger ]),
    Format('{"tid": %d,"action":0,"args":{}}',[ Random(MAXINT) ]),
    'token=0123456789ABCDEF',
    DM.qryMCM.FieldByName('IP').AsString
  ] );
  DM.FDConnection.ExecSQL( SQLString  );
  grdUsuario.DataSource.DataSet.Close;
  grdUsuario.DataSource.DataSet.Open;*)
end;

procedure TfrmModulocker.AtivaUsuario1Click(Sender: TObject);
begin
  AlteraStatusUsuario(0);
end;

procedure TfrmModulocker.btDeletarClick(Sender: TObject);
var qry: TFDQuery;
begin
  if Application.MessageBox(PChar('Deseja realmente excluir o complemento "'+dm.qryMCMComplementoDSCOMPLEMENTO.AsString+'" ?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  try
    qry := TFDQuery.Create(nil);
    qry.Data := DM.qryMCMComplemento;

    DM.qryMCMComplemento.DisableControls;
    DM.qryMCMComplemento.Delete;

    DM.qryMCMComplemento.First;
    while not DM.qryMCMComplemento.Eof do
    begin
      if ((DM.qryMCMComplementoORDEM.AsInteger > 1) and ( not qry.Locate('ORDEM', DM.qryMCMComplementoORDEM.AsInteger -1,[]))) then
      begin
        DM.qryMCMComplemento.Edit;
        DM.qryMCMComplementoORDEM.AsInteger := DM.qryMCMComplementoORDEM.AsInteger -1;
        DM.qryMCMComplemento.Post;
      end;

      DM.qryMCMComplemento.Next;
    end;
  finally
    qry.Free;
    DM.qryMCMComplemento.EnableControls;
  end;

end;

procedure TfrmModulocker.btnBoxClick(Sender: TObject);
var cUrl, cBody: string;
nBox: Integer;
begin
  nBox := StrToInt(SoNumero(btnBox.Caption));

  if Application.MessageBox(PChar('Deseja realmente normalizar o Box '+IntToStr(nBox)+' as alterações realizadas?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  cUrl := Format('/command/v1/%d',[ DM.qryMCMIDMCM.AsInteger ]);
  cBody := Format('{"tid": %d,"command":7,"args":{"box": %d}}',[ Random(MAXINT),nBox ]);

  SendCommand(DM.qryMCMIP.AsString, cUrl, cBody, 2,DM.qryMCMIDMCM.AsInteger);

  Application.MessageBox(PChar('Comando enviado com sucesso'), 'Sucesso', MB_OK + MB_OK);
end;

procedure TfrmModulocker.btnCancelarClick(Sender: TObject);
begin
  if Application.MessageBox(PChar('Deseja cancelar as alterações realizadas?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  try
    Screen.Cursor := crHourGlass;

    if DM.qryOwner.ChangeCount > 0 then
      DM.qryOwner.CancelUpdates;

    if DM.qryOwnerEndereco.ChangeCount > 0 then
      DM.qryOwnerEndereco.CancelUpdates;

    if DM.qryInstall.ChangeCount > 0 then
      DM.qryInstall.CancelUpdates;

    if DM.qryMCM.ChangeCount > 0 then
      DM.qryMCM.CancelUpdates;

    if DM.qryMCMEndereco.ChangeCount > 0 then
      DM.qryMCMEndereco.CancelUpdates;

    if DM.qryMCMComplemento.ChangeCount > 0 then
      DM.qryMCMComplemento.CancelUpdates;

    if DM.qryMCMParameter.ChangeCount > 0 then
      DM.qryMCMParameter.CancelUpdates;

    if DM.qryModule.ChangeCount > 0 then
      DM.qryModule.CancelUpdates;

    if DM.qryUnidadeLogica.ChangeCount > 0 then
      DM.qryUnidadeLogica.CancelUpdates;

    if DM.qryBox.ChangeCount > 0 then
      DM.qryBox.CancelUpdates;

    if DM.qryUsuario.ChangeCount > 0 then
      DM.qryUsuario.CancelUpdates;

    if DM.qryGrupoBackOffice.ChangeCount > 0 then
      DM.qryGrupoBackOffice.CancelUpdates;

    if DM.qryEnderecoUsuario.ChangeCount > 0 then
      DM.qryEnderecoUsuario.CancelUpdates;

    if DM.qryEnderecoUsuarioMCM.ChangeCount > 0 then
      DM.qryEnderecoUsuarioMCM.CancelUpdates;

    if DM._lInsert then
    begin
      pcDetalhe.ActivePage := tsOwner;
      pgcModulocker.ActivePage := tsPesquisa;
      //pgcModulockerChange(Sender);
    end;
  finally
    Screen.Cursor := crDefault;
    DM._lInsert := False;
    UpdateStateBtn;
  end;
end;

procedure TfrmModulocker.btnDelIntegradorClick(Sender: TObject);
begin
  DM.qryInstall.Edit;
  DM.qryInstallIDINTEGRADOR.AsVariant := null;
  DM.qryInstall.Post;
end;

procedure TfrmModulocker.btnExcluirClick(Sender: TObject);
var nQtdeErros: Integer;
 conn: TFDConnection;
  qry: TFDQuery;
begin
  if DM.qryPesquisa.IsEmpty then
    Exit;

  if Application.MessageBox(PChar('Deseja realmente excluir esse Modulocker?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  if Application.MessageBox(PChar('Todos os relacionamentos vinculados a esse Modulocker serão apagados, deseja realmente prosseguir?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  try
    Screen.Cursor := crHourGlass;

    conn := CreateFDConnection();
    qry := CreateFDQuery(conn);

    conn.StartTransaction;
    qry.Close;
    qry.SQL.Text :=
      ' DECLARE @IDENDERECO INT '+
      ' DECLARE @IDINSTALL INT '+
      ' SELECT @IDENDERECO=IDENDERECO,@IDINSTALL=IDINSTALL FROM MLMCM WITH(NOLOCK) WHERE IDMCM IN('+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+') '+
      ' DELETE FROM MLPARAMETROOPERACIONAL WHERE IDMCM IN('+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+') '+
      ' DELETE FROM MLNOTIFMCM WHERE IDMCM IN('+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+') '+
      ' DELETE FROM MLMCMPARAMETER WHERE IDMCM IN('+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+') '+
      ' DELETE FROM MLMCM_MLTIPOCOMPLEMENTO WHERE IDMCM IN('+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+') '+
      ' DELETE FROM MLGRUPOUSUARIO_MLUSUARIO WHERE IDGRUPOUSUARIO IN( SELECT IDGRUPOUSUARIO FROM MLGRUPOUSUARIO WITH(NOLOCK) WHERE DSGRUPOUSUARIO IN (SELECT DSMCM FROM MLMCM WHERE IDMCM IN('+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+'))) '+
      ' DELETE FROM MLGRUPOUSUARIO WHERE DSGRUPOUSUARIO IN( SELECT DSMCM FROM MLMCM WHERE IDMCM IN('+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+') ) '+
      ' DELETE FROM MLGRUPOUSUARIOBACKOFFICE_MLUSUARIOOFFICE WHERE IDGRUPOUSUARIO IN( SELECT IDGRUPOUSUARIO FROM MLGRUPOUSUARIOBACKOFFICE WITH(NOLOCK) WHERE DSGRUPO IN (SELECT DSMCM FROM MLMCM WHERE IDMCM IN('+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+'))) '+
      ' DELETE FROM MLGRUPOUSUARIOBACKOFFICE WHERE DSGRUPO IN( SELECT DSMCM FROM MLMCM WHERE IDMCM IN('+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+') ) '+
      ' DELETE FROM MLBOX WHERE IDUNIDADELOGICA IN( SELECT IDUNIDADELOGICA FROM MLUNIDADELOGICA WITH(NOLOCK) WHERE IDMODULE IN( SELECT IDMODULE FROM MLMODULE WITH(NOLOCK) WHERE IDMCM = '+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+')) '+
      ' DELETE FROM MLOWNER_MLUNIDADELOGICA WHERE IDUNIDADELOGICA IN( SELECT IDUNIDADELOGICA FROM MLUNIDADELOGICA WITH(NOLOCK) WHERE IDMODULE IN( SELECT IDMODULE FROM MLMODULE WITH(NOLOCK) WHERE IDMCM = '+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+')) '+
      ' DELETE FROM MLUNIDADELOGICA WHERE IDMODULE IN( SELECT IDMODULE FROM MLMODULE WITH(NOLOCK) WHERE IDMCM = '+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+') '+
      ' DELETE FROM MLMODULE WHERE IDMCM IN('+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+') '+
      ' DELETE FROM MLUSUARIO_MLENDERECO WHERE IDMCM IN('+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+') '+
      ' DELETE FROM MLOWNER_MLTIPOCOMPLEMENTO WHERE IDOWNER = (SELECT IDOWNER FROM MLOWNER WHERE RAZAOSOCIAL IN(SELECT DSMCM FROM MLMCM WHERE IDMCM IN('+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+'))) '+
      ' DELETE FROM MLOWNER WHERE RAZAOSOCIAL IN(SELECT DSMCM FROM MLMCM WHERE IDMCM IN('+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+')) '+
      ' DELETE FROM MLMCM WHERE IDMCM IN('+IntToStr( DM.qryPesquisaIDMCM.AsInteger)+') '+
      ' DELETE FROM MLINSTALL WHERE IDINSTALL = @IDINSTALL '+
      ' DELETE FROM MLCOMPLEMENTO WHERE IDENDERECO = @IDENDERECO '+
      ' DELETE FROM MLENDERECO WHERE IDENDERECO = @IDENDERECO ';

    try
      qry.ExecSQL;
      conn.Commit;
      Application.MessageBox(PChar('Registro excluido com sucesso'), 'Sucesso', MB_OK + MB_OK);

      pgcModulocker.ActivePage := tsPesquisa;
      pgcModulockerChange(Sender);
      btnPesquisarClick(Sender);
    except
      on e: Exception do
      begin
        conn.Rollback;
        Application.MessageBox(PChar(e.Message), 'Aviso', MB_OK + MB_OK);
      end;
    end;
  finally
    FreeAndNil( qry );
    conn.Close;
    FreeAndNil( conn );
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmModulocker.btnIncluirClick(Sender: TObject);
const cSQL_PARAMETRO_OPERACIONAL = 'SELECT CHAVE,VALOR FROM MLPARAMETROOPERACIONAL WITH(NOLOCK) WHERE IDMCM = 1060';
begin
  DM._lInsert := True;

  pgcModulocker.ActivePage := tsManutencao;
  pcDetalhe.ActivePage := tsOwner;
  pgComplementos.ActivePage := tsArmario;
  pgcModulockerChange(Sender);

  DM.qryOwner.Insert;
  DM.qryOwnerEndereco.Insert;
  DM.qryInstall.Insert;
  DM.qryMCM.Insert;
  //DM.qryModule.Insert;
  //DM.qryUnidadeLogica.Insert;

  //DM.qryMCMEndereco.Insert;
  //DM.qryMCMComplemento.Insert;

  DM.qryMCMParameter.Insert;
  DM.qryMCMParameterIDMCM.AsInteger := DM.qryMCMIDMCM.AsInteger;
  DM.qryMCMParameterCHAVE.AsString := 'VALIDITY ADD USER TOKEN';
  DM.qryMCMParameterVALOR.AsString := '1440';
  DM.qryMCMParameter.Post;

  DM.qryMCMParameter.Insert;
  DM.qryMCMParameterIDMCM.AsInteger := DM.qryMCMIDMCM.AsInteger;
  DM.qryMCMParameterCHAVE.AsString := 'VIEW QRCODE';
  DM.qryMCMParameterVALOR.AsString := '1';
  DM.qryMCMParameter.Post;

  //DM.qryEndereco.Insert;

  DM.qryUsuario.Insert;
  DM.qryUsuarioTELEFONE.AsString := IntToStr(Random(MAXINT));
  DM.qryUsuarioSTUSUARIO.AsInteger := 0;
  DM.qryUsuarioFLCADEIRANTE.AsInteger := 0;
  DM.qryUsuario.Post;

  DM.qryAux.Close;
  DM.qryAux.SQL.Text := cSQL_PARAMETRO_OPERACIONAL;
  DM.qryAux.Open;

  DM.qryAux.First;
  while not DM.qryAux.Eof do
  begin
    DM.qryParametroOperacional.Insert;
    DM.qryParametroOperacionalCHAVE.AsString := DM.qryAux.FieldByName('CHAVE').AsString;
    DM.qryParametroOperacionalVALOR.AsString := DM.qryAux.FieldByName('VALOR').AsString;
    DM.qryParametroOperacionalIDMCM.AsInteger := DM.qryMCMIDMCM.AsInteger;
    DM.qryParametroOperacional.Post;
    DM.qryAux.Next;
  end;
end;

procedure TfrmModulocker.btnPesqParametroClick(Sender: TObject);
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
                        [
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

procedure TfrmModulocker.btnPesqParametroOperacionalClick(Sender: TObject);
var cWhere : String;
begin
  try
    Screen.Cursor := crHourGlass;

    if Trim( edPesqParametroOperacional.Text ) = '' then
    begin
      DM.qryMCMParameter.Filter := '';
      DM.qryMCMParameter.Filtered := False;
      Exit;
    end;

    cWhere :=
      '     (CHAVE LIKE %s ) OR '+
      '     (VALOR LIKE %s ) ';

      cWhere := Format( cWhere,
                        [
                          quotedStr( '%' + edPesqParametroOperacional.Text + '%' ),
                          quotedStr( '%' + edPesqParametroOperacional.Text + '%' )
                        ] );

    DM.qryParametroOperacional.DisableControls;
    DM.qryParametroOperacional.Filter := cWhere;
    DM.qryParametroOperacional.Filtered := True;
  finally
    DM.qryParametroOperacional.First;
    DM.qryParametroOperacional.EnableControls;
    sbParametro.Panels[0].Text := 'Quantidade de Registros: '+ IntToStr(DM.qryParametroOperacional.RowsAffected);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmModulocker.btnPesquisarClick(Sender: TObject);
begin
  FilterMCM(edtPesquisar.Text);
end;

procedure TfrmModulocker.btnPesqUsuariosClick(Sender: TObject);
begin
  FilterUser(edPesqUsuarios.Text);
end;

procedure TfrmModulocker.btnSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmModulocker.btnSalvarClick(Sender: TObject);
var nQtdeErros: Integer;
    cMsgErro: string;
    cUrl, cBody: string;

begin
  if Application.MessageBox(PChar('Deseja salvar as alterações realizadas?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  if ValidarCampoObrigatorio = False then
    Exit;

  try
    Screen.Cursor := crHourGlass;

    if DM.qryOwner.State in[dsEdit,dsInsert] then
      DM.qryOwner.Post;

    if DM.qryInstall.State in[dsEdit,dsInsert] then
      DM.qryInstall.Post;

    if dsMCM.State in[dsEdit,dsInsert] then
      DM.qryMCM.Post;

    if DM.qryModule.State in[dsEdit,dsInsert] then
      DM.qryModule.Post;

    if DM.qryUnidadeLogica.State in[dsEdit,dsInsert] then
      DM.qryUnidadeLogica.Post;

    if DM.qryMCMComplemento.State in[dsEdit,dsInsert] then
      DM.qryMCMComplemento.Post;

    {if DM.qryOwnerEndereco.State in[dsEdit,dsInsert] then
      DM.qryOwnerEndereco.Post;}

    if DM.qryMCMEndereco.State in[dsEdit,dsInsert] then
      DM.qryMCMEndereco.Post;

    if DM.qryBox.State in[dsEdit,dsInsert] then
      DM.qryBox.Post;

    if DM.qryUsuario.State in[dsEdit,dsInsert] then
      DM.qryUsuario.Post;

    if DM.qryParametroTipoEntrega.State in[dsEdit,dsInsert] then
      DM.qryParametroTipoEntrega.Post;

    if DM.qryParametroQrCode.State in[dsEdit,dsInsert] then
      DM.qryParametroQrCode.Post;

    if DM.qryParametroSirene.State in[dsEdit,dsInsert] then
      DM.qryParametroSirene.Post;

    if DM.qryParametroEntregador.State in[dsEdit,dsInsert] then
      DM.qryParametroEntregador.Post;

    DM.FDConnection.StartTransaction;
    nQtdeErros := 0;

    try
      if DM.qryMCMEndereco.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryMCMEndereco.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar MCMEndereco.');

        DM.qryMCMEndereco.CommitUpdates;
      end;

      if DM.qryOwnerEndereco.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryOwnerEndereco.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar OwnerEndereco.');

        DM.qryOwnerEndereco.CommitUpdates;
      end;

      if DM.qryOwner.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryOwner.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar Owner.');

        DM.qryOwner.CommitUpdates;
      end;

      {if DM.qryOwnerComplemento.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryOwnerComplemento.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar OwnerComplemento.');

        DM.qryOwnerComplemento.CommitUpdates;
      end;}

      if DM.qryInstall.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryInstall.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar Install.');

        DM.qryInstall.CommitUpdates;
      end;

      if DM.qryMCM.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryMCM.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar MCM.');

        DM.qryMCM.CommitUpdates;
      end;

      if DM.qryMCMComplemento.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryMCMComplemento.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar MCMComplemento.');

        DM.qryMCMComplemento.CommitUpdates;
      end;

      if DM.qryModule.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryModule.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar Module.');

        DM.qryModule.CommitUpdates;
      end;

      if DM.qryUnidadeLogica.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryUnidadeLogica.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar UnidadeLogica.');

        DM.qryUnidadeLogica.CommitUpdates;
      end;

      if DM.qryMCMParameter.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryMCMParameter.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar MCMParameter.');

        DM.qryMCMParameter.CommitUpdates;
      end;

      DM.qryBox.DisableControls;
      DM.qryBox.Filtered := False;
      DM.qryBox.Filter := '';
      DM.qryBox.EnableControls;

      if DM.qryBox.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryBox.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar Box.');

        DM.qryBox.CommitUpdates;
      end;

      DM.qryUsuario.DisableControls;
      DM.qryUsuario.Filtered := False;
      DM.qryUsuario.Filter := '';
      DM.qryUsuario.EnableControls;

      if DM.qryUsuario.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryUsuario.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar Usuario.');

        DM.qryUsuario.CommitUpdates;
      end;

      if DM.qryEnderecoUsuario.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryEnderecoUsuario.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar Endereço do Usuario.');

        DM.qryEnderecoUsuario.CommitUpdates;
      end;

      if DM.qryEnderecoUsuarioMCM.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryEnderecoUsuarioMCM.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar Endereço/MCM Usuario.');

        DM.qryEnderecoUsuarioMCM.CommitUpdates;
      end;

      DM.qryComplementoUsuario.DisableControls;
      DM.qryComplementoUsuario.Filtered := False;
      DM.qryComplementoUsuario.Filter := '';
      DM.qryComplementoUsuario.EnableControls;

      if DM.qryComplementoUsuario.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryComplementoUsuario.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar Complemento Usuario.');

        DM.qryComplementoUsuario.CommitUpdates;
      end;

      if DM.qryGrupo.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryGrupo.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar Grupo.');

        DM.qryGrupo.CommitUpdates;
      end;

      if DM.qryGrupoBackOffice.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryGrupoBackOffice.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar Grupo BackOffice.');

        DM.qryGrupoBackOffice.CommitUpdates;
      end;

      if DM.qryGrupoUsuario_Usuario.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryGrupoUsuario_Usuario.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar GrupoUsuario_Usuario.');

        DM.qryGrupoUsuario_Usuario.CommitUpdates;
      end;

      if DM.qryOwner_UnidadeLogica.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryOwner_UnidadeLogica.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar Owner_UnidadeLogica.');

        DM.qryOwner_UnidadeLogica.CommitUpdates;
      end;

      DM.qryParametroOperacional.DisableControls;
      DM.qryParametroOperacional.Filtered := False;
      DM.qryParametroOperacional.Filter := '';
      DM.qryParametroOperacional.EnableControls;

      if DM.qryParametroOperacional.ChangeCount > 0 then
      begin
        nQtdeErros := DM.qryParametroOperacional.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar ParametroOperacional.');

        DM.qryParametroOperacional.CommitUpdates;
      end;
    except
      on e: Exception do
      begin
        DM.FDConnection.Rollback;
        cMsgErro := e.Message;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
    if nQtdeErros = 0 then
    begin
      DM.FDConnection.Commit;
      DM._lInsert := False;
      Application.MessageBox(PChar('Registro salvo com sucesso'), 'Sucesso', MB_OK + MB_OK);

      try
        Screen.Cursor := crHourGlass;

        if ((DM.qryMCMIP.AsString <> '') and (DM.qryMCMIP.AsString <> '0.0.0.0')) then
        begin
          //cUrl := Format('/action/v1/%d',[ DM.qryMCMIDMCM.AsInteger ]);
          cUrl := '/v1/mlproxy/action';
          cBody := Format('{"tid": %d,"action":5,"args":{}}',[ Random(MAXINT) ]);

          SendCommand(DM.qryMCMIP.AsString, cUrl, cBody,2,DM.qryMCMIDMCM.AsInteger);
        end;
      finally
        Screen.Cursor := crDefault;
      end;

      //if (DM.qryMCMFLBLOCKCADEIRANTE.AsInteger <> FLBLOCKCADEIRANTEOLD) and DM.qryMCMFLBLOCKCADEIRANTE.AsInteger = 1 then
      begin

      end;

      if DM._lInsert then
      begin
        pgcModulocker.ActivePage := tsPesquisa;
        pgcModulockerChange(Sender);
        btnPesquisarClick(Sender);
      end;
    end
    else
      Application.MessageBox(PChar(cMsgErro), 'Aviso', MB_OK + MB_OK);
  end;
end;

procedure TfrmModulocker.btnUltimaComunicacaoClick(Sender: TObject);
var cWhere : String;
begin
  try
    Screen.Cursor := crHourGlass;

    if Trim( edPesqUltimaComunicacao.Text ) = '' then
    begin
      DM.qryNotifMCM.Filter := '';
      DM.qryNotifMCM.Filtered := False;
      Exit;
    end;

    cWhere :=
      '     (TAG = %d ) OR '+
      '     (DSNOTIFCODEEXT LIKE %s ) OR '+
      '     (DSNOTIFTAG LIKE %s ) ';

      cWhere := Format( cWhere,
                        [ strToIntDef(edPesqUltimaComunicacao.Text,0),
                          quotedStr( '%' + edPesqUltimaComunicacao.Text + '%' ),
                          quotedStr( '%' + edPesqUltimaComunicacao.Text + '%' )
                        ] );

    DM.qryNotifMCM.DisableControls;
    DM.qryNotifMCM.Filter := cWhere;
    DM.qryNotifMCM.Filtered := True;
  finally
    DM.qryNotifMCM.First;
    DM.qryNotifMCM.EnableControls;
    //sbUsuario.Panels[0].Text := 'Quantidade de Registros: '+ IntToStr(DM.qryNotifMCM.RowsAffected);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmModulocker.CreateModulocker;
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

  QtdArm := DM.qryModule.RecordCount;
  idxArm := 0;

  Tag := 1;


  try
    DM.qryModule.DisableControls;

    DM.qryModule.First;
    while not DM.qryModule.Eof do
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


      DM.qryTemplate.First;
      while not DM.qryTemplate.Eof do
      begin
        if DM.qryTemplateCOLUNA.AsInteger = 1 then
        begin
          Box := TSpeedButton.Create(Coluna1);
          Box.Parent := Coluna1;
          Box.Height := Trunc( ((DM.qryTemplateSLOT_FIM.AsInteger-DM.qryTemplateSLOT_INIC.AsInteger)+1) * AlturaBox);
          Box.Left := 0;
          Box.Top := TopColuna1;
          TopColuna1 := TopColuna1 + Box.Height;
        end
        else
        begin
          Box := TSpeedButton.Create(Coluna2);
          Box.Parent := Coluna2;
          Box.Height := Trunc( ((DM.qryTemplateSLOT_FIM.AsInteger-DM.qryTemplateSLOT_INIC.AsInteger)+1) * AlturaBox);
          Box.Left := 0;
          Box.Top := TopColuna2;
          TopColuna2 := TopColuna2 + Box.Height;
        end;
        if DM.qryTemplateORDEM.AsInteger = $FF then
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
        DM.qryTemplate.Next;
      end;

      DM.qryModule.Next;
    end;
  finally
    DM.qryModule.First;
    DM.qryModule.EnableControls;
  end;
end;

procedure TfrmModulocker.DBEdit23Exit(Sender: TObject);
begin
  ValidadeCredencial;
  if DM.qryMCMParameter.Locate('CHAVE','VALIDITY ADD USER TOKEN',[]) then
  begin
    DM.qryMCMParameter.Edit;
    DM.qryMCMParameterVALOR.AsString := DBEdit23.Text;
    DM.qryMCMParameter.Post;
  end;
end;

procedure TfrmModulocker.DBEdit30Exit(Sender: TObject);
begin
  if (not DM.qryUnidadeLogica.IsEmpty) and (DM.qryUnidadeLogicaDSUNIDADE.AsString <> RemoveAcento(DM.qryMCMDSMCM.AsString)) then
  begin
    DM.qryUnidadeLogicaDSUNIDADE.AsString := RemoveAcento(DM.qryMCMDSMCM.AsString);
  end;

  if (not DM.qryGrupo.IsEmpty) and (DM.qryGrupoDSGRUPOUSUARIO.AsString <> RemoveAcento(DM.qryMCMDSMCM.AsString)) then
  begin
    DM.qryGrupoDSGRUPOUSUARIO.AsString := RemoveAcento(DM.qryMCMDSMCM.AsString);
  end;

  if (not DM.qryGrupoBackOffice.IsEmpty) and (DM.qryGrupoBackOfficeDSGRUPO.AsString <> RemoveAcento(DM.qryMCMDSMCM.AsString)) then
  begin
    DM.qryGrupoBackOfficeDSGRUPO.AsString := RemoveAcento(DM.qryMCMDSMCM.AsString);
  end;
end;

procedure TfrmModulocker.DBEdit42Exit(Sender: TObject);
begin
  TDBEdit(Sender).DataSource.DataSet.FieldByName(TDBEdit(Sender).Field.FieldName).AsString := SoNumero(TDBEdit(Sender).Text);

end;

procedure TfrmModulocker.dbgPesqParametroDrawColumnCell(Sender: TObject;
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

procedure TfrmModulocker.dbgPesquisaDblClick(Sender: TObject);
begin
  if DM.qryPesquisa.IsEmpty then
    Exit;

  pgcModulocker.ActivePage := tsManutencao;
  pcDetalhe.ActivePage := tsOwner;
  pgComplementos.ActivePage := tsArmario;
  pgcModulockerChange(Sender);
end;

procedure TfrmModulocker.dbgPesquisaDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin

  if (gdFocused in State) then
  begin
//    if (Column.Field.FieldName = DBLookupComboBox.DataField) then
    if (Column.Field.FieldName = 'PARAMETRO') then
    with DBLookupComboBox do
    begin
      Left := Rect.Left + TDbgrid(Sender).Left + 2;
      Top := Rect.Top + TDbgrid(Sender).Top + 2;
      Width := Rect.Right - Rect.Left;
      Width := Rect.Right - Rect.Left;
      Height := Rect.Bottom - Rect.Top;
      Visible := True;
    end;

    if (Column.Field.FieldName = 'TAG') then
    with btnBox do
    begin
      Caption := 'Normalizar Box '+Column.Field.Value;
      Left := Rect.Left + TDbgrid(Sender).Left + 2;
      Top := Rect.Top + TDbgrid(Sender).Top + 2;
      Width := Rect.Right - Rect.Left;
      Width := Rect.Right - Rect.Left;
      Height := Rect.Bottom - Rect.Top;
      Visible := True;
    end;
  end;

  if not odd(TDbgrid(Sender).DataSource.DataSet.RecNo) then
    if not (gdSelected in State) then
      begin
      TDbgrid(Sender).Canvas.Brush.Color := clMoneyGreen;
      TDbgrid(Sender).Canvas.FillRect(Rect);
      TDbgrid(Sender).DefaultDrawDataCell(rect,Column.Field,state);
    end;
end;

procedure TfrmModulocker.dbgPesquisaTitleClick(Column: TColumn);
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

procedure TfrmModulocker.dbgBoxColExit(Sender: TObject);
var
  Registro : Integer;
begin
//  if DBGrid3.SelectedField.FieldName = DBLookupComboBox.DataField then
  if dbgBox.SelectedField.FieldName = 'PARAMETRO' then
  begin
    DBLookupComboBox.Visible := False;
    Registro := DM.qryBox.RecNo;
    if DM.qryBox.State in [dsEdit] then
      DM.qryBox.Post;
    DM.qryBox.Close;
    DM.qryBox.Open;
    DM.qryBox.RecNo := Registro;
  end;
end;

procedure TfrmModulocker.dbgBoxKeyPress(Sender: TObject; var Key: Char);
begin
  if (key = Chr(9)) then
    Exit;

//  if (DBGrid3.SelectedField.FieldName = DBLookupComboBox.DataField) then
  if (dbgBox.SelectedField.FieldName = 'PARAMETRO') then
  begin
    DBLookupComboBox.SetFocus;
    SendMessage(DBLookupComboBox.Handle, WM_Char, word(Key), 0);
  end

end;

procedure TfrmModulocker.DBGrid12DrawColumnCell(Sender: TObject;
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

procedure TfrmModulocker.DBGrid7DrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  if not odd(TDbgrid(Sender).DataSource.DataSet.RecNo) then
    if not (gdSelected in State) then
      begin
      TDbgrid(Sender).Canvas.Brush.Color := clMoneyGreen;
      TDbgrid(Sender).Canvas.FillRect(Rect);
      TDbgrid(Sender).DefaultDrawDataCell(rect,Column.Field,state);
    end;
end;

procedure TfrmModulocker.DBLookupComboBoxExit(Sender: TObject);
var
  Registro : Integer;
begin
  DBLookupComboBox.Visible := False;
  Registro := DM.qryBox.RecNo;
  if DM.qryBox.State in [dsEdit] then
    DM.qryBox.Post;
  DM.qryBox.Close;
  DM.qryBox.Open;
  DM.qryBox.RecNo := Registro;

end;

procedure TfrmModulocker.dsMCMStateChange(Sender: TObject);
var lMCM: Boolean;
begin
  UpdateStateBtn;

  tsPesquisa.TabVisible := dsMCM.State in [dsBrowse];

  lMCM := (DM.qryMCMIDMCM.AsInteger > 1);

  tsUsuario.TabVisible := lMCM;
  tsParametro.TabVisible := lMCM;
  tsEncomenda.TabVisible := lMCM;
  tsUltComunicacao.TabVisible := lMCM;
end;

procedure TfrmModulocker.dsModuleDataChange(Sender: TObject; Field: TField);
begin
  if DM._lInsert = False then
  begin
    DM.qryUnidadeLogica.Filtered := False;
    DM.qryUnidadeLogica.Filter := 'IDMODULE=' + IntToStr( DM.qryModuleIDMODULE.AsInteger);
    DM.qryUnidadeLogica.Filtered := True;

    DM.qryBox.DisableControls;
    DM.qryBox.Filtered := False;
    DM.qryBox.Filter := 'IDUNIDADELOGICA=' + IntToStr( DM.qryUnidadeLogicaIDUNIDADELOGICA.AsInteger);
    DM.qryBox.Filtered := True;
    DM.qryBox.EnableControls;
  end;
end;

procedure TfrmModulocker.dsParametroEntregadorDataChange(Sender: TObject;
  Field: TField);
begin
  if not (dsParametroEntregador.State in [dsEdit,dsInsert]) then
    Exit;

  if DM.qryParametroOperacional.Locate('CHAVE',DM.qryParametroEntregadorCHAVE.AsString,[]) then
  begin
    DM.qryParametroOperacional.Edit;
    DM.qryParametroOperacionalVALOR.AsString := DM.qryParametroEntregadorVALOR.AsString;
    DM.qryParametroOperacional.Post;
  end;
end;

procedure TfrmModulocker.dsParametroEntregadorStateChange(Sender: TObject);
begin
  UpdateStateBtn;
end;

procedure TfrmModulocker.dsParametroQrCodeDataChange(Sender: TObject;
  Field: TField);
begin
  if not (dsParametroQrCode.State in [dsEdit,dsInsert]) then
    Exit;

  if DM.qryMCMParameter.Locate('CHAVE',DM.qryParametroQrCodeCHAVE.AsString,[]) then
  begin
    DM.qryMCMParameter.Edit;
    DM.qryMCMParameterVALOR.AsString := DM.qryParametroQrCodeVALOR.AsString;
    DM.qryMCMParameter.Post;
  end;
end;

procedure TfrmModulocker.dsParametroQrCodeStateChange(Sender: TObject);
begin
  UpdateStateBtn;
end;

procedure TfrmModulocker.dsParametroSireneDataChange(Sender: TObject;
  Field: TField);
begin
  if not (dsParametroSirene.State in [dsEdit,dsInsert]) then
    Exit;

  if DM.qryParametroOperacional.Locate('CHAVE',DM.qryParametroSireneCHAVE.AsString,[]) then
  begin
    DM.qryParametroOperacional.Edit;
    DM.qryParametroOperacionalVALOR.AsString := DM.qryParametroSireneVALOR.AsString;
    DM.qryParametroOperacional.Post;
  end;
end;

procedure TfrmModulocker.dsParametroSireneStateChange(Sender: TObject);
begin
  UpdateStateBtn;
end;

procedure TfrmModulocker.dsParametroTipoEntregaDataChange(Sender: TObject;
  Field: TField);
begin
  if not (dsParametroTipoEntrega.State in [dsEdit,dsInsert]) then
    Exit;

  if DM.qryParametroOperacional.Locate('CHAVE',DM.qryParametroTipoEntregaCHAVE.AsString,[]) then
  begin
    DM.qryParametroOperacional.Edit;
    DM.qryParametroOperacionalVALOR.AsString := DM.qryParametroTipoEntregaVALOR.AsString;
    DM.qryParametroOperacional.Post;
  end;
end;

procedure TfrmModulocker.dsParametroTipoEntregaStateChange(Sender: TObject);
begin
  UpdateStateBtn;
end;

procedure TfrmModulocker.edOwnerCNPJExit(Sender: TObject);
begin
  if edOwnerCNPJ.Text = '' then
    Exit;

  edOwnerCNPJ.Text := SoNumero(edOwnerCNPJ.Text);

  {if not ValidaCNPJ(edOwnerCNPJ.Text) then
  begin
    Application.MessageBox(PChar('CNPJ Inválido!'), 'Erro', MB_OK + MB_OK);
    edOwnerCNPJ.SetFocus;
    edOwnerCNPJ.SelectAll;
    Exit;
  end;}

  if edOwnerCNPJ.Text <> DM.qryOwnerCNPJ.AsString then
  begin
    DM.qryOwner.Edit;
    DM.qryOwnerCNPJ.AsString := edOwnerCNPJ.Text;
  end;
end;

procedure TfrmModulocker.edPesqUsuariosKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    FilterUser(edPesqUsuarios.Text);
end;

procedure TfrmModulocker.edtPesquisarKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    FilterMCM(edtPesquisar.Text);
end;

procedure TfrmModulocker.edtRazaoSocialExit(Sender: TObject);
begin
  if DM._lInsert and (DM.qryMCMDSMCM.AsString <> DM.qryOwnerRAZAOSOCIAL.AsString) then
    DM.qryMCMDSMCM.AsString := RemoveAcento(DM.qryOwnerRAZAOSOCIAL.AsString);

  if DM._lInsert and (DM.qryInstallDSINSTALL.AsString <> RemoveAcento(DM.qryOwnerRAZAOSOCIAL.AsString)) then
  begin
    DM.qryInstallDSINSTALL.AsString := RemoveAcento(DM.qryOwnerRAZAOSOCIAL.AsString);
    DM.qryInstallIDSITE.AsString := PegarInicias( DM.qryInstallDSINSTALL.AsString ) + '-' +  FormatDateTime('YYMMDD',Now);
  end;
end;

procedure TfrmModulocker.EnviarAtualizaodeConfigurao1Click(Sender: TObject);
var cUrl, cBody,serial: string;
begin
  if DM.qryPesquisa.IsEmpty then
    Exit;

  try
    DM.qryAux.Close;
    DM.qryAux.SQL.Text := 'SELECT ISNULL(IP,''0.0.0.0'') IP, IDMCM, SNMCM FROM MLMCM WITH(NOLOCK) WHERE IDMCM='+IntToStr(DM.qryPesquisa.FieldByName('IDMCM').AsInteger);
    //DM.qryAux.SQL.Text := 'SELECT ISNULL(IP,''0.0.0.0'') IP, IDMCM FROM MLMCM WITH(NOLOCK) WHERE ISNULL(STMCM,0)=0 AND ISNULL(IP,''0.0.0.0'') <>''0.0.0.0''';
    DM.qryAux.Open;
    Screen.Cursor := crHourGlass;
    //DM.qryAux.First;
    //while not DM.qryAux.eof do
    //begin
    if (DM.qryAux.FieldByName('IP').AsString <> '0.0.0.0') then
    begin
      cUrl := '/v1/mlproxy/action';
      cBody := Format('{"tid": %d,"action":5,"args":{}}',[ DM.qryAux.FieldByName('IDMCM').AsInteger ]);
      serial := 'serial='+DM.qryAux.FieldByName('SNMCM').AsString;
      SendCommand('https://api.modulocker.app.br', cUrl, cBody,2,DM.qryAux.FieldByName('IDMCM').AsInteger, serial);
    end;
    //DM.qryAux.Next;
    //end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmModulocker.EnviarAtualizaodeUsurios1Click(Sender: TObject);
var cUrl, cBody, serial: string;
begin
  if DM.qryPesquisa.IsEmpty then
    Exit;

  try
    DM.qryAux.Close;
    DM.qryAux.SQL.Text := 'SELECT ISNULL(IP,''0.0.0.0'') IP, IDMCM, SNMCM FROM MLMCM WITH(NOLOCK) WHERE IDMCM='+IntToStr(DM.qryPesquisa.FieldByName('IDMCM').AsInteger);
    DM.qryAux.Open;
    Screen.Cursor := crHourGlass;

    if (DM.qryAux.FieldByName('IP').AsString <> '0.0.0.0') then
    begin
      cUrl := '/v1/mlproxy/action';
      cBody := Format('{"tid": %d,"action":0,"args":{}}',[ DM.qryAux.FieldByName('IDMCM').AsInteger ]);
      serial := 'serial='+DM.qryAux.FieldByName('SNMCM').AsString;
      SendCommand('https://api.modulocker.app.br', cUrl, cBody,1,DM.qryAux.FieldByName('IDMCM').AsInteger, serial);
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmModulocker.EnviarReset1Click(Sender: TObject);
var cUrl, cBody, serial: string;
begin
  if DM.qryPesquisa.IsEmpty then
    Exit;

  if Application.MessageBox(PChar('Deseja realmente enviar o Reset para o "'+DM.qryPesquisa.FieldByName('DSMCM').AsString+'" ?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  try
    DM.qryAux.Close;
    DM.qryAux.SQL.Text := 'SELECT ISNULL(IP,''0.0.0.0'') IP, IDMCM, SNMCM FROM MLMCM WITH(NOLOCK) WHERE IDMCM='+IntToStr(DM.qryPesquisa.FieldByName('IDMCM').AsInteger);
    DM.qryAux.Open;
    Screen.Cursor := crHourGlass;

    if (DM.qryAux.FieldByName('IP').AsString <> '0.0.0.0') then
    begin
      cUrl := '/v1/mlproxy/command';
      cBody := Format('{"tid": %d,"command":8,"args":{}}',[ Random(MAXINT) ]);
      serial := 'serial='+DM.qryAux.FieldByName('SNMCM').AsString;
      SendCommand('https://api.modulocker.app.br', cUrl, cBody,2,DM.qryAux.FieldByName('IDMCM').AsInteger, serial);
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmModulocker.FilterMCM(Filter: String);
var
  SQLString,cWhere : String;
const
  SQLMCM : String =
    ' SELECT * '+
    ' FROM( '+
    '   SELECT DISTINCT M.IDMCM, M.DSMCM, M.UUIDMCM, MM.DSMODELOMCM, SM.NOME STATUS, I.IDSITE, GR.DSGRUPOUSUARIO, INTE.NMINTEGRADOR, '+
    '          E.IDENDERECO,E.LOGRADOURO, ISNULL(E.NUMERO,'''') NUMERO, ISNULL(E.COMPLEMENTO,'''') COMPLEMENTO, E.BAIRRO, E.CEP, C.DSCIDADE, UF.UF, '+
    '          EO.IDENDERECO IDENDERECO_OWNER, '+
    '          COUNT(GRU.IDGRUPOUSUARIO) QTD_USUARIOS, O.IDOWNER, I.IDINSTALL, GR.IDGRUPOUSUARIO '+
    '   FROM MLMCM M '+
    '   JOIN MLSTMCM SM ON (SM.IDSTMCM = M.STMCM) '+
    '   JOIN MLENDERECO E ON ( E.IDENDERECO = M.IDENDERECO ) '+
    '   JOIN MLCIDADE C ON ( E.IDCIDADE = C.IDCIDADE ) '+
    '   JOIN MLUF UF On ( C.IDUF = UF.IDUF ) '+
    '		LEFT JOIN MLMODULE MD ON ( M.IDMCM = MD.IDMCM ) '+
    '   LEFT JOIN MLUNIDADELOGICA UL ON ( UL.IDMODULE = MD.IDMODULE ) '+
    '   LEFT JOIN MLGRUPOUSUARIO GR ON ( GR.IDUNIDADELOGICA = UL.IDUNIDADELOGICA OR GR.DSGRUPOUSUARIO = M.DSMCM ) '+
    '   LEFT JOIN MLOWNER O ON ( GR.IDOWNER = O.IDOWNER ) '+
    '   LEFT JOIN MLENDERECO EO ON ( EO.IDENDERECO = O.IDENDERECO ) '+
    '   LEFT JOIN MLINSTALL I ON ( M.IDINSTALL = I.IDINSTALL ) '+
    '   LEFT JOIN MLMODELOMCM MM ON (MM.IDMODELOMCM = M.IDMODELOMCM) '+
    '   LEFT JOIN MLGRUPOUSUARIO_MLUSUARIO GRU ON ( GRU.IDGRUPOUSUARIO = GR.IDGRUPOUSUARIO AND GRU.STUSUARIO = 0) '+
    '   LEFT JOIN MLINTEGRADOR INTE ON ( INTE.IDINTEGRADOR = I.IDINTEGRADOR ) '+
    '   GROUP BY M.IDMCM, M.DSMCM, M.UUIDMCM,MM.DSMODELOMCM,SM.NOME,I.IDSITE, GR.DSGRUPOUSUARIO,INTE.NMINTEGRADOR, '+
    '            E.IDENDERECO,E.LOGRADOURO, E.NUMERO, E.COMPLEMENTO, E.BAIRRO, E.CEP, C.DSCIDADE, UF.UF, EO.IDENDERECO, O.IDOWNER, I.IDINSTALL, GR.IDGRUPOUSUARIO '+
    '   ) A '+
    '   %s '+
    ' ORDER BY IDMCM DESC ';
begin
  try
    Screen.Cursor := crHourGlass;

    cWhere := '';

    if Trim( filter ) <> '' then
    begin
      cWhere :=
        '   WHERE '+
        '     (IDMCM = %d ) OR '+
        '     (DSMCM LIKE %s ) OR '+
        //'     (UUIDMCM LIKE %s ) OR '+
        //'     (DSMODELOMCM LIKE %s ) OR '+
        //'     (STATUS LIKE %s ) OR '+
        //'     (IDSITE LIKE %s ) OR '+
        //'     (DSGRUPOUSUARIO LIKE %s ) OR '+
        //'     (NMINTEGRADOR LIKE %s ) OR '+
        //'     (LOGRADOURO LIKE %s ) OR '+
        //'     (NUMERO = %s ) OR '+
        //'     (COMPLEMENTO LIKE %s ) OR '+
        //'     (BAIRRO LIKE %s ) OR '+
        //'     (CEP LIKE %s ) OR '+
        '     (DSCIDADE LIKE %s ) OR '+
        '     (UF LIKE %s )  ';
        //'     (QTD_USUARIOS = %d) ';


      cWhere := Format( cWhere,
                        [ strToIntDef(filter,0),
                          quotedStr( '%' + filter + '%' ),
                          quotedStr( '%' + filter + '%' ),
                          quotedStr( '%' + filter + '%' )
                        ] );
    end;

    SQLString := Format( SQLMCM,[ cWhere ] );

    DM.qryPesquisa.DisableControls;
    DM.qryPesquisa.Close;
    DM.qryPesquisa.SQL.Text := SQLString;
    DM.qryPesquisa.Open;

    sbPesquisa.Panels[0].Text := 'Quantidade de Registros: '+ IntToStr(DM.qryPesquisa.RowsAffected) ;

    tsManutencao.TabVisible := not DM.qryPesquisa.IsEmpty;
  finally
    DM.qryPesquisa.First;
    DM.qryPesquisa.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmModulocker.FilterUser(Filter: String);
var cWhere : String;
begin
  try
    Screen.Cursor := crHourGlass;

    if Trim( filter ) = '' then
    begin
      DM.qryUsuario.Filter := '';
      DM.qryUsuario.Filtered := False;
      Exit;
    end;

    cWhere :=
      '     (IDUSUARIO = %d ) OR '+
      '     (NMUSUARIO LIKE %s ) OR '+
      '     (TELEFONE LIKE %s ) OR '+
      '     (STATUSUSUARIO LIKE %s ) ';

      cWhere := Format( cWhere,
                        [ strToIntDef(filter,0),
                          quotedStr( '%' + filter + '%' ),
                          quotedStr( '%' + filter + '%' ),
                          quotedStr( '%' + filter + '%' )
                        ] );

    DM.qryUsuario.DisableControls;
    DM.qryUsuario.Filter := cWhere;
    DM.qryUsuario.Filtered := True;
  finally
    DM.qryUsuario.First;
    DM.qryUsuario.EnableControls;
    sbUsuario.Panels[0].Text := 'Quantidade de Registros: '+ IntToStr(DM.qryUsuario.RowsAffected);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmModulocker.FinalizarTransao1Click(Sender: TObject);
var
  SQLString : String;
begin
  SQLString := Format('update MLLOCACAO set DHFIM = GETUTCDATE() where IDTRANSACAO = %d',  [grdEncomendas.DataSource.DataSet.FieldByName('IDTRANSACAO').AsInteger]);
  DM.FDConnection.ExecSQL( SQLString  );
  SQLString := Format('update MLTRANSACAO set STTRANSACAO = 5 where IDTRANSACAO = %d',  [grdEncomendas.DataSource.DataSet.FieldByName('IDTRANSACAO').AsInteger]);
  DM.FDConnection.ExecSQL( SQLString  );
  grdEncomendas.DataSource.DataSet.Close;
  grdEncomendas.DataSource.DataSet.Open;
end;

procedure TfrmModulocker.FormCreate(Sender: TObject);
begin
  DM._lInsert := False;
end;

procedure TfrmModulocker.FormShow(Sender: TObject);
begin
  pgcModulocker.ActivePage := tsPesquisa;
  FilterMCM(edtPesquisar.Text);
  UpdateStateBtn;
end;

procedure TfrmModulocker.grdEncomendasTitleClick(Column: TColumn);
begin
  if DM.qryTransacao.IndexFieldNames = Column.FieldName +':D' then
    DM.qryTransacao.IndexFieldNames := Column.FieldName + ':A'
  else
    DM.qryTransacao.IndexFieldNames := Column.FieldName + ':D';
end;

procedure TfrmModulocker.grdUsuarioTitleClick(Column: TColumn);
begin
  if DM.qryUsuario.IndexFieldNames = Column.FieldName +':D' then
    DM.qryUsuario.IndexFieldNames := Column.FieldName + ':A'
  else
    DM.qryUsuario.IndexFieldNames := Column.FieldName + ':D';
end;

procedure TfrmModulocker.InativarUsuario1Click(Sender: TObject);
begin
  AlteraStatusUsuario(2);
end;

procedure TfrmModulocker.pgComplementosChange(Sender: TObject);
begin
  if pgComplementos.ActivePage = tsArmario then
    CreateModulocker;

  if pgComplementos.ActivePage = tsUsuario then
    sbUsuario.Panels[0].Text := 'Quantidade de Registros: '+ IntToStr(DM.qryUsuario.RecordCount);

  if pgComplementos.ActivePage = tsUltComunicacao then
  begin
    DM.qryNotifMCM.Close;
    DM.qryNotifMCM.Params.ParamByName('IDMCM').AsInteger := DM.qryMCMIDMCM.AsInteger;
    DM.qryNotifMCM.Open;
  end;
end;

procedure TfrmModulocker.sbAdicionaItemMCMClick(Sender: TObject);
var nOrdem: Integer;
begin
  {try
    DM.qryOwnerComplemento.DisableControls;

    if DM.qryOwnerComplemento.Locate('IDTIPOCOMPLEMENTO',DM.qrylstTipoComplementoIDTIPOCOMPLEMENTO.AsInteger,[]) then
    begin
      Application.MessageBox('Tipo de complemento já cadastrado', 'Aviso', MB_OK + MB_ICONWARNING);
      Exit;
    end;

    nOrdem := 1;

    if Sender = sbAdicionaItem then
    begin
      DM.qryOwnerComplemento.First;
      while not DM.qryOwnerComplemento.Eof do
      begin
        if DM.qryMCMComplementoORDEM.AsInteger > nOrdem  then
          nOrdem := DM.qryMCMComplementoORDEM.AsInteger;

        DM.qryOwnerComplemento.Next;
      end;

      if not DM.qryOwnerComplemento.IsEmpty then
        nOrdem := nOrdem + 1;

      DM.qryOwnerComplemento.Insert;
      DM.qryMCMComplementoORDEM.AsInteger := nOrdem;
    end
    else
      DM.qryOwnerComplemento.Edit;

    DM.qryOwnerComplementoIDTIPOCOMPLEMENTO.AsInteger := DM.qrylstTipoComplementoIDTIPOCOMPLEMENTO.AsInteger;
    DM.qryOwnerComplementoDSCOMPLEMENTO.AsString := DM.qrylstTipoComplementoDSCOMPLEMENTO.AsString;
  finally
    DM.qryOwnerComplemento.EnableControls;
  end;}
  try
    DM.qryMCMComplemento.DisableControls;

    if DM.qryMCMComplemento.Locate('IDTIPOCOMPLEMENTO',DM.qrylstTipoComplementoIDTIPOCOMPLEMENTO.AsInteger,[]) then
    begin
      Application.MessageBox('Tipo de complemento já cadastrado', 'Aviso', MB_OK + MB_ICONWARNING);
      Exit;
    end;

    nOrdem := 1;

    if Sender = sbAdicionaItem then
    begin
      DM.qryMCMComplemento.First;
      while not DM.qryMCMComplemento.Eof do
      begin
        if DM.qryMCMComplementoORDEM.AsInteger > nOrdem  then
          nOrdem := DM.qryMCMComplementoORDEM.AsInteger;

        DM.qryMCMComplemento.Next;
      end;

      if not DM.qryMCMComplemento.IsEmpty then
        nOrdem := nOrdem + 1;

      DM.qryMCMComplemento.Insert;
      DM.qryMCMComplementoORDEM.AsInteger := nOrdem;
    end
    else
      DM.qryMCMComplemento.Edit;

    DM.qryMCMComplementoIDTIPOCOMPLEMENTO.AsInteger := DM.qrylstTipoComplementoIDTIPOCOMPLEMENTO.AsInteger;
    DM.qryMCMComplementoDSCOMPLEMENTO.AsString := DM.qrylstTipoComplementoDSCOMPLEMENTO.AsString;
  finally
    DM.qryMCMComplemento.EnableControls;
  end;
end;

procedure TfrmModulocker.pcDetalheChange(Sender: TObject);
begin
  if pcDetalhe.ActivePage = tsMCM then
  begin
    ValidadeCredencial;
    pgComplementosChange(Sender);
  end;
end;

procedure TfrmModulocker.pgcModulockerChange(Sender: TObject);
var nIDOWNER, nIDINSTALL, nIDMCM, nIDENDERECO, nIDENDERECO_OWNER : Integer;
//nIDGRUPOUSUARIO
begin
  if pgcModulocker.ActivePage <> tsManutencao then
    Exit;

  edOwnerCNPJ.Text := '';

  if DM._lInsert then
  begin
    nIDOWNER := -1;
    nIDINSTALL := -1;
    nIDMCM := -1;
    nIDENDERECO := -1;
    nIDENDERECO_OWNER := -1;
    //nIDGRUPOUSUARIO := -1;
  end
  else
  begin
    nIDOWNER := DM.qryPesquisaIDOWNER.AsInteger;
    nIDINSTALL := DM.qryPesquisaIDINSTALL.AsInteger;
    nIDMCM := DM.qryPesquisaIDMCM.AsInteger;
    nIDENDERECO := DM.qryPesquisaIDENDERECO.AsInteger;
    nIDENDERECO_OWNER := DM.qryPesquisaIDENDERECO_OWNER.AsInteger;
    //nIDGRUPOUSUARIO := DM.qryPesquisaIDGRUPOUSUARIO.AsInteger;
  end;

  if pcDetalhe.ActivePage = tsOwner then
  begin
    DM.qrylsTipoEntrega.Close;
    DM.qrylsTipoEntrega.Open;
    DM.qrylsSirene.Close;
    DM.qrylsSirene.Open;
    DM.qrylsEntregador.Close;
    DM.qrylsEntregador.Open;

    DM.qrylstSimNao.Close;
    DM.qrylstSimNao.Open;

    DM.qrylstIntegrador.Close;
    DM.qrylstIntegrador.Open;

    DM.qrylstParceiro.Close;
    DM.qrylstParceiro.Open;

    DM.qrylstModalidade.Close;
    DM.qrylstModalidade.Open;

    DM.qrylstTipoContrato.Close;
    DM.qrylstTipoContrato.Open;

    DM.qrylstTipoPortaria.Close;
    DM.qrylstTipoPortaria.Open;

    DM.qryCidade.Close;
    DM.qryCidade.Open;

    DM.qrylstTipoComplemento.Close;
    DM.qrylstTipoComplemento.Open;

    DM.qryMCM.Close;
    DM.qryMCM.Params.ParamByName('IDMCM').AsInteger := nIDMCM;
    DM.qryMCM.Open;

    DM.qryOwner.Close;
    DM.qryOwner.Params.ParamByName('IDOWNER').AsInteger := nIDOWNER;
    DM.qryOwner.Params.ParamByName('DSMCM').AsString := DM.qryMCMDSMCM.AsString;
    DM.qryOwner.Open;

    edOwnerCNPJ.Text := DM.qryOwnerCNPJ.AsString;

    DM.qryOwnerEndereco.Close;
    DM.qryOwnerEndereco.Params.ParamByName('IDENDERECO').AsInteger := nIDENDERECO_OWNER;
    DM.qryOwnerEndereco.Open;

    {DM.qryOwnerComplemento.Close;
    DM.qryOwnerComplemento.Params.ParamByName('IDOWNER').AsInteger := nIDOWNER;
    DM.qryOwnerComplemento.Open;}

    DM.qryOwner_UnidadeLogica.Close;
    DM.qryOwner_UnidadeLogica.Params.ParamByName('IDOWNER').AsInteger := nIDOWNER;
    DM.qryOwner_UnidadeLogica.Open;

    DM.qryInstall.Close;
    DM.qryInstall.Params.ParamByName('IDINSTALL').AsInteger := nIDINSTALL;
    DM.qryInstall.Open;

    DM.qryMCMEndereco.Close;
    DM.qryMCMEndereco.Params.ParamByName('IDENDERECO').AsInteger := nIDENDERECO;
    DM.qryMCMEndereco.Open;

    DM.qryMCMComplemento.Close;
    DM.qryMCMComplemento.Params.ParamByName('IDMCM').AsInteger := nIDMCM;
    DM.qryMCMComplemento.Open;

    DM.qrylstSTMCM.Close;
    DM.qrylstSTMCM.Open;

    DM.qryMCMParameter.Close;
    DM.qryMCMParameter.Params.ParamByName('IDMCM').AsInteger := nIDMCM;
    DM.qryMCMParameter.Open;

    DM.qryParametroOperacional.Close;
    DM.qryParametroOperacional.Params.ParamByName('IDMCM').AsInteger := nIDMCM;
    DM.qryParametroOperacional.Open;

    DM.qryParametroTipoEntrega.Close;
    DM.qryParametroTipoEntrega.Params.ParamByName('IDMCM').AsInteger := nIDMCM;
    DM.qryParametroTipoEntrega.Open;

    DM.qryParametroQrCode.Close;
    DM.qryParametroQrCode.Params.ParamByName('IDMCM').AsInteger := nIDMCM;
    DM.qryParametroQrCode.Open;

    DM.qryParametroSirene.Close;
    DM.qryParametroSirene.Params.ParamByName('IDMCM').AsInteger := nIDMCM;
    DM.qryParametroSirene.Open;
    DM.qryParametroEntregador.Close;
    DM.qryParametroEntregador.Params.ParamByName('IDMCM').AsInteger := nIDMCM;
    DM.qryParametroEntregador.Open;

    DM.qryGrupo.Close;
    DM.qryGrupo.Params.ParamByName('IDMCM').AsInteger := nIDMCM;
    DM.qryGrupo.Open;

    DM.qryGrupoUsuario_Usuario.Close;
    DM.qryGrupoUsuario_Usuario.Params.ParamByName('IDGRUPOUSUARIO').AsInteger := DM.qryGrupoIDGRUPOUSUARIO.AsInteger;
    DM.qryGrupoUsuario_Usuario.Open;

    DM.qryGrupoBackOffice.Close;
    DM.qryGrupoBackOffice.Params.ParamByName('IDMCM').AsInteger := nIDMCM;
    DM.qryGrupoBackOffice.Open;

    DM.qryUsuario.Close;
    DM.qryUsuario.Params.ParamByName('IDGRUPOUSUARIO').AsInteger := DM.qryGrupoIDGRUPOUSUARIO.AsInteger;
    DM.qryUsuario.Open;

    DM.qryEnderecoUsuario.Close;
    DM.qryEnderecoUsuario.Params.ParamByName('IDMCM').AsInteger := nIDMCM;
    DM.qryEnderecoUsuario.Open;

    DM.qryEnderecoUsuarioMCM.Close;
    DM.qryEnderecoUsuarioMCM.Params.ParamByName('IDMCM').AsInteger := nIDMCM;
    DM.qryEnderecoUsuarioMCM.Open;

    DM.qryComplementoUsuario.Close;
    DM.qryComplementoUsuario.Params.ParamByName('IDMCM').AsInteger := nIDMCM;
    DM.qryComplementoUsuario.Open;

    DM.qryModule.Close;
    DM.qryModule.Params.ParamByName('IDMCM').AsInteger := nIDMCM;
    DM.qryModule.Open;

    DM.qryUnidadeLogica.Close;
    DM.qryUnidadeLogica.Params.ParamByName('IDMCM').AsInteger := nIDMCM;
    DM.qryUnidadeLogica.Open;

    DM.qryTemplate.Close;
    DM.qryTemplate.Open;

    DM.qryBox.Close;
    DM.qryBox.Params.ParamByName('IDMCM').AsInteger := nIDMCM;
    DM.qryBox.Open;
  end;

end;

procedure TfrmModulocker.btnExcluirArmarioClick(Sender: TObject);
var conn: TFDConnection;
  qry: TFDQuery;
begin
  if Application.MessageBox(PChar('Deseja realmente excluir o Armario "'+DM.qryModuleDSMODULE.AsString+'" ?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  if Application.MessageBox(PChar('Todos os relacionamentos vinculados a esse Armário serão apagados, deseja realmente prosseguir?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  try
    Screen.Cursor := crHourGlass;

    conn := CreateFDConnection();
    qry := CreateFDQuery(conn);

    conn.StartTransaction;
    qry.Close;
    qry.SQL.Text :=
      //' BEGIN TRAN '+
      ' DELETE FROM MLBOX WHERE IDUNIDADELOGICA = '+IntToStr( DM.qryBoxIDUNIDADELOGICA.AsInteger) +
      ' DELETE FROM MLGRUPOUSUARIO_MLUSUARIO WHERE IDGRUPOUSUARIO = (SELECT IDGRUPOUSUARIO FROM MLGRUPOUSUARIO WHERE IDUNIDADELOGICA='+IntToStr( DM.qryBoxIDUNIDADELOGICA.AsInteger) +')'+
      ' DELETE FROM MLGRUPOUSUARIO WHERE IDUNIDADELOGICA = '+IntToStr( DM.qryBoxIDUNIDADELOGICA.AsInteger) +
      ' DELETE FROM MLGRUPOUSUARIOBACKOFFICE WHERE IDUNIDADELOGICA = '+IntToStr( DM.qryBoxIDUNIDADELOGICA.AsInteger) +
      ' DELETE FROM MLOWNER_MLUNIDADELOGICA WHERE IDUNIDADELOGICA = ' +IntToStr( DM.qryBoxIDUNIDADELOGICA.AsInteger) +
      ' DELETE FROM MLUNIDADELOGICA WHERE IDMODULE = '+IntToStr( DM.qryModuleIDMODULE.AsInteger) +
      ' DELETE FROM MLMODULE WHERE IDMODULE = '+IntToStr( DM.qryModuleIDMODULE.AsInteger);
      //' COMMIT ';

    try
      qry.ExecSQL;
      conn.Commit;
      Application.MessageBox(PChar('Registro excluido com sucesso'), 'Sucesso', MB_OK + MB_OK);

      pgComplementosChange(Sender);
    except
      on e: Exception do
      begin
        conn.Rollback;
        Application.MessageBox(PChar(e.Message), 'Aviso', MB_OK + MB_OK);
      end;
    end;
  finally
    FreeAndNil( qry );
    conn.Close;
    FreeAndNil( conn );
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmModulocker.SpeedButton12Click(Sender: TObject);
begin
//
end;

procedure TfrmModulocker.SpeedButton13Click(Sender: TObject);
begin
//
end;

procedure TfrmModulocker.SpeedButton15Click(Sender: TObject);
begin
//
end;

procedure TfrmModulocker.btEditarClick(Sender: TObject);
begin
  if not DM.qryMCMComplemento.IsEmpty then
    sbAdicionaItemClick(btEditar);
end;

procedure TfrmModulocker.SpeedButton2Click(Sender: TObject);
var qry: TFDQuery;
begin
  if Application.MessageBox(PChar('Deseja realmente excluir o complemento "'+dm.qryMCMComplementoDSCOMPLEMENTO.AsString+'" ?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  try
    qry := TFDQuery.Create(nil);
    qry.Data := DM.qryMCMComplemento;

    DM.qryMCMComplemento.DisableControls;
    DM.qryMCMComplemento.Delete;

    DM.qryMCMComplemento.First;
    while not DM.qryMCMComplemento.Eof do
    begin
      if (( not qry.Locate('ORDEM', DM.qryMCMComplementoORDEM.AsInteger -1,[]))) then
      begin
        DM.qryMCMComplemento.Edit;
        DM.qryMCMComplementoORDEM.AsInteger := DM.qryMCMComplementoORDEM.AsInteger -1;
        DM.qryMCMComplemento.Post;
      end;

      DM.qryMCMComplemento.Next;
    end;
  finally
    qry.Free;
    DM.qryMCMComplemento.EnableControls;
  end;

end;

procedure TfrmModulocker.SpeedButton4Click(Sender: TObject);
begin
  DM._lInsertModule := True;
  DM.qryModule.Insert;
  DM.qryModuleNRORDER.AsInteger := iif(DM.qryModule.RecordCount < 1, 1,DM.qryModule.RecordCount+1);
  frmModule := TfrmModule.Create(nil);
  frmModule.ShowModal;

  if not (dsMCM.State in [dsInsert, dsEdit]) then
    DM.qryMCM.Edit;

  UpdateStateBtn;
end;

procedure TfrmModulocker.sbAdicionaItemClick(Sender: TObject);
var nOrdem: Integer;
begin
  try
    DM.qryMCMComplemento.DisableControls;

    if DM.qryMCMComplemento.Locate('IDTIPOCOMPLEMENTO',DM.qrylstTipoComplementoIDTIPOCOMPLEMENTO.AsInteger,[]) then
    begin
      Application.MessageBox('Tipo de complemento já cadastrado', 'Aviso', MB_OK + MB_ICONWARNING);
      Exit;
    end;

    nOrdem := 1;

    if Sender = sbAdicionaItem then
    begin
      DM.qryMCMComplemento.First;
      while not DM.qryMCMComplemento.Eof do
      begin
        if DM.qryMCMComplementoORDEM.AsInteger > nOrdem  then
          nOrdem := DM.qryMCMComplementoORDEM.AsInteger;

        DM.qryMCMComplemento.Next;
      end;

      if not DM.qryMCMComplemento.IsEmpty then
        nOrdem := nOrdem + 1;

      DM.qryMCMComplemento.Insert;
      DM.qryMCMComplementoORDEM.AsInteger := nOrdem;
    end
    else
      DM.qryMCMComplemento.Edit;

    DM.qryMCMComplementoIDTIPOCOMPLEMENTO.AsInteger := DM.qrylstTipoComplementoIDTIPOCOMPLEMENTO.AsInteger;
    DM.qryMCMComplementoDSCOMPLEMENTO.AsString := DM.qrylstTipoComplementoDSCOMPLEMENTO.AsString;
    DM.qryMCMComplemento.Post;
  finally
    DM.qryMCMComplemento.EnableControls;
  end;
end;

procedure TfrmModulocker.SpeedButton7Click(Sender: TObject);
var
  frmLog : TfrmLog;
begin
  DM.qryRESTLogComm.Close;
  DM.qryRESTLogComm.Open;
  frmLog := TfrmLog.Create(nil);
  frmLog.DBGrid1.DataSource := DM.dsRestLogComm;
  frmLog.Caption := 'Log Comunicação';
  frmLog.ShowModal;
end;

procedure TfrmModulocker.SpeedButton8Click(Sender: TObject);
var
  frmLog : TfrmLog;
begin
  DM.qryEventos.Close;
  DM.qryEventos.Open;
  frmLog := TfrmLog.Create(nil);
  frmLog.DBGrid1.DataSource := DM.dsEventos;
  frmLog.Caption := 'Eventos';
  frmLog.ShowModal;
end;

procedure TfrmModulocker.UpdateStateBtn;
var lEdit,lInsert,lBrowser: Boolean;
begin
  lEdit := ((dsParametroQrCode.State in[dsEdit]) or (dsParametroTipoEntrega.State in[dsEdit]) or (dsParametroSirene.State in[dsEdit]) or (dsParametroEntregador.State in[dsEdit]) or (dsMCM.State in[dsEdit]) or (DM.dsInstall.State in[dsEdit]) or (DM.dsOwner.State in[dsEdit]) or (DM.dsOwnerEndereco.State in[dsEdit]) or (DM.dsMCMEndereco.State in[dsEdit]) or (DM.dsMCMComplemento.State in[dsEdit]) or (DM.dsMCMComplemento.State in[dsEdit]) or (DM.dsModule.State in[dsEdit]) or (DM.dsBox.State in[dsEdit]) or (DM.dsUsuario.State in[dsEdit]));
  lInsert := ((dsParametroQrCode.State in[dsEdit]) or (dsParametroTipoEntrega.State in[dsEdit]) or (dsParametroSirene.State in[dsInsert]) or (dsParametroEntregador.State in[dsInsert]) or (dsMCM.State in[dsInsert]) or (DM.dsInstall.State in[dsInsert]) or (DM.dsOwner.State in[dsInsert]) or (DM.dsOwnerEndereco.State in[dsInsert]) or (DM.dsMCMEndereco.State in[dsInsert]) or (DM.dsMCMComplemento.State in[dsInsert]) or (DM.dsMCMComplemento.State in[dsInsert]) or (DM.dsModule.State in[dsInsert]) or (DM.dsBox.State in[dsInsert]) or (DM.dsUsuario.State in[dsInsert]));
  lBrowser := ((dsParametroQrCode.State in[dsBrowse,dsInactive]) and (dsParametroTipoEntrega.State in[dsBrowse,dsInactive]) and (dsParametroSirene.State in[dsBrowse,dsInactive]) and (dsParametroEntregador.State in[dsBrowse,dsInactive]) and (dsMCM.State in[dsBrowse,dsInactive]) and (DM.dsInstall.State in[dsBrowse,dsInactive]) and (DM.dsOwner.State in[dsBrowse,dsInactive]) and (DM.dsOwnerEndereco.State in[dsBrowse,dsInactive]) and (DM.dsMCMEndereco.State in[dsBrowse,dsInactive]) and (DM.dsMCMComplemento.State in[dsBrowse,dsInactive]) and (DM.dsMCMComplemento.State in[dsBrowse,dsInactive]) and (DM.dsModule.State in[dsBrowse,dsInactive]) and (DM.dsBox.State in[dsBrowse,dsInactive]) and (DM.dsUsuario.State in[dsBrowse,dsInactive]));;

  btnIncluir.Enabled := lBrowser;
  btnSalvar.Enabled := (lEdit or lInsert);
  btnCancelar.Enabled := (lEdit or lInsert);
  btnExcluir.Enabled := lBrowser;
  btnCopiar.Enabled := lBrowser;
end;

procedure TfrmModulocker.ValidadeCredencial;
var nMinutos: integer;
begin
  lblValidade.Caption := '';

  try
    try
      nMinutos := Trunc(DM.qryMCMCAHTAVALIDITYMIN.AsInteger / 60);
    except
      nMinutos := 0;
    end;

    lblValidade.Caption := IntToStr(nMinutos) + ' Hora(s) / ' + IntToStr(Trunc(nMinutos / 24)) + ' Dia(s)';
  except

  end;
end;

function TfrmModulocker.ValidarCampoObrigatorio: Boolean;
var i: integer;
begin
  Result := True;

  for i:= 0 to ComponentCount -1 do
  begin
    if Components[i].Tag = 1 then
    begin
      if (Components[i] is TCustomEdit) then
        if (Components[i] as TCustomEdit).Text = '' then
        begin
          if (Components[i] as TCustomEdit).Enabled and (Components[i] as TCustomEdit).Visible then
            (Components[i] as TCustomEdit).SetFocus;

          Application.MessageBox(PChar('O campo "'+ (Components[i] as TCustomEdit).Hint +'" é obrigatório'), 'Aviso', MB_OK + MB_OK);
          Result := False;
          Break;
        end;

      if (Components[i] is TDBGrid) then
        if (Components[i] as TDBGrid).DataSource.DataSet.RecordCount = 0 then
        begin
          //if (Components[i] as TDBGrid).Parent.Enabled and (Components[i] as TDBGrid).Parent.Visible then
            //TGroupBox( TDBGrid(Components[i]).Parent).SetFocus;

          Application.MessageBox(PChar('O campo "'+ (Components[i] as TDBGrid).Hint +'" é obrigatório'), 'Aviso', MB_OK + MB_OK);
          Result := False;
          Break;
        end;
    end;
  end;
end;

end.
