unit ufrmUsuarioFrontend;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, ufrmCadPadrao, Data.DB, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls, Vcl.Mask,
  Vcl.DBCtrls;

type
  TfrmUsuarioFrontend = class(TfrmCadPadrao)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    dbeTelefone: TDBEdit;
    Label4: TLabel;
    dbeLogin: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    btnRedefinirSenha: TButton;
    Label8: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    dslstSimNao: TDataSource;
    dsGrupoUsuario: TDataSource;
    dsMCM: TDataSource;
    dslstSimNaoADM: TDataSource;
    dslstSimNaoStatus: TDataSource;
    dslstGrupoUsuario: TDataSource;
    pgcGrupoUsuario: TPageControl;
    tsGrupo: TTabSheet;
    GroupBox1: TGroupBox;
    dbgMCM: TDBGrid;
    dbgGrupoUsuario: TDBGrid;
    dblcbGrupoUsuario: TDBLookupComboBox;
    dblcbSimNaoADM: TDBLookupComboBox;
    dblcbSimNaoStatus: TDBLookupComboBox;
    Panel7: TPanel;
    SpeedButton4: TSpeedButton;
    SpeedButton10: TSpeedButton;
    lblAlerta: TLabel;
    procedure dbgGrupoUsuarioDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure FormShow(Sender: TObject);
    procedure pgcPrincipalChange(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtPesquisarKeyPress(Sender: TObject; var Key: Char);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnRedefinirSenhaClick(Sender: TObject);
    procedure btnPesquisarClick(Sender: TObject);
    procedure dbgPesquisaDblClick(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton10Click(Sender: TObject);
    procedure dbgMCMDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure dblcbGrupoUsuarioClick(Sender: TObject);
    procedure dbgGrupoUsuarioExit(Sender: TObject);
    procedure dbgGrupoUsuarioKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbeTelefoneExit(Sender: TObject);
    procedure dsGrupoUsuarioStateChange(Sender: TObject);
    procedure dbeLoginExit(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure FilterUsuario( Filter : String );
  end;

var
  frmUsuarioFrontend: TfrmUsuarioFrontend;

implementation
uses uDMUsuarioOffice, uDM, util, FireDAC.Comp.Client;

{$R *.dfm}

procedure TfrmUsuarioFrontend.btnCancelarClick(Sender: TObject);
begin
  if Application.MessageBox(PChar('Deseja cancelar as alterações realizadas?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  try
    Screen.Cursor := crHourGlass;

    {if DMUsuarioOffice.qryUsuario.State in[dsEdit,dsInsert] then
      DMUsuarioOffice.qryUsuario.Post;

    if DMUsuarioOffice.qryGrupoUsuario.State in[dsEdit,dsInsert] then
      DMUsuarioOffice.qryGrupoUsuario.Post;}

    //if DMUsuarioOffice.qryUsuario.ChangeCount > 0 then
      DMUsuarioOffice.qryUsuario.CancelUpdates;

    //if DMUsuarioOffice.qryGrupoUsuario.ChangeCount > 0 then
      DMUsuarioOffice.qryGrupoUsuario.CancelUpdates;

    if DMUsuarioOffice._lInsert then
      pgcPrincipal.ActivePage := tsPesquisa;

    DMUsuarioOffice.qryMCM.Close;

    dblcbSimNaoADM.Visible := False;
    dblcbSimNaoStatus.Visible := False;
    dblcbGrupoUsuario.Visible := False;
  finally
    Screen.Cursor := crDefault;
    DMUsuarioOffice._lInsert := False;
    inherited;
  end;
end;

procedure TfrmUsuarioFrontend.btnExcluirClick(Sender: TObject);
var conn: TFDConnection;
  qry: TFDQuery;
begin
  inherited;
  if Application.MessageBox(PChar('Deseja realmente excluir esse usuário?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  if Application.MessageBox(PChar('Todos os logs relacionados a esse usuário serão apagados, deseja realmente prosseguir?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  try
    Screen.Cursor := crHourGlass;

    conn := CreateFDConnection();
    qry := CreateFDQuery(conn);

    conn.StartTransaction;
    qry.Close;
    qry.SQL.Text :=
      ' DELETE FROM MLGRUPOUSUARIOBACKOFFICE_MLUSUARIOOFFICE WHERE IDUSUARIO='+IntToStr( DMUsuarioOffice.qryPesquisaIDUSUARIO.AsInteger)+
      ' DELETE FROM MLUSUARIOOFFICE WHERE IDUSUARIO='+IntToStr( DMUsuarioOffice.qryPesquisaIDUSUARIO.AsInteger);

    try
      qry.ExecSQL;
      conn.Commit;
      Application.MessageBox(PChar('Registro excluido com sucesso'), 'Sucesso', MB_OK + MB_OK);

      pgcPrincipal.ActivePage := tsPesquisa;
      pgcPrincipalChange(Sender);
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

procedure TfrmUsuarioFrontend.btnIncluirClick(Sender: TObject);
begin
  DMUsuarioOffice._lInsert := True;

  pgcPrincipal.ActivePage := tsManutencao;
  pgcPrincipalChange(Sender);

  DMUsuarioOffice.qryUsuario.Insert;
end;

procedure TfrmUsuarioFrontend.btnPesquisarClick(Sender: TObject);
begin
  inherited;
  FilterUsuario(edtPesquisar.Text);
end;

procedure TfrmUsuarioFrontend.btnRedefinirSenhaClick(Sender: TObject);
begin
  inherited;
  if Application.MessageBox(PChar('Deseja realmente redefinir a senha do usuário para o valor padrão?' +#13+#10 +'A senha será redefinida para: Alterar@123'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  DMUsuarioOffice.qryUsuario.Edit;
  DMUsuarioOffice.qryUsuarioSENHA.AsString := '050b1ded0ba590a3f053f9e0cf09b001d531970616ee43148e917563bdf0c8f2';
  //DMUsuarioOffice.qryUsuario.Post;
end;

procedure TfrmUsuarioFrontend.btnSalvarClick(Sender: TObject);
var nQtdeErros: Integer;
    cMsgErro: string;
begin
  inherited;

  if lObrigatorio = False then
    Exit;

  if DMUsuarioOffice.qryUsuario.State in[dsEdit,dsInsert] then
    DMUsuarioOffice.qryUsuario.Post;

  if DMUsuarioOffice.qryGrupoUsuario.State in[dsEdit,dsInsert] then
    DMUsuarioOffice.qryGrupoUsuario.Post;

  try
    Screen.Cursor := crHourGlass;

    DM.FDConnection.StartTransaction;
    nQtdeErros := 0;

    try
      if DMUsuarioOffice.qryUsuario.ChangeCount > 0 then
      begin
        nQtdeErros := DMUsuarioOffice.qryUsuario.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar Usuario.');

        DMUsuarioOffice.qryUsuario.CommitUpdates;
      end;

      if DMUsuarioOffice.qryGrupoUsuario.ChangeCount > 0 then
      begin
        nQtdeErros := DMUsuarioOffice.qryGrupoUsuario.ApplyUpdates;

        if nQtdeErros > 0 then
          raise Exception.Create('Erro ao salvar Grupo.');

        DMUsuarioOffice.qryGrupoUsuario.CommitUpdates;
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
    DMUsuarioOffice._lInsert := False;

    if nQtdeErros = 0 then
    begin
      DM.FDConnection.Commit;
      Application.MessageBox(PChar('Registro salvo com sucesso'), 'Sucesso', MB_OK + MB_OK);
      pgcPrincipal.ActivePage := tsPesquisa;
      pgcPrincipalChange(Sender);
      btnPesquisarClick(Sender);
    end
    else
      Application.MessageBox(PChar(cMsgErro), 'Aviso', MB_OK + MB_OK);
  end;
end;

procedure TfrmUsuarioFrontend.dbeLoginExit(Sender: TObject);
begin
  inherited;
  if Trim(dbeLogin.Text) = '' then
    Exit;

  if not (DMUsuarioOffice.qryUsuario.State in [dsEdit,dsInsert]) then
    Exit;

  DMUsuarioOffice.qryAux.Close;
  DMUsuarioOffice.qryAux.SQL.Text :=
    ' SELECT * '+
    ' FROM MLUSUARIOOFFICE WITH(NOLOCK)'+
    ' WHERE LOGIN = '+QuotedStr( dbeLogin.Text)+
    ' AND IDUSUARIO <> '+ IntToStr(DMUsuarioOffice.qryUsuarioIDUSUARIO.AsInteger);
  DMUsuarioOffice.qryAux.Open;

  if not DMUsuarioOffice.qryAux.IsEmpty then
  begin
    lblAlerta.Visible := True;
    dbeLogin.SetFocus;
  end
  else
  begin
    lblAlerta.Visible := False;
  end;
end;

procedure TfrmUsuarioFrontend.dbeTelefoneExit(Sender: TObject);
begin
  inherited;
  if SoNumero(dbeTelefone.Text) = '' then
    Exit;

  dbeTelefone.Text := SoNumero(dbeTelefone.Text);

  if not IsValidCelular(dbeTelefone.Text) then
  begin
    Application.MessageBox(PChar('Telefone Inválido!'), 'Erro', MB_OK + MB_OK);
    dbeTelefone.SetFocus;
    dbeTelefone.SelectAll;
    Exit;
  end;
end;

procedure TfrmUsuarioFrontend.dbgGrupoUsuarioDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  inherited;
  if (gdFocused in State) then
  begin
    if not (DMUsuarioOffice.qryGrupoUsuario.State in [dsInsert]) then
    begin
      if dblcbSimNaoADM.Visible then
        dblcbSimNaoADM.Visible := False;

      if dblcbSimNaoStatus.Visible then
        dblcbSimNaoStatus.Visible := False;

      if dblcbGrupoUsuario.Visible then
        dblcbGrupoUsuario.Visible := False;
    end;

    if (Column.Field.FieldName = 'FLUSERADM_STR') then
    with dblcbSimNaoADM do
    begin
      Left := Rect.Left + TDbgrid(Sender).Left + 2;
      Top := Rect.Top + TDbgrid(Sender).Top + 2;
      Width := Rect.Right - Rect.Left;
      Width := Rect.Right - Rect.Left;
      Height := Rect.Bottom - Rect.Top;
      Visible := True;
    end;

    if (Column.Field.FieldName = 'NOME') then
    with dblcbSimNaoStatus do
    begin
      Left := Rect.Left + TDbgrid(Sender).Left + 2;
      Top := Rect.Top + TDbgrid(Sender).Top + 2;
      Width := Rect.Right - Rect.Left;
      Width := Rect.Right - Rect.Left;
      Height := Rect.Bottom - Rect.Top;
      Visible := True;
    end;

    if (Column.Field.FieldName = 'DSGRUPO') then
    with dblcbGrupoUsuario do
    begin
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

procedure TfrmUsuarioFrontend.dbgGrupoUsuarioExit(Sender: TObject);
begin
  inherited;
  if not (DMUsuarioOffice.qryGrupoUsuario.State in [dsInsert]) then
  begin
    if not dblcbSimNaoADM.Focused then
      dblcbSimNaoADM.Visible := False;

    if not dblcbSimNaoStatus.Focused then
      dblcbSimNaoStatus.Visible := False;

    if not dblcbGrupoUsuario.Focused then
      dblcbGrupoUsuario.Visible := False;
  end;
end;

procedure TfrmUsuarioFrontend.dbgGrupoUsuarioKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  { Não permite excluir }
  if  Key = VK_DELETE then
      Key := VK_NONAME;

  { Não permite incluir }
  Key := NaoInsereDBGrid( TDBGrid(Sender), TDBGrid(Sender).DataSource.DataSet, Key );
end;

procedure TfrmUsuarioFrontend.dbgMCMDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  inherited;
  if not odd(TDbgrid(Sender).DataSource.DataSet.RecNo) then
    if not (gdSelected in State) then
      begin
      TDbgrid(Sender).Canvas.Brush.Color := clMoneyGreen;
      TDbgrid(Sender).Canvas.FillRect(Rect);
      TDbgrid(Sender).DefaultDrawDataCell(rect,Column.Field,state);
    end;
end;

procedure TfrmUsuarioFrontend.dbgPesquisaDblClick(Sender: TObject);
begin
  inherited;
  if DMUsuarioOffice.qryPesquisa.IsEmpty then
    Exit;

  pgcPrincipal.ActivePage := tsManutencao;
  pgcPrincipalChange(Sender);
end;

procedure TfrmUsuarioFrontend.dblcbGrupoUsuarioClick(Sender: TObject);
begin
  inherited;
  //if DMUsuarioOffice.qryGrupoUsuarioIDGRUPOUSUARIO.AsInteger <> DMUsuarioOffice.qrylstGrupoUsuarioIDGRUPOUSUARIO.AsInteger then
  begin
    if not (dsGrupoUsuario.State in[dsInsert,dsEdit]) then
      DMUsuarioOffice.qryGrupoUsuario.Edit;

    DMUsuarioOffice.qryGrupoUsuarioIDGRUPOUSUARIO.AsInteger := DMUsuarioOffice.qrylstGrupoUsuarioIDGRUPOUSUARIO.AsInteger;
    DMUsuarioOffice.qryGrupoUsuarioDSGRUPO.AsString := DMUsuarioOffice.qrylstGrupoUsuarioDSGRUPO.AsString;
    DMUsuarioOffice.qryGrupoUsuarioIDPERMISSAOACESSO.AsInteger := DMUsuarioOffice.qrylstGrupoUsuarioIDPERMISSAOACESSO.AsInteger;
    DMUsuarioOffice.qryGrupoUsuarioIDUNIDADELOGICA.AsInteger := DMUsuarioOffice.qrylstGrupoUsuarioIDUNIDADELOGICA.AsInteger;
    DMUsuarioOffice.qryGrupoUsuario.Post;

    if DMUsuarioOffice.qryUsuarioIDGRUPOUSUARIO.AsInteger = 0 then
    begin
      if not (DMUsuarioOffice.qryUsuario.State in[dsEdit,dsInsert]) then
        DMUsuarioOffice.qryUsuario.Edit;

      DMUsuarioOffice.qryUsuarioIDGRUPOUSUARIO.AsInteger := DMUsuarioOffice.qryGrupoUsuarioIDGRUPOUSUARIO.AsInteger;
    end;

  end;
end;

procedure TfrmUsuarioFrontend.dsGrupoUsuarioStateChange(Sender: TObject);
begin
  inherited;
  if not (dsPrincipal.State in [dsEdit,dsInsert]) then
  begin
    if dsGrupoUsuario.State in [dsEdit,dsInsert] then
      DMUsuarioOffice.qryUsuario.Edit;
  end;
end;

procedure TfrmUsuarioFrontend.edtPesquisarKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if Key = #13 then
    FilterUsuario(edtPesquisar.Text);
end;

procedure TfrmUsuarioFrontend.FilterUsuario(Filter: String);
var
  SQLString,cWhere : String;
const
  SQLUSUARIO : String =
    ' SELECT U.IDUSUARIO, U.NOME, U.TELEFONE, U.LOGIN, U.SENHA, ISNULL(U.UPDATEPSW,0) UPDATEPSW,'+
    ' U.IDGRUPOUSUARIO, GU.DSGRUPO'+
    ' FROM MLUSUARIOOFFICE U WITH(NOLOCK)'+
    ' JOIN MLGRUPOUSUARIOBACKOFFICE GU WITH(NOLOCK) ON U.IDGRUPOUSUARIO = GU.IDGRUPOUSUARIO '+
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
        '     (U.NOME LIKE %s ) OR '+
        '     (U.TELEFONE LIKE %s ) OR '+
        '     (U.LOGIN LIKE %s ) OR '+
        '     (GU.DSGRUPO LIKE %s ) ';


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

    DMUsuarioOffice.qryPesquisa.DisableControls;
    DMUsuarioOffice.qryPesquisa.Close;
    DMUsuarioOffice.qryPesquisa.SQL.Text := SQLString;
    DMUsuarioOffice.qryPesquisa.Open;

    sbPesquisa.Panels[0].Text := 'Quantidade de Registros: '+ IntToStr(DMUsuarioOffice.qryPesquisa.RowsAffected) ;

    tsManutencao.TabVisible := not DMUsuarioOffice.qryPesquisa.IsEmpty;

    edtPesquisar.SetFocus;
  finally
    DMUsuarioOffice.qryPesquisa.First;
    DMUsuarioOffice.qryPesquisa.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmUsuarioFrontend.FormShow(Sender: TObject);
begin
  inherited;
  FilterUsuario(edtPesquisar.Text);
end;

procedure TfrmUsuarioFrontend.pgcPrincipalChange(Sender: TObject);
var nIDUSUARIO  : Integer;
begin
  inherited;

  if pgcPrincipal.ActivePage <> tsManutencao then
    Exit;

  if DMUsuarioOffice._lInsert then
  begin
    nIDUSUARIO := -1;
  end
  else
  begin
    nIDUSUARIO := DMUsuarioOffice.qryPesquisaIDUSUARIO.AsInteger;
  end;

  dblcbGrupoUsuario.Visible := False;
  dblcbSimNaoADM.Visible := False;
  dblcbSimNaoStatus.Visible := False;

  DMUsuarioOffice.qryUsuario.Close;
  DMUsuarioOffice.qryUsuario.Params.ParamByName('IDUSUARIO').AsInteger := nIDUSUARIO;
  DMUsuarioOffice.qryUsuario.Open;

  DMUsuarioOffice.qryGrupoUsuario.Close;
  DMUsuarioOffice.qryGrupoUsuario.Params.ParamByName('IDUSUARIO').AsInteger := nIDUSUARIO;
  DMUsuarioOffice.qryGrupoUsuario.Open;

  DMUsuarioOffice.qrylstSimNao.Close;
  DMUsuarioOffice.qrylstSimNao.Open;

  DMUsuarioOffice.qrylstSimNaoADM.Close;
  DMUsuarioOffice.qrylstSimNaoADM.Open;

  DMUsuarioOffice.qrylsStatusUsuario.Close;
  DMUsuarioOffice.qrylsStatusUsuario.Open;

  DMUsuarioOffice.qrylstGrupoUsuario.Close;
  DMUsuarioOffice.qrylstGrupoUsuario.Open;
end;

procedure TfrmUsuarioFrontend.SpeedButton10Click(Sender: TObject);
begin
  inherited;
  if Application.MessageBox(PChar('Deseja realmente excluir o vinculo ao grupo "'+ DMUsuarioOffice.qryGrupoUsuarioDSGRUPO.AsString +'" ?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;


  DMUsuarioOffice.qryGrupoUsuario.Delete;
end;

procedure TfrmUsuarioFrontend.SpeedButton4Click(Sender: TObject);
begin
  inherited;
  DMUsuarioOffice.qryGrupoUsuario.Insert;
end;

end.
