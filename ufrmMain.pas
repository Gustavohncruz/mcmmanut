unit ufrmMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.StdCtrls, LbClass,

  MVCFramework, MVCFramework.Commons, MVCFramework.Serializer.Commons,
  MVCFramework.Swagger.Commons, REST.JSON,
  MVCFramework.RESTClient, FireDAC.Comp.Client, FireDAC.Stan.Option,
  Data.DB, MVCFramework.Serializer.JsonDataObjects,

   MVCFramework.Logger, System.StrUtils,
  System.Generics.Collections, System.JSON, IPPeerClient, Data.Bind.Components,
  Data.Bind.ObjectScope, REST.Client ,REST.Types, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdHTTP,

  Redis.Client,
  Redis.netlib.INDY, Redis.Commons,Redis.Values,FireDAC.Stan.Intf,
  FireDAC.Stan.StorageJSON, Vcl.Grids, Vcl.DBGrids, Datasnap.DBClient,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Comp.DataSet,

  REST.Authenticator.Basic,uRESTObjects, IdIOHandler, IdIOHandlerSocket,
  IdIOHandlerStack, IdSSL, IdSSLOpenSSL, MVCFramework.Serializer.Intf,MVCFramework.Serializer.Defaults,

  System.TypInfo,
  System.IOUtils,
  System.SyncObjs,
  System.DateUtils,
  System.Rtti,
  MVCFramework.Session,
  MVCFramework.DuckTyping,
  MVCFramework.ApplicationSession,

  Web.HTTPApp,

  Web.WebReq,
  LoggerPro,
  IdGlobal,
  IdGlobalProtocols,
  IdURI,
  Swag.Doc,
  Swag.Common.Types,JsonDataObjects,
    DBXJSON, DBXJSONReflect, REST.Json.Types,

  Soap.EncdDecd,System.NetEncoding, Vcl.ExtCtrls, DelphiZXingQRCode, JPEG, System.UITypes,FMX.Graphics,
  System.Math,
  // DW
  DW.FCMSender,
  // PushIt
  PI.Types, PI.View.Devices, PI.Config,
  // DW
  DW.Classes.Helpers, DW.JSON,
  // PushIt
  PI.Consts, PI.Resources, Funcoes_64;

type
  TfrmMain = class(TForm)
    MainMenu1: TMainMenu;
    Cadastro1: TMenuItem;
    Relatrio1: TMenuItem;
    Modulocker1: TMenuItem;
    Usurio1: TMenuItem;
    UsurioFrontend1: TMenuItem;
    RESTRequest1: TRESTRequest;
    RESTClient1: TRESTClient;
    fdstnstrgjsnlnk1: TFDStanStorageJSONLink;
    Ferramentas1: TMenuItem;
    ImportarCadastrodeUsurios1: TMenuItem;
    IdSSLIOHandlerSocketOpenSSL1: TIdSSLIOHandlerSocketOpenSSL;
    Modulocker2: TMenuItem;
    BoxcomDefeito1: TMenuItem;
    Encomenda1: TMenuItem;
    procedure Modulocker1Click(Sender: TObject);
    procedure Usurio1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure UsurioFrontend1Click(Sender: TObject);
    procedure ImportarCadastrodeUsurios1Click(Sender: TObject);
    procedure Modulocker2Click(Sender: TObject);
    procedure BoxcomDefeito1Click(Sender: TObject);
    procedure Encomenda1Click(Sender: TObject);
  private
    { Private declarations }
    FRedis: IRedisClient;
    class function JSONObjectAs<T: constructor, class>(const JSON: TJsonObject): T;
    procedure FCMSenderErrorHandler(Sender: TObject; const AError: TFCMSenderError);
    procedure FCMSenderResponseHandler(Sender: TObject; const AResponse: TFCMSenderResponse);
    procedure ResponseReceived(const AResponse: string);
  public
    { Public declarations }
  end;


var
  frmMain: TfrmMain;


implementation

