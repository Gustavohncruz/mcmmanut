unit ufrmUsuario;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, ufrmCadPadrao, Data.DB, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls, Vcl.DBCtrls,
  Vcl.Mask,MVCFramework.RESTClient,MVCFramework.Serializer.Defaults, MVCFramework.Serializer.JsonDataObjects;

type
  TfrmUsuario = class(TfrmCadPadrao)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    dslsStatus: TDataSource;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    dbeTelefone: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    dsSimNao: TDataSource;
    DBLookupComboBox2: TDBLookupComboBox;
    Label8: TLabel;
    Label9: TLabel;
    DBLookupComboBox3: TDBLookupComboBox;
    Label10: TLabel;
    pcMCM: TPageControl;
    tsMCM: TTabSheet;
    dsMCM: TDataSource;
    dbgMCM: TDBGrid;
    GroupBox1: TGroupBox;
    dbgComplemento: TDBGrid;
    dsComplemento: TDataSource;
    dsStatusMCM: TDataSource;
    dsSimNaoADM: TDataSource;
    dblcbSimNaoADM: TDBLookupComboBox;
    dblcbStatusMCM: TDBLookupComboBox;
    dblcbMCM: TDBLookupComboBox;
    dslsMCM: TDataSource;
    dslsComplementoPadrao: TDataSource;
    dblcbComplementoPadrao: TDBLookupComboBox;
    Panel1: TPanel;
    sbAdicionaItem: TSpeedButton;
    SpeedButton2: TSpeedButton;
    procedure btnPesquisarClick(Sender: TObject);
    procedure pgcPrincipalChange(Sender: TObject);
    procedure dbgMCMDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure FormShow(Sender: TObject);
    procedure dbgPesquisaDblClick(Sender: TObject);
    procedure dsMCMStateChange(Sender: TObject);
    procedure dsComplementoStateChange(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure edtPesquisarKeyPress(Sender: TObject; var Key: Char);
    procedure dbgComplementoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbgMCMKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnIncluirClick(Sender: TObject);
    procedure dblcbMCMExit(Sender: TObject);
    procedure dbeTelefoneExit(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbgComplementoDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure dblcbMCMClick(Sender: TObject);
    procedure btnCopiarClick(Sender: TObject);
    procedure dsComplementoDataChange(Sender: TObject; Field: TField);
    procedure sbAdicionaItemClick(Sender: TObject);
  private
    { Private declarations }
    _lComplementoPadrao, _SimNaoADM, _lStatusMCM : Boolean;
  public
    { Public declarations }
    procedure FilterUsuario( Filter : String );
  end;

var
  frmUsuario: TfrmUsuario;

implementation

uses uDMUsuario, uDM, util,IdIcmpClient;

{$R *.dfm}

procedure TfrmUsuario.btnCancelarClick(Sender: TObject);
begin
  if Application.MessageBox(PChar('Deseja cancelar as alterações realizadas?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  try
    Screen.Cursor := crHourGlass;

    if DMUsuario.qryMCM.State in[dsEdit,dsInsert] then
      DMUsuario.qryMCM.Post;

    if DMUsuario.qryUsuario.State in[dsEdit,dsInsert] then
      DMUsuario.qryUsuario.Post;

    if DMUsuario.qryComplemento.State in[dsEdit,dsInsert] then
      DMUsuario.qryComplemento.Post;

    if DMUsuario.qryMCM.ChangeCount > 0 then
      DMUsuario.qryMCM.CancelUpdates;

    if DMUsuario.qryUsuario.ChangeCount > 0 then
      DMUsuario.qryUsuario.CancelUpdates;

    if DMUsuario.qryComplemento.ChangeCount > 0 then
      DMUsuario.qryComplemento.CancelUpdates;

    if DMUsuario._lInsert then
      pgcPrincipal.ActivePage := tsPesquisa;

    DMUsuario.qrylsMCM.Close;
    dblcbMCM.Visible := False;
    dblcbComplementoPadrao.Visible := False;
    dblcbSimNaoADM.Visible := False;
    dblcbStatusMCM.Visible := False;
  finally
    Screen.Cursor := crDefault;
    DM._lInsert := False;
    inherited;
  end;
end;

procedure TfrmUsuario.btnCopiarClick(Sender: TObject);
  function EstaVivo(IP: String): boolean;
  var  Pingador: tIdIcmpClient;
  begin
    Pingador :=  tIdIcmpClient.Create(nil);
    with Pingador do begin
      Host := IP;
      ReceiveTimeout := 500;
      Ping;
        if ReplyStatus.BytesReceived > 0 then
        result := true
        else
        result := false;
    end;
  end;
begin
  inherited;
  if EstaVivo(edtPesquisar.Text) then
    ShowMessage('Vivo')
    else
    ShowMessage('Morto');
end;

procedure TfrmUsuario.btnIncluirClick(Sender: TObject);
begin
  inherited;
  DMUsuario._lInsert := True;

  tsManutencao.TabVisible := True;
  pgcPrincipal.ActivePage := tsManutencao;
  pgcPrincipalChange(Sender);

  DMUsuario.qryUsuario.Insert;
  DMUsuario.qryMCM.Insert;
  DMUsuario.qryMCM.Post;
  //DMUsuario.qryInstall.Insert;
  //DMUsuario.qryMCM.Insert;
end;

procedure TfrmUsuario.btnPesquisarClick(Sender: TObject);
begin
  inherited;
  FilterUsuario(edtPesquisar.Text);
end;

procedure TfrmUsuario.btnSalvarClick(Sender: TObject);
var nQtdeErros: Integer;
    cMsgErro: string;
    cUrl, cBody: string;
    lComplementoValido: Boolean;
begin
  inherited;
  {if not DMUsuario._lInsert then
    if Application.MessageBox(PChar('Deseja salvar as alterações realizadas?'), 'Pergunta', MB_YESNO +
        MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
      Exit;

  if ValidarCampoObrigatorio = False then
    Exit;}

  if lObrigatorio = False then
    Exit;

  if DMUsuario.qryUsuario.State in[dsEdit,dsInsert] then
  begin
    DMUsuario.qryUsuarioDTUPDATE.AsDateTime := RetornaHoraGMT;
    DMUsuario.qryUsuario.Post;
  end
  else
  begin
    DMUsuario.qryUsuario.Edit;
    DMUsuario.qryUsuarioDTUPDATE.AsDateTime := RetornaHoraGMT;
    DMUsuario.qryUsuario.Post;
  end;

  if DMUsuario.qryMCM.State in[dsEdit,dsInsert] then
    DMUsuario.qryMCM.Post;

  if DMUsuario.qryComplemento.State in[dsEdit,dsInsert] then
    DMUsuario.qryComplemento.Post;

  //Verifico se todos complementos foram preenchidos
  try
    lComplementoValido := True;
    DMUsuario.qryComplemento.First;
    while not DMUsuario.qryComplemento.Eof do
    begin
      if DMUsuario.qryComplementoVLCOMPLEMENTO.AsString = '' then
      begin
        Application.MessageBox(PChar('O valor do complemento deve ser preenchido.'), 'Aviso', MB_OK + MB_OK);
        Break;
        lComplementoValido := False;
      end;
      DMUsuario.qryComplemento.Next;
    end;
  finally

  end;

  if lComplementoValido = False then
    Exit;

  try
    Screen.Cursor := crHourGlass;

    DM.FDConnection.StartTransaction;
    nQtdeErros := 0;

    try
      if DMUsuario.qryUsuario.ChangeCount > 0 then
      begin
        nQtdeErros := DMUsuario.qryUsuario.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar Usuario.');

        DMUsuario.qryUsuario.CommitUpdates;
      end;

      if DMUsuario.qryMCM.ChangeCount > 0 then
      begin
        nQtdeErros := DMUsuario.qryMCM.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar MCM.');

        DMUsuario.qryMCM.CommitUpdates;
      end;

      if DMUsuario.qryComplemento.ChangeCount > 0 then
      begin
        nQtdeErros := DMUsuario.qryComplemento.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar Complemento.');

        DMUsuario.qryComplemento.CommitUpdates;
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
      Application.MessageBox(PChar('Registro salvo com sucesso'), 'Sucesso', MB_OK + MB_OK);

      try
        Screen.Cursor := crHourGlass;
        DMUsuario.qryMCM.DisableControls;
        DMUsuario.qryMCM.First;
        while not DMUsuario.qryMCM.Eof do
        begin

          begin
          //cUrl := Format('/action/v1/%d',[ DMUsuario.qryMCMIDMCM.AsInteger ]);
          cUrl := '/v1/mlproxy/action';
          cBody := Format('{"tid": %d,"action":0,"args":{}}',[ Random(MAXINT) ]);

          SendCommand(DMUsuario.qryMCMIP.AsString, cUrl, cBody,2,DMUsuario.qryMCMIDMCM.AsInteger);
          end;
          DMUsuario.qryMCM.Next;
        end;
      finally
        DMUsuario.qryMCM.EnableControls;
        Screen.Cursor := crDefault;
      end;

      DM._lInsert := False;

      pgcPrincipal.ActivePage := tsPesquisa;
      pgcPrincipalChange(Sender);
      btnPesquisarClick(Sender);
    end
    else
      Application.MessageBox(PChar(cMsgErro), 'Aviso', MB_OK + MB_OK);
  end;
end;

procedure TfrmUsuario.dbeTelefoneExit(Sender: TObject);
begin
  inherited;
  if SoNumero(dbeTelefone.Text) = '' then
    Exit;

  dbeTelefone.Text := SoNumero(dbeTelefone.Text);

  {if not IsValidCelular(dbeTelefone.Text) then
  begin
    Application.MessageBox(PChar('Telefone Inválido!'), 'Erro', MB_OK + MB_OK);
    dbeTelefone.SetFocus;
    dbeTelefone.SelectAll;
    Exit;
  end;}
end;

procedure TfrmUsuario.dbgPesquisaDblClick(Sender: TObject);
begin
  if DMUsuario.qryPesquisa.IsEmpty then
    Exit;

  pgcPrincipal.ActivePage := tsManutencao;
  pgcPrincipalChange(Sender);
end;

procedure TfrmUsuario.dblcbMCMClick(Sender: TObject);
var nOrdem: Integer;
begin
  inherited;
  if DMUsuario._lInsert then
  begin
    if ((not DMUsuario.qrylsComplementoMCM.IsEmpty) and (DMUsuario.qrylsComplementoMCMIDMCM.AsInteger <> DMUsuario.qryComplementoIDMCM.AsInteger)) then
    begin
      nOrdem := 1;

      if not (DMUsuario.qryMCM.State in [dsEdit,dsInsert]) then
        DMUsuario.qryMCM.Edit;

      DMUsuario.qryMCMDSMCM.AsString := DMUsuario.qrylsMCMDSMCM.AsString;
      DMUsuario.qryMCMIDUSUARIO.AsInteger := DMUsuario.qryUsuarioIDUSUARIO.AsInteger;
      DMUsuario.qryMCMIDGRUPOUSUARIO.AsInteger := DMUsuario.qrylsMCMIDGRUPOUSUARIO.AsInteger;
      DMUsuario.qryMCMIDCIDADE.AsInteger := DMUsuario.qrylsMCMIDCIDADE.AsInteger;
      DMUsuario.qryMCMLOGRADOURO.AsString := DMUsuario.qrylsMCMLOGRADOURO.AsString;
      DMUsuario.qryMCMNUMERO.AsString := DMUsuario.qrylsMCMNUMERO.AsString;
      DMUsuario.qryMCMCOMPLEMENTO.AsString := DMUsuario.qrylsMCMCOMPLEMENTO.AsString;
      DMUsuario.qryMCMBAIRRO.AsString := DMUsuario.qrylsMCMBAIRRO.AsString;
      DMUsuario.qryMCMCEP.AsString := DMUsuario.qrylsMCMCEP.AsString;
      DMUsuario.qryMCMIDENDERECO.AsInteger := DMUsuario.qrylsMCMIDENDERECO.AsInteger;
      DMUsuario.qryMCM.Post;

      DMUsuario.qrylsComplementoMCM.First;
      while not DMUsuario.qrylsComplementoMCM.Eof do
      begin
        DMUsuario.qryComplemento.Insert;
        DMUsuario.qryComplementoORDEM.AsInteger := nOrdem;
        DMUsuario.qryComplementoDSCOMPLEMENTO.AsString := DMUsuario.qrylsComplementoMCMDSCOMPLEMENTO.AsString;
        DMUsuario.qryComplementoIDTIPOCOMPLEMENTO.AsInteger := DMUsuario.qrylsComplementoMCMIDTIPOCOMPLEMENTO.AsInteger;
        DMUsuario.qryComplementoIDENDERECO.AsInteger := DMUsuario.qryMCMIDENDERECO.AsInteger; //provisório
        DMUsuario.qryComplemento.Post;

        nOrdem := nOrdem + 1;
        DMUsuario.qrylsComplementoMCM.Next;
      end;
    end;

  end;
end;

procedure TfrmUsuario.dblcbMCMExit(Sender: TObject);
var nOrdem: Integer;
begin
  inherited;
  {if DMUsuario._lInsert then
  begin
    if ((not DMUsuario.qrylsComplementoMCM.IsEmpty) and (DMUsuario.qrylsComplementoMCMIDMCM.AsInteger <> DMUsuario.qryComplementoIDMCM.AsInteger)) then
    begin
      nOrdem := 1;

      if not (DMUsuario.qryMCM.State in [dsEdit,dsInsert]) then
        DMUsuario.qryMCM.Edit;

      DMUsuario.qryMCMDSMCM.AsString := DMUsuario.qrylsMCMDSMCM.AsString;
      DMUsuario.qryMCMIDUSUARIO.AsInteger := DMUsuario.qryUsuarioIDUSUARIO.AsInteger;
      DMUsuario.qryMCMIDGRUPOUSUARIO.AsInteger := DMUsuario.qrylsMCMIDGRUPOUSUARIO.AsInteger;
      DMUsuario.qryMCMIDCIDADE.AsInteger := DMUsuario.qrylsMCMIDCIDADE.AsInteger;
      DMUsuario.qryMCMLOGRADOURO.AsString := DMUsuario.qrylsMCMLOGRADOURO.AsString;
      DMUsuario.qryMCMNUMERO.AsString := DMUsuario.qrylsMCMNUMERO.AsString;
      DMUsuario.qryMCMCOMPLEMENTO.AsString := DMUsuario.qrylsMCMCOMPLEMENTO.AsString;
      DMUsuario.qryMCMBAIRRO.AsString := DMUsuario.qrylsMCMBAIRRO.AsString;
      DMUsuario.qryMCMCEP.AsString := DMUsuario.qrylsMCMCEP.AsString;

      DMUsuario.qryComplemento.Close;
      DMUsuario.qryComplemento.Params.ParamByName('IDUSUARIO').AsInteger := DMUsuario.qryUsuarioIDUSUARIO.AsInteger;
      DMUsuario.qryComplemento.Open;

      DMUsuario.qrylsComplementoMCM.First;
      while not DMUsuario.qrylsComplementoMCM.Eof do
      begin
        DMUsuario.qryComplemento.Insert;
        DMUsuario.qryComplementoORDEM.AsInteger := nOrdem;
        DMUsuario.qryComplementoDSCOMPLEMENTO.AsString := DMUsuario.qrylsComplementoMCMDSCOMPLEMENTO.AsString;
        DMUsuario.qryComplementoIDTIPOCOMPLEMENTO.AsInteger := DMUsuario.qrylsComplementoMCMIDTIPOCOMPLEMENTO.AsInteger;
        DMUsuario.qryComplemento.Post;

        nOrdem := nOrdem + 1;
        DMUsuario.qrylsComplementoMCM.Next;
      end;
    end;

  end; }
end;

procedure TfrmUsuario.dbgComplementoDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  inherited;
  dblcbComplementoPadrao.Visible := False;

  if (gdFocused in State) then
  begin
    if not DMUsuario.qrylsComplementoPadrao.IsEmpty then
    begin
      if DMUsuario.qrylsComplementoPadrao.Locate('IDTIPOCOMPLEMENTO',DMUsuario.qryComplementoIDTIPOCOMPLEMENTO.AsInteger,[]) then
      begin
        if (Column.Field.FieldName = 'VLCOMPLEMENTO') and _lComplementoPadrao then
          with dblcbComplementoPadrao do
          begin
            Left := Rect.Left + TDbgrid(Sender).Left + 2;
            Top := Rect.Top + TDbgrid(Sender).Top + 2;
            Width := Rect.Right - Rect.Left;
            Width := Rect.Right - Rect.Left;
            Height := Rect.Bottom - Rect.Top;
            Visible := True;
          end;
      end;
    end;
  end;
end;

procedure TfrmUsuario.dbgComplementoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  { Não permite excluir }
  if  Key = VK_DELETE then
      Key := VK_NONAME;

  { Não permite incluir }
  Key := NaoInsereDBGrid( TDBGrid(Sender), TDBGrid(Sender).DataSource.DataSet, Key );
end;

procedure TfrmUsuario.dbgMCMDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  inherited;
  if (gdFocused in State) then
  begin
    dblcbSimNaoADM.Visible := False;
    dblcbStatusMCM.Visible := False;

    if (Column.Field.FieldName = 'FLUSERADM_STR') then
    begin
      //if _SimNaoADM then
      begin
        with dblcbSimNaoADM do
        begin
          Left := Rect.Left + TDbgrid(Sender).Left + 2;
          Top := Rect.Top + TDbgrid(Sender).Top + 2;
          Width := Rect.Right - Rect.Left;
          Width := Rect.Right - Rect.Left;
          Height := Rect.Bottom - Rect.Top;
          Visible := True;
        end;
      end;
    end;

    if (Column.Field.FieldName = 'NOME') then
    begin
      //if _lStatusMCM then
      begin
        with dblcbStatusMCM do
        begin
          Left := Rect.Left + TDbgrid(Sender).Left + 2;
          Top := Rect.Top + TDbgrid(Sender).Top + 2;
          Width := Rect.Right - Rect.Left;
          Width := Rect.Right - Rect.Left;
          Height := Rect.Bottom - Rect.Top;
          Visible := True;
        end;
      end;
    end;

    if DMUsuario._lInsert then
    begin
      if (Column.Field.FieldName = 'DSMCM') then
      with dblcbMCM do
      begin
        Left := Rect.Left + TDbgrid(Sender).Left + 2;
        Top := Rect.Top + TDbgrid(Sender).Top + 2;
        Width := Rect.Right - Rect.Left;
        Width := Rect.Right - Rect.Left;
        Height := Rect.Bottom - Rect.Top;
        Visible := True;
      end;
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

procedure TfrmUsuario.dbgMCMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  { Não permite excluir }
  if  Key = VK_DELETE then
      Key := VK_NONAME;

  { Não permite incluir }
  Key := NaoInsereDBGrid( TDBGrid(Sender), TDBGrid(Sender).DataSource.DataSet, Key );
end;

procedure TfrmUsuario.dsComplementoDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  DMUsuario.qrylsComplementoPadrao.Close;
  DMUsuario.qrylsComplementoPadrao.ParamByName('IDENDERECO').AsInteger := DMUsuario.qrylsMCMIDENDERECO.AsInteger;
  DMUsuario.qrylsComplementoPadrao.ParamByName('IDTIPOCOMPLEMENTO').AsInteger := DMUsuario.qryComplementoIDTIPOCOMPLEMENTO.AsInteger;
  DMUsuario.qrylsComplementoPadrao.Open;

  _lComplementoPadrao := (not DMUsuario.qrylsComplementoPadrao.IsEmpty);
end;

procedure TfrmUsuario.dsComplementoStateChange(Sender: TObject);
begin
  inherited;
  if ((dsComplemento.State in[dsEdit,dsInsert]) and not( dsPrincipal.State in[dsEdit,dsInsert])) then
    DMUsuario.qryUsuario.Edit;
end;

procedure TfrmUsuario.dsMCMStateChange(Sender: TObject);
begin
  inherited;
  if ((dsMCM.State in[dsEdit,dsInsert]) and not(dsPrincipal.State in[dsEdit,dsInsert])) then
    DMUsuario.qryUsuario.Edit;
end;

procedure TfrmUsuario.edtPesquisarKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if Key = #13 then
    FilterUsuario(edtPesquisar.Text);
end;

procedure TfrmUsuario.FilterUsuario(Filter: String);
var
  SQLString,cWhere : String;
const
  SQLUSUARIO : String =
    ' SELECT DISTINCT TOP 500 U.IDUSUARIO, U.NMUSUARIO, U.TELEFONE, U.SYSTEMOP, U.VERSIONOP, U.STUSUARIO, U.DTUPDATE, '+
    'CASE ISNULL(U.FLCADEIRANTE,0) WHEN 0 THEN ''NAO'' ELSE ''SIM'' END FLCADEIRANTE_STR, U.UUIDUSUARIO,U.FLCADEIRANTE, '+
    'CASE ISNULL(U.NOTIFYWPP,0) WHEN 0 THEN ''NAO'' ELSE ''SIM'' END NOTIFYWPP_STR, ST.NOME SITUACAO,U.NOTIFYWPP, '+
    '( select MIN(DTACAO) from MLLOG WHERE MLLOG.ID = U.IDUSUARIO ) DTINC'+
    ' FROM MLUSUARIO U WITH(NOLOCK) '+
    ' JOIN MLSTUSUARIO ST WITH(NOLOCK) ON ( ISNULL(U.STUSUARIO,0) = ST.IDSTUSUARIO ) '+
    ' JOIN MLUSUARIO_MLENDERECO UE WITH(NOLOCK) ON ( UE.IDUSUARIO = U.IDUSUARIO ) '+
    ' JOIN MLCOMPLEMENTO C WITH(NOLOCK) ON ( C.IDENDERECO = UE.IDENDERECO ) '+
    ' JOIN MLGRUPOUSUARIO_MLUSUARIO GU WITH(NOLOCK) ON ( GU.IDUSUARIO = U.IDUSUARIO ) '+
    '   %s '+
    ' ORDER BY IDUSUARIO DESC ';
begin
  try
    Screen.Cursor := crHourGlass;

    cWhere := '';

    if Trim( filter ) <> '' then
    begin
      cWhere :=
        '   WHERE '+
        '     (U.IDUSUARIO = %d ) OR '+
        '     (U.NMUSUARIO LIKE %s ) OR '+
        '     (U.TELEFONE LIKE %s ) OR '+
        '     (U.FLCADEIRANTE LIKE %s ) OR '+
        '     (TRY_CONVERT(UNIQUEIDENTIFIER, U.UUIDUSUARIO) LIKE %s ) OR '+
        '     (ST.NOME LIKE %s ) ';


      cWhere := Format( cWhere,
                        [ strToIntDef(filter,-1),
                          quotedStr( '%' + filter + '%' ),
                          quotedStr( '%' + filter + '%' ),
                          quotedStr( '%' + filter + '%' ),
                          quotedStr( '%' + filter + '%' ),
                          quotedStr( '%' + filter + '%' )
                        ] );
    end;

    SQLString := Format( SQLUSUARIO,[ cWhere ] );

    DMUsuario.qryPesquisa.DisableControls;
    DMUsuario.qryPesquisa.Close;
    DMUsuario.qryPesquisa.SQL.Text := SQLString;
    DMUsuario.qryPesquisa.Open;

    sbPesquisa.Panels[0].Text := 'Quantidade de Registros: '+ IntToStr(DMUsuario.qryPesquisa.RowsAffected) ;

    tsManutencao.TabVisible := not DMUsuario.qryPesquisa.IsEmpty;

    try edtPesquisar.SetFocus; except end;
  finally
    DMUsuario.qryPesquisa.First;
    DMUsuario.qryPesquisa.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmUsuario.FormShow(Sender: TObject);
begin
  inherited;
  FilterUsuario(edtPesquisar.Text);
  _lComplementoPadrao := False;
end;

procedure TfrmUsuario.pgcPrincipalChange(Sender: TObject);
var nIDUSUARIO  : Integer;
begin
  inherited;

  if pgcPrincipal.ActivePage <> tsManutencao then
    Exit;

  if pgcPrincipal.ActivePage = tsPesquisa then
    DMUsuario._lInsert := False;

  if DMUsuario._lInsert then
  begin
    nIDUSUARIO := -1;
  end
  else
  begin
    nIDUSUARIO := DMUsuario.qryPesquisaIDUSUARIO.AsInteger;
  end;

  dblcbStatusMCM.Visible := False;
  dblcbMCM.Visible := False;

  DMUsuario.qryUsuario.Close;
  DMUsuario.qryUsuario.Params.ParamByName('IDUSUARIO').AsInteger := nIDUSUARIO;
  DMUsuario.qryUsuario.Open;

  DMUsuario.qryMCM.Close;
  DMUsuario.qryMCM.Params.ParamByName('IDUSUARIO').AsInteger := nIDUSUARIO;
  DMUsuario.qryMCM.Open;

  DMUsuario.qryComplemento.Close;
  DMUsuario.qryComplemento.Params.ParamByName('IDUSUARIO').AsInteger := nIDUSUARIO;
  DMUsuario.qryComplemento.Open;

  DMUsuario.qrylstSimNao.Close;
  DMUsuario.qrylstSimNao.Open;

  DMUsuario.qrylstSimNaoADM.Close;
  DMUsuario.qrylstSimNaoADM.Open;

  DMUsuario.qrylsStatusUsuario.Close;
  DMUsuario.qrylsStatusUsuario.Open;

  DMUsuario.qrylsStatusMCM.Close;
  DMUsuario.qrylsStatusMCM.Open;

  DMUsuario.qrylsMCM.Close;
  DMUsuario.qrylsMCM.Open;
end;

procedure TfrmUsuario.sbAdicionaItemClick(Sender: TObject);
begin
  inherited;
  DMUsuario._lInsert := True;
  DMUsuario.qryMCM.Insert;
end;

end.
