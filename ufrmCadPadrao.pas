unit ufrmCadPadrao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.ComCtrls, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls;

type
  TfrmCadPadrao = class(TForm)
    pnlTitulo: TPanel;
    btnIncluir: TBitBtn;
    btnCancelar: TBitBtn;
    btnExcluir: TBitBtn;
    btnSair: TBitBtn;
    btnSalvar: TBitBtn;
    btnCopiar: TBitBtn;
    pgcPrincipal: TPageControl;
    tsPesquisa: TTabSheet;
    dbgPesquisa: TDBGrid;
    Panel4: TPanel;
    btnPesquisar: TSpeedButton;
    edtPesquisar: TEdit;
    sbPesquisa: TStatusBar;
    tsManutencao: TTabSheet;
    dsPesquisa: TDataSource;
    dsPrincipal: TDataSource;
    procedure dbgPesquisaDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure dbgPesquisaDblClick(Sender: TObject);
    procedure pgcPrincipalChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dsPrincipalStateChange(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
  private
    { Private declarations }
    procedure UpdateStateBtn;
    function ValidarCampoObrigatorio: Boolean;
  public
  var lObrigatorio: Boolean;
  function NaoInsereDBGrid(DBGrid: TDBGrid; DataSet: TDataSet; Key: Word): Word;
  function RetIdxUltimaColVisivel(DBGrid: TDBGrid): integer;
    { Public declarations }
  end;

var
  frmCadPadrao: TfrmCadPadrao;

implementation

{$R *.dfm}

procedure TfrmCadPadrao.btnCancelarClick(Sender: TObject);
begin
  UpdateStateBtn;
end;

procedure TfrmCadPadrao.btnSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmCadPadrao.btnSalvarClick(Sender: TObject);
begin
  if Application.MessageBox(PChar('Deseja salvar as alterações realizadas?'), 'Pergunta', MB_YESNO +
      MB_ICONQUESTION + MB_DEFBUTTON1) = IDNO then
    Exit;

  lObrigatorio := ValidarCampoObrigatorio;

  if lObrigatorio = False then
    Exit;
end;

procedure TfrmCadPadrao.dbgPesquisaDblClick(Sender: TObject);
begin
  if dsPesquisa.DataSet.IsEmpty then
    Exit;

  pgcPrincipal.ActivePage := tsManutencao;
  pgcPrincipalChange(Sender);
end;

procedure TfrmCadPadrao.dbgPesquisaDrawColumnCell(Sender: TObject;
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

procedure TfrmCadPadrao.dsPrincipalStateChange(Sender: TObject);
begin
  UpdateStateBtn;

  tsPesquisa.TabVisible := dsPrincipal.State in [dsBrowse];
end;

procedure TfrmCadPadrao.FormShow(Sender: TObject);
begin
  pgcPrincipal.ActivePage := tsPesquisa;
  UpdateStateBtn;
end;

function TfrmCadPadrao.NaoInsereDBGrid(DBGrid: TDBGrid; DataSet: TDataSet;
  Key: Word): Word;
begin
  { Não deixa inserir registros no DBGrid caso:
    1- estiver em modo de edição: E
    1.1- se clicar na tecla "Insert"; OU
    1.2- se clicar na tecla "Seta para baixo" E estiver no último registro; OU
    1.2- se clicar na tecla "Tab" E estiver no último registro E estiver na
         última coluna visível. }
  Result := Key;

  if  dgEditing in DBGrid.Options then
    begin
      if  ( Key = VK_INSERT )
      or  ( (Key = VK_DOWN) and (DataSet.RecNo = DataSet.RecordCount) ) then
          Result := 0
      else
        if  ( Key = VK_TAB ) and ( DataSet.RecNo = DataSet.RecordCount ) then
          begin
            if  ( DBGrid.SelectedIndex = RetIdxUltimaColVisivel(DBGrid) ) then
                Result := 0;
          end;
    end;
end;

procedure TfrmCadPadrao.pgcPrincipalChange(Sender: TObject);
begin
//
end;

function TfrmCadPadrao.RetIdxUltimaColVisivel(DBGrid: TDBGrid): integer;
var
  x: integer;
begin
  Result := -1;

  for x := DBGrid.Columns.Count-1 downto 0 do
  begin
    if  DBGrid.Columns.Items[x].Visible then
      begin
        Result := x;
        Break;
      end;
  end;
end;

procedure TfrmCadPadrao.UpdateStateBtn;
var lEdit,lInsert,lBrowser: Boolean;
begin
  lEdit := (dsPrincipal.State in[dsEdit]);
  lInsert := (dsPrincipal.State in[dsInsert]);
  lBrowser := (dsPrincipal.State in[dsBrowse,dsInactive]);

  btnIncluir.Enabled := lBrowser;
  btnSalvar.Enabled := (lEdit or lInsert);
  btnCancelar.Enabled := (lEdit or lInsert);
  btnExcluir.Enabled := lBrowser;
  btnCopiar.Enabled := lBrowser;
end;

function TfrmCadPadrao.ValidarCampoObrigatorio: Boolean;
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