uses ufrmModulocker,ufrmUsuario, uDM, util,ufrmUsuarioFrontend,
 IdHashMessageDigest, ufrmImportaUsuario, uFrmRelModulocker,
uFrmRelBoxDefeito, uFrmRelTransacao;


{$R *.dfm}

procedure TfrmMain.BoxcomDefeito1Click(Sender: TObject);
begin
  try
    frmRelBoxDefeito := TfrmRelBoxDefeito.Create(Application);
    frmRelBoxDefeito.ShowModal;
  finally
    FreeAndNil(frmRelBoxDefeito);
  end;
end;

procedure TfrmMain.Encomenda1Click(Sender: TObject);
begin
  try
    frmRelTransacao := TfrmRelTransacao.Create(Application);
    frmRelTransacao.ShowModal;
  finally
    FreeAndNil(frmRelTransacao);
  end;
end;

procedure TfrmMain.FCMSenderErrorHandler(Sender: TObject;
  const AError: TFCMSenderError);
var
  LResponse: string;
begin
  LResponse := Format('Error - %s: %s - %s', [AError.Kind.ToString, AError.ErrorMessage, AError.Content]);
  //TThread.Queue(nil, procedure begin ResponseReceived(LResponse) end);
end;

procedure TfrmMain.FCMSenderResponseHandler(Sender: TObject;
  const AResponse: TFCMSenderResponse);
begin
  //TThread.Queue(nil, procedure begin ResponseReceived(AResponse.Response) end);
  ShowMessage(AResponse.Response);
end;

procedure TfrmMain.FormCreate(Sender: TObject);
begin
  FRedis := nil;

  if (False =True) and (not Assigned(FRedis))then
    FRedis := NewRedisClient;

  DM.FDConnection.Close;
  DM.FDConnection.ConnectionString := util.LoadDatFileFireDac();
  DM.FDConnection.Open;
end;

procedure TfrmMain.ImportarCadastrodeUsurios1Click(Sender: TObject);
begin
  try
    frmImportarUsuario := TfrmImportarUsuario.Create(Application);
    frmImportarUsuario.ShowModal;
  finally
    FreeAndNil(frmImportarUsuario);
  end;
end;

class function TfrmMain.JSONObjectAs<T>(const JSON: TJsonObject): T;
var
  lObj: TObject;
  lSerializer: TMVCJsonDataObjectsSerializer;
begin
  lObj := T.Create;
  try
    lSerializer := TMVCJsonDataObjectsSerializer.Create;
    try
      lSerializer.JsonObjectToObject(JSON, lObj, TMVCSerializationType.stProperties, []);
    finally
      lSerializer.Free;
    end;
  except
    lObj.Free;
    raise;
  end;
  Result := T(lObj);
end;

procedure TfrmMain.Modulocker1Click(Sender: TObject);
begin
  try
    frmModulocker := TfrmModulocker.Create(Application);
    frmModulocker.ShowModal;
  finally
    FreeAndNil(frmModulocker);
  end;
end;

procedure TfrmMain.Modulocker2Click(Sender: TObject);
begin
  try
    FrmRelModulocker := TFrmRelModulocker.Create(Application);
    FrmRelModulocker.ShowModal;
  finally
    FreeAndNil(FrmRelModulocker);
  end;
end;

procedure TfrmMain.ResponseReceived(const AResponse: string);
begin
  //ShowMessage( AResponse);
end;

procedure TfrmMain.Usurio1Click(Sender: TObject);
begin
  try
    frmUsuario := TfrmUsuario.Create(Application);
    frmUsuario.ShowModal;
  finally
    FreeAndNil(frmUsuario);
  end;
end;

procedure TfrmMain.UsurioFrontend1Click(Sender: TObject);
begin
  try
    frmUsuarioFrontend := TfrmUsuarioFrontend.Create(Application);
    frmUsuarioFrontend.ShowModal;
  finally
    FreeAndNil(frmUsuarioFrontend);
  end;
end;

end.
