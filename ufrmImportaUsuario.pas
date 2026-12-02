unit ufrmImportaUsuario;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, JvExStdCtrls,
  JvCombobox, JvDBCombobox, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  JvEdit, JvDBSearchEdit, JvDBSearchComboBox, Vcl.Samples.Gauges, Data.Win.ADODB,
  Datasnap.DBClient,util,

  DBXDynalink, Data.FMTBcd, REST.Authenticator.Basic,
  Datasnap.Provider, IPPeerCommon,
  SimpleDS, Data.SqlExpr, midaslib, Rest.Client, REST.Types, System.JSON, uRESTObjects,
  REST.Json, IPPeerClient, Data.Bind.Components, Data.Bind.ObjectScope,ComObj, System.Math,
  Vcl.DBCtrls, Vcl.ComCtrls,System.Generics.Collections,




   //MVCFramework.RESTClient,
   MVCFramework.DataSet.Utils,
   MVCFramework.SystemJSONUtils,MVCFramework.Serializer.Defaults,
   MVCFramework.Serializer.Commons,
   REST.Response.Adapter,
  MVCFramework.Middleware.JWT ;

type
  TClientUserComplemento = class
  private
    FVLCOMPLEMENTO: String;
    FUUIDTIPOCOMPLEMENTO: String;
    //FDSCOMPLEMENTO: String;
    procedure SetUUIDTIPOCOMPLEMENTO(const Value: String);
    procedure SetVLCOMPLEMENTO(const Value: String);
    //procedure SetDSCOMPLEMENTO(const Value: String);
  public
    property UUIDTIPOCOMPLEMENTO : String read FUUIDTIPOCOMPLEMENTO write SetUUIDTIPOCOMPLEMENTO;
    //property DSCOMPLEMENTO : String read FDSCOMPLEMENTO write SetDSCOMPLEMENTO;
    property VLCOMPLEMENTO : String read FVLCOMPLEMENTO write SetVLCOMPLEMENTO;

  end;


  TClientUserNewAssociateIntegrador = class
  private
    FUUIDMCM: String;
    FUUIDUSUARIO: String;
    FFLUSERADM: Integer;
    FCOMPLEMENTO: TObjectlist<TClientUserComplemento>;
    //FUUIDUSUARIOMCM: String;

    procedure SetUUIDMCM(const Value: String);
    procedure SetUUIDUSUARIO(const Value: String);
    procedure SetFLUSERADM(const Value: Integer);
    procedure SetCOMPLEMENTO(const Value: TObjectlist<TClientUserComplemento>);
    //procedure SetUUIDUSUARIOMCM(const Value: String);

  public
    property UUIDMCM : String read FUUIDMCM write SetUUIDMCM;
    property UUIDUSUARIO : String read FUUIDUSUARIO write SetUUIDUSUARIO;
    property FLUSERADM : Integer read FFLUSERADM write SetFLUSERADM;
    property COMPLEMENTO : TObjectlist<TClientUserComplemento> read FCOMPLEMENTO write SetCOMPLEMENTO;
    //property UUIDUSUARIOMCM : String read FUUIDUSUARIOMCM write SetUUIDUSUARIOMCM;


  end;


  TfrmImportarUsuario = class(TForm)
    Panel1: TPanel;
    Label2: TLabel;
    btnAbrir: TButton;
    dsMCM: TDataSource;
    qryMCM: TFDQuery;
    qryMCMIDMCM: TFDAutoIncField;
    qryMCMIDENDERECO: TIntegerField;
    qryMCMIDTEMPLATEBOX: TIntegerField;
    qryMCMIDMODELOMCM: TIntegerField;
    qryMCMSNMCM: TStringField;
    qryMCMDHINSTALACAO: TSQLTimeStampField;
    qryMCMDHATIVACAO: TSQLTimeStampField;
    qryMCMDHDESINSTALACAO: TSQLTimeStampField;
    qryMCMUID: TStringField;
    qryMCMSEED: TStringField;
    qryMCMDSMCM: TStringField;
    qryMCMOBS: TStringField;
    qryMCMCONNID: TStringField;
    qryMCMLAT: TFloatField;
    qryMCMLON: TFloatField;
    qryMCMIP: TStringField;
    qryMCMSTMCM: TIntegerField;
    qryMCMENABLEOFFLINEPICKUP: TIntegerField;
    qryMCMIDINSTALL: TIntegerField;
    qryMCMCAHTAVALIDITYMIN: TIntegerField;
    qryMCMUUIDMCM: TGuidField;
    qryMCMAPROVACAOAUTOMATICA: TIntegerField;
    qryMCMIDPARCEIRO: TIntegerField;
    qryMCMIDMODALIDADE: TIntegerField;
    qryMCMIDTIPOCONTRATO: TIntegerField;
    qryMCMIDTIPOPORTARIA: TIntegerField;
    qryMCMISUPGRADED: TIntegerField;
    qryMCMETIQUETAMCM: TStringField;
    cmbModulocker: TJvDBSearchComboBox;
    Label1: TLabel;
    edCaminhoPlanilha: TEdit;
    OpenDialog: TOpenDialog;
    ADOConnection: TADOConnection;
    DataSource: TDataSource;
    AdoQuery: TADOQuery;
    dsPlanilha: TDataSource;
    cdsPlanilha: TClientDataSet;
    dsTipoComplemento: TDataSource;
    qryTipoComplemento: TFDQuery;
    qryTipoComplementoIDTIPOCOMPLEMENTO: TFDAutoIncField;
    qryTipoComplementoDSCOMPLEMENTO: TStringField;
    qryTipoComplementoUUIDTIPOCOMPLEMENTO: TGuidField;
    gbTipoComplemento1: TGroupBox;
    ckbTipoComplemento1: TCheckBox;
    gbTipoComplemento2: TGroupBox;
    ckbTipoComplemento2: TCheckBox;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    GroupBox1: TGroupBox;
    grPreProcessamento: TDBGrid;
    Panel2: TPanel;
    edTotalPreProcessamento: TEdit;
    GroupBox2: TGroupBox;
    DBGrid1: TDBGrid;
    Panel3: TPanel;
    Label3: TLabel;
    Button2: TButton;
    Edit1: TEdit;
    Edit2: TEdit;
    Memo1: TMemo;
    Gauge1: TGauge;
    GroupBox3: TGroupBox;
    grPlanilha: TDBGrid;
    Panel4: TPanel;
    edTotalPlanilha: TEdit;
    dsUsuario: TDataSource;
    qryUsuario: TFDQuery;
    qryUsuarioIDUSUARIO: TFDAutoIncField;
    qryUsuarioNMUSUARIO: TStringField;
    qryUsuarioTELEFONE: TStringField;
    qryUsuarioTOKEN: TStringField;
    qryUsuarioNOTIFYWPP: TIntegerField;
    dsPreProcessamento: TDataSource;
    cdsPreProcessamento: TClientDataSet;
    edTotalNovo: TEdit;
    edTotalAlteracao: TEdit;
    qryMCMUUIDINTEGRADOR: TGuidField;
    qryMCMIDINTEGRADOR: TFDAutoIncField;
    JvDBSearchComboBox1: TJvDBSearchComboBox;
    qryUsuarioUUIDUSUARIO: TGuidField;
    cbkTodasAlteracoes: TCheckBox;
    cbkTodosNovos: TCheckBox;
    qryComplemento: TFDQuery;
    qryUsuarioIDENDERECO: TFDAutoIncField;
    qryComplementoDSCOMPLEMENTO: TStringField;
    qryComplementoVLCOMPLEMENTO: TStringField;
    qryComplementoRECEIVERID: TIntegerField;
    qryComplementoORDEM: TIntegerField;
    dsTipoComplemento2: TDataSource;
    qryTipoComplemento2: TFDQuery;
    qryTipoComplemento2IDTIPOCOMPLEMENTO: TFDAutoIncField;
    qryTipoComplemento2DSCOMPLEMENTO: TStringField;
    qryTipoComplemento2UUIDTIPOCOMPLEMENTO: TGuidField;
    JvDBSearchComboBox2: TJvDBSearchComboBox;
    edDDDPadrao: TEdit;
    Label4: TLabel;
    cbkTodos: TCheckBox;
    cbGerarTelefone: TCheckBox;
    cbAtualizarTelefoneIgual: TCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnAbrirClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure grPreProcessamentoDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
    procedure cbkTodosNovosClick(Sender: TObject);
    procedure cbkTodasAlteracoesClick(Sender: TObject);
    procedure cbkTodosClick(Sender: TObject);
  private
    { Private declarations }
    Excel: OleVariant;
    function GetStrNumber(const S: string): string;
    function NumeroPorLetra (n:integer):string;
    function PreencheZeroEsquerda(Texto: string; Quant: integer): String;
    procedure EnviaInsertAssociacaoMCM(lUser : TClientUserNewAssociateIntegrador );
    procedure EnviaUpdateAssociacaoMCM(lUser : TClientUserNewAssociateIntegrador );
    function TrocaCaracterEspecial(aTexto : string; aLimExt : boolean) : string;
    function FormatarTelefone(aTexto : string) : string;
    function GerarTelefone(aTexto, DDD : string) : string;
    function InsertUsuario(UUIDINTEGRADOR: string;UUIDMCM: string;FLUSERADM: Integer;NOME: string;TELEFONE: string;COMPLEMENTO : TObjectList<TClientUserComplemento>): string;
    function UpdateUsuario(UUIDINTEGRADOR: string;UUIDUSUARIO: string;UUIDMCM: string;FLUSERADM: Integer;NOME: string;TELEFONE: string;COMPLEMENTO : TObjectList<TClientUserComplemento>): string;
    function ExtractStringsOnly(_Separators:TSysCharSet;const Str:String):String;
  public
    { Public declarations }
  end;

var
  frmImportarUsuario: TfrmImportarUsuario;

const
  IntegerSet = [#33..#47,#58..#255];
  StringSet = [#46..#57];

implementation
uses uDM;

{$R *.dfm}


function TfrmImportarUsuario.ExtractStringsOnly(_Separators:TSysCharSet;const Str:String):String;
var
lista:TStrings;
begin
  lista:=TStringList.Create;
  try
    ExtractStrings(_Separators,[],pchar(str),lista);
    lista.StrictDelimiter := True;
    lista.QuoteChar := #0;
    result := StringReplace(lista.DelimitedText,lista.Delimiter,EmptyStr,[rfReplaceAll]);
  finally
    lista.Free;
  end;
end;

function TfrmImportarUsuario.PreencheZeroEsquerda(Texto: string; Quant: integer): String;
begin
   Result := Texto;
   Quant := Quant - Length(Result);
   if Quant > 0 then
      Result := StringOfChar('0', Quant) + Result;
end;

procedure TfrmImportarUsuario.btnAbrirClick(Sender: TObject);
{var
  i : integer;

  Livro, Planilha, Range: OleVariant;
  Dados: Variant;
  j: Integer;

  const
  xlDown = -4121;}
  const
   xlCellTypeLastCell = $0000000B;
var
   XLSAplicacao, AbaXLS: OLEVariant;
   RangeMatrix: Variant;
   i,x, y, k, r: Integer;
   qtdeNovo, qtdeAlteracao: Integer;
   VLCOMPLEMENTO: string;
begin
  qtdeNovo := 0;
  qtdeAlteracao := 0;
  i := 0;
  x := 0;
  y := 0;
  k := 0;
  r := 0;

  if OpenDialog.Execute then
  begin
    {ADOQuery.Close;
    AdoConnection.Connected:=False;
    AdoConnection.ConnectionString:=
    'Provider=Microsoft.Jet.OLEDB.4.0;'+
    'Data Source='+OpenDialog.FileName+ ';'+
    'Extended Properties=Excel 8.0;';
    AdoConnection.Open;
    //AdoConnection.GetTableNames(edCaminhoPlanilha.Text,True);

    ADOQuery.SQL.Clear;
    ADOQuery.SQL.Add('SELECT * FROM ['+edCaminhoPlanilha.Text+'];');
    ADOQuery.Open;
    for i := 0 to grPlanilha.Columns.Count - 1 do
    begin
      if grPlanilha.Columns[i].Width>450 then
      grPlanilha.Columns[i].Width:=450
    end;}

    {Excel := CreateOleObject('Excel.Application');

    Livro := Excel.WorkBooks.Open(OpenDialog.FileName);

    Planilha := Livro.WorkSheets.Item['Moradores'];

    Range := Planilha.Range['A2', Planilha.Range['O2'].End[xlDown]];
    Dados := Range.Value;

    for i := 1 to VarArrayHighBound(Dados, 1) do
    begin

      ShowMessage( Dados[i, 1]);
    end;
    }

    // Cria Excel- OLE Object
    XLSAplicacao := CreateOleObject('Excel.Application');
    try
    // Esconde Excel
      XLSAplicacao.Visible := False;
      // Abre o Workbook
      XLSAplicacao.Workbooks.Open(OpenDialog.FileName);

      {Selecione aqui a aba que você deseja abrir primeiro - 1,2,3,4....}
      XLSAplicacao.WorkSheets[1].Activate;
      {Selecione aqui a aba que você deseja ativar - começando sempre no 1 (1,2,3,4) }
      AbaXLS := XLSAplicacao.Workbooks[ExtractFileName(OpenDialog.FileName)].WorkSheets[1];

      AbaXLS.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;
      // Pegar o número da última linha
      x := XLSAplicacao.ActiveCell.Row;
      // Pegar o número da última coluna
      y := XLSAplicacao.ActiveCell.Column;
      // Seta xStringGrid linha e coluna
      //XStringGrid.RowCount := x;
      //XStringGrid.ColCount := y;
      // Associaca a variant WorkSheet com a variant do Delphi
      RangeMatrix := XLSAplicacao.Range['A1', XLSAplicacao.Cells.Item[x, y]].Value;

      cdsPlanilha.Close;
      cdsPlanilha.FieldDefs.Clear;
      cdsPlanilha.FieldDefs.Add('NMUSUARIO',TFieldType.ftString,200);
      cdsPlanilha.FieldDefs.Add('TELEFONE',TFieldType.ftString,30);
      cdsPlanilha.FieldDefs.Add('RECEIVERID',TFieldType.ftInteger);
      cdsPlanilha.FieldDefs.Add('VLCOMPLEMENTO1',TFieldType.ftString,50);
      cdsPlanilha.FieldDefs.Add('VLCOMPLEMENTO2',TFieldType.ftString,50);
      cdsPlanilha.FieldDefs.Add('ENVIADO',TFieldType.ftInteger);
      cdsPlanilha.CreateDataSet;

      cdsPlanilha.DisableControls;
      // Cria o loop para listar os registros no TStringGrid
      k := 1;
      repeat
         //for r := 1 to y do
         //begin
           if k > 1 then
           begin
             cdsPlanilha.Append;

             if ((qryMCMIDMCM.AsInteger = 1251) or (qryMCMIDMCM.AsInteger = 1252)) then
             begin
               try
                cdsPlanilha.FieldByName('NMUSUARIO').AsString := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 3], True));//nome
               except

               end;

               if cdsPlanilha.FieldByName('NMUSUARIO').AsString = '' then
               begin
                Inc(k, 1);
                cdsPlanilha.Cancel;
                Continue;
               end;

               cdsPlanilha.FieldByName('TELEFONE').AsString :=  FormatarTelefone(RangeMatrix[k, 5]);//celular

               if cdsPlanilha.FieldByName('TELEFONE').AsString = '' then
               begin
                Inc(k, 1);
                cdsPlanilha.Cancel;
                Continue;
               end;

               VLCOMPLEMENTO := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 1], True));
               cdsPlanilha.FieldByName('VLCOMPLEMENTO1').AsString := VLCOMPLEMENTO;

               cdsPlanilha.FieldByName('ENVIADO').AsInteger := 0;
             end
             else
             if qryMCMIDMCM.AsInteger = 1241 then
             begin
               try
                cdsPlanilha.FieldByName('NMUSUARIO').AsString := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 3], True));//nome
               except

               end;

               cdsPlanilha.FieldByName('TELEFONE').AsString :=  FormatarTelefone(RangeMatrix[k, 5]);//celular


               VLCOMPLEMENTO := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 2], True));
               cdsPlanilha.FieldByName('VLCOMPLEMENTO1').AsString := VLCOMPLEMENTO;

               VLCOMPLEMENTO := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 1], True));
               cdsPlanilha.FieldByName('VLCOMPLEMENTO2').AsString := VLCOMPLEMENTO;

               cdsPlanilha.FieldByName('ENVIADO').AsInteger := 0;
             end
             else
             if ((qryMCMIDMCM.AsInteger = 1218) or (qryMCMIDMCM.AsInteger = 1260) or
                 (qryMCMIDMCM.AsInteger = 1273) or (qryMCMIDMCM.AsInteger = 1289) or
                 (qryMCMIDMCM.AsInteger = 1302) or (qryMCMIDMCM.AsInteger = 1303) or
                 (qryMCMIDMCM.AsInteger = 1304) or (qryMCMIDMCM.AsInteger = 1305) or
                 (qryMCMIDMCM.AsInteger = 1309) or (qryMCMIDMCM.AsInteger = 1317) or
                 (qryMCMIDMCM.AsInteger = 1316) or (qryMCMIDMCM.AsInteger = 1313) or
                 (qryMCMIDMCM.AsInteger = 1319) or (qryMCMIDMCM.AsInteger = 1318) or
                 (qryMCMIDMCM.AsInteger = 1327)) then
             begin
               try
                cdsPlanilha.FieldByName('NMUSUARIO').AsString := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 1], True));//nome
               except

               end;

               if cdsPlanilha.FieldByName('NMUSUARIO').AsString = '' then
               begin
                Inc(k, 1);
                cdsPlanilha.Cancel;
                Continue;
               end;

               cdsPlanilha.FieldByName('TELEFONE').AsString :=  FormatarTelefone( Trim(RangeMatrix[k, 2]));//celular

               if cdsPlanilha.FieldByName('TELEFONE').AsString = '' then
               begin
                Inc(k, 1);
                cdsPlanilha.Cancel;
                Continue;
               end;

               VLCOMPLEMENTO := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 3], True));
               cdsPlanilha.FieldByName('VLCOMPLEMENTO1').AsString := (VLCOMPLEMENTO);

               if ckbTipoComplemento2.Checked then
               begin
                 VLCOMPLEMENTO := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 4], True));
                 cdsPlanilha.FieldByName('VLCOMPLEMENTO2').AsString := VLCOMPLEMENTO;
               end;

               cdsPlanilha.FieldByName('ENVIADO').AsInteger := 0;
             end
             else
             if ((qryMCMIDMCM.AsInteger = 1296) ) then
             begin
               try
                cdsPlanilha.FieldByName('NMUSUARIO').AsString := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 1], True));//nome
               except

               end;

               if cdsPlanilha.FieldByName('NMUSUARIO').AsString = '' then
               begin
                Inc(k, 1);
                cdsPlanilha.Cancel;
                Continue;
               end;

               VLCOMPLEMENTO := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 2], True));
               cdsPlanilha.FieldByName('VLCOMPLEMENTO1').AsString := ExtractStringsOnly(StringSet,VLCOMPLEMENTO);

               if ckbTipoComplemento2.Checked then
               begin
                 VLCOMPLEMENTO := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 2], True));

                 if VLCOMPLEMENTO = 'ADMINISTRACAO' then
                  cdsPlanilha.FieldByName('VLCOMPLEMENTO2').AsString := VLCOMPLEMENTO
                 else
                  cdsPlanilha.FieldByName('VLCOMPLEMENTO2').AsString := GetStrNumber(VLCOMPLEMENTO);
               end;

               cdsPlanilha.FieldByName('TELEFONE').AsString :=  FormatarTelefone( Trim(RangeMatrix[k, 3]));//celular

               if cdsPlanilha.FieldByName('TELEFONE').AsString = '' then
               begin
                Inc(k, 1);
                cdsPlanilha.Cancel;
                Continue;
               end;

               cdsPlanilha.FieldByName('ENVIADO').AsInteger := 0;
             end
             else
             if ((qryMCMIDMCM.AsInteger = 1279) ) then
             begin
               try
                cdsPlanilha.FieldByName('NMUSUARIO').AsString := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 1], True));//nome
               except

               end;

               if cdsPlanilha.FieldByName('NMUSUARIO').AsString = '' then
               begin
                Inc(k, 1);
                cdsPlanilha.Cancel;
                Continue;
               end;

               VLCOMPLEMENTO := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 2], True));
               cdsPlanilha.FieldByName('VLCOMPLEMENTO1').AsString := VLCOMPLEMENTO;

               if ckbTipoComplemento2.Checked then
               begin
                 VLCOMPLEMENTO := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 3], True));
                 cdsPlanilha.FieldByName('VLCOMPLEMENTO2').AsString := GetStrNumber(VLCOMPLEMENTO);
               end;

               cdsPlanilha.FieldByName('TELEFONE').AsString :=  FormatarTelefone( Trim(RangeMatrix[k, 4]));//celular

               if cdsPlanilha.FieldByName('TELEFONE').AsString = '' then
               begin
                Inc(k, 1);
                cdsPlanilha.Cancel;
                Continue;
               end;



               cdsPlanilha.FieldByName('ENVIADO').AsInteger := 0;
             end
             else
             if ((qryMCMIDMCM.AsInteger = 1314) ) then
             begin
               try
                cdsPlanilha.FieldByName('NMUSUARIO').AsString := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 2], True));//dsc_nome
               except

               end;

               cdsPlanilha.FieldByName('TELEFONE').AsString :=  FormatarTelefone(RangeMatrix[k, 3]);//num_celular

               if cdsPlanilha.FieldByName('TELEFONE').AsString = '' then
                cdsPlanilha.FieldByName('TELEFONE').AsString :=  FormatarTelefone(RangeMatrix[k, 4]);//num_celular_1

               cdsPlanilha.FieldByName('RECEIVERID').AsInteger :=  RangeMatrix[k, 7];//isn_unidade


               cdsPlanilha.FieldByName('VLCOMPLEMENTO1').AsString := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 8], True));//dsc_unidade

               cdsPlanilha.FieldByName('ENVIADO').AsInteger := 0;
             end
             else
             begin
               try
                cdsPlanilha.FieldByName('NMUSUARIO').AsString := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 2], True));//dsc_nome
               except

               end;

               try
                cdsPlanilha.FieldByName('NMUSUARIO').AsString := cdsPlanilha.FieldByName('NMUSUARIO').AsString + ' ' +UpperCase( TrocaCaracterEspecial( RangeMatrix[k, 3], True));//dsc_sobrenome
               except

               end;

               cdsPlanilha.FieldByName('TELEFONE').AsString :=  FormatarTelefone(RangeMatrix[k, 4]);//num_celular

               if cdsPlanilha.FieldByName('TELEFONE').AsString = '' then
                cdsPlanilha.FieldByName('TELEFONE').AsString :=  FormatarTelefone(RangeMatrix[k, 5]);//num_celular_1

               cdsPlanilha.FieldByName('RECEIVERID').AsInteger :=  RangeMatrix[k, 20];//isn_unidade

               if qryMCMIDMCM.AsInteger = 1216 then
               begin
                //VLCOMPLEMENTO := Format('%2.2d',[UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 21], True))]);//dsc_unidade
                VLCOMPLEMENTO := PreencheZeroEsquerda(UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 21], True)),2);
                cdsPlanilha.FieldByName('VLCOMPLEMENTO1').AsString := NumeroPorLetra(RangeMatrix[k, 24])+VLCOMPLEMENTO;
               end
               else
                cdsPlanilha.FieldByName('VLCOMPLEMENTO1').AsString := UpperCase( TrocaCaracterEspecial(RangeMatrix[k, 21], True));//dsc_unidade

               cdsPlanilha.FieldByName('ENVIADO').AsInteger := 0;
             end;
             cdsPlanilha.Post;
           end;
         //end;

         Inc(k, 1);
      until k > x;
      RangeMatrix := Unassigned;

      for i := 0 to grPlanilha.Columns.Count - 1 do
      begin
        if grPlanilha.Columns[i].Width>250 then
          grPlanilha.Columns[i].Width := 250;
      end;

      qryUsuario.Close;
      qryUsuario.Params.ParamByName('IDMCM').AsInteger := qryMCMIDMCM.AsInteger;
      qryUsuario.Open;

      cdsPreProcessamento.Close;
      cdsPreProcessamento.FieldDefs.Clear;
      cdsPreProcessamento.FieldDefs.Add('IDUSUARIO',TFieldType.ftInteger);
      cdsPreProcessamento.FieldDefs.Add('UUIDUSUARIO',TFieldType.ftString,200);
      cdsPreProcessamento.FieldDefs.Add('NMUSUARIO_ATUAL',TFieldType.ftString,200);
      cdsPreProcessamento.FieldDefs.Add('TELEFONE_ATUAL',TFieldType.ftString,30);
      cdsPreProcessamento.FieldDefs.Add('RECEIVERID_ATUAL',TFieldType.ftInteger);
      cdsPreProcessamento.FieldDefs.Add('VLCOMPLEMENTO1_ATUAL',TFieldType.ftString,50);
      cdsPreProcessamento.FieldDefs.Add('VLCOMPLEMENTO2_ATUAL',TFieldType.ftString,50);
      cdsPreProcessamento.FieldDefs.Add('NMUSUARIO_NOVO',TFieldType.ftString,200);
      cdsPreProcessamento.FieldDefs.Add('TELEFONE_NOVO',TFieldType.ftString,30);
      cdsPreProcessamento.FieldDefs.Add('RECEIVERID_NOVO',TFieldType.ftInteger);
      cdsPreProcessamento.FieldDefs.Add('VLCOMPLEMENTO1_NOVO',TFieldType.ftString,50);
      cdsPreProcessamento.FieldDefs.Add('VLCOMPLEMENTO2_NOVO',TFieldType.ftString,50);
      cdsPreProcessamento.FieldDefs.Add('TIPOACAO',TFieldType.ftString,50);
      cdsPreProcessamento.FieldDefs.Add('ENVIAR',TFieldType.ftString,1);
      cdsPreProcessamento.CreateDataSet;

      cdsPreProcessamento.DisableControls;

      qryUsuario.First;
      //{
      while not qryUsuario.Eof do
      begin
        cdsPreProcessamento.Append;
        cdsPreProcessamento.FieldByName('IDUSUARIO').AsInteger := qryUsuarioIDUSUARIO.AsInteger;
        cdsPreProcessamento.FieldByName('UUIDUSUARIO').AsString := qryUsuarioUUIDUSUARIO.AsString;
        cdsPreProcessamento.FieldByName('NMUSUARIO_ATUAL').AsString := qryUsuarioNMUSUARIO.AsString;
        cdsPreProcessamento.FieldByName('TELEFONE_ATUAL').AsString := qryUsuarioTELEFONE.AsString;

        qryComplemento.Close;
        qryComplemento.Params.ParamByName('IDENDERECO').AsInteger := qryUsuarioIDENDERECO.AsInteger;
        qryComplemento.Open;

        while not qryComplemento.Eof do
        begin
          if qryComplemento.RecNo = 1 then
            cdsPreProcessamento.FieldByName('VLCOMPLEMENTO1_ATUAL').AsString := qryComplementoVLCOMPLEMENTO.AsString
          else
            cdsPreProcessamento.FieldByName('VLCOMPLEMENTO2_ATUAL').AsString := qryComplementoVLCOMPLEMENTO.AsString;

          qryComplemento.Next;
        end;

        cdsPreProcessamento.FieldByName('RECEIVERID_ATUAL').AsInteger := qryComplementoRECEIVERID.AsInteger;
        cdsPreProcessamento.Post;
        qryUsuario.Next;
      end;

      cdsPlanilha.First;
      while not cdsPlanilha.Eof do
      begin
        if cdsPlanilha.FieldByName('NMUSUARIO').AsString <> '' then
        begin
          if cbAtualizarTelefoneIgual.Checked then
          begin
            if cdsPreProcessamento.Locate('TELEFONE_ATUAL',cdsPlanilha.FieldByName('TELEFONE').AsString,[])
             then
            begin
              cdsPreProcessamento.Edit;
            end
            else
            begin
              cdsPreProcessamento.Append;
            end;
          end
          else
          begin
            if cdsPreProcessamento.Locate('TELEFONE_ATUAL',cdsPlanilha.FieldByName('TELEFONE').AsString,[]) and //or 22/01/2025
               cdsPreProcessamento.Locate('NMUSUARIO_ATUAL',cdsPlanilha.FieldByName('NMUSUARIO').AsString,[])
             then
            begin
              cdsPreProcessamento.Edit;
            end
            else
            begin
              cdsPreProcessamento.Append;
            end;
          end;

          cdsPreProcessamento.FieldByName('NMUSUARIO_NOVO').AsString := cdsPlanilha.FieldByName('NMUSUARIO').AsString;
          cdsPreProcessamento.FieldByName('TELEFONE_NOVO').AsString := cdsPlanilha.FieldByName('TELEFONE').AsString;
          cdsPreProcessamento.FieldByName('RECEIVERID_NOVO').AsInteger := cdsPlanilha.FieldByName('RECEIVERID').AsInteger;
          cdsPreProcessamento.FieldByName('VLCOMPLEMENTO1_NOVO').AsString := cdsPlanilha.FieldByName('VLCOMPLEMENTO1').AsString;
          cdsPreProcessamento.FieldByName('VLCOMPLEMENTO2_NOVO').AsString := cdsPlanilha.FieldByName('VLCOMPLEMENTO2').AsString;
          cdsPreProcessamento.Post;
        end;

        cdsPlanilha.Next;
      end;
      //}

      {cdsPlanilha.First;
      while not cdsPlanilha.Eof do
      begin
        cdsPreProcessamento.Append;
        cdsPreProcessamento.FieldByName('IDUSUARIO').AsInteger := 0;
        cdsPreProcessamento.FieldByName('UUIDUSUARIO').AsString := '';
        cdsPreProcessamento.FieldByName('NMUSUARIO_ATUAL').AsString := '';
        cdsPreProcessamento.FieldByName('TELEFONE_ATUAL').AsString := '';


        cdsPreProcessamento.FieldByName('NMUSUARIO_NOVO').AsString := cdsPlanilha.FieldByName('NMUSUARIO').AsString;
        cdsPreProcessamento.FieldByName('TELEFONE_NOVO').AsString := cdsPlanilha.FieldByName('TELEFONE').AsString;
        cdsPreProcessamento.FieldByName('RECEIVERID_NOVO').AsInteger := cdsPlanilha.FieldByName('RECEIVERID').AsInteger;
        cdsPreProcessamento.FieldByName('VLCOMPLEMENTO1_NOVO').AsString := cdsPlanilha.FieldByName('VLCOMPLEMENTO1').AsString;
        cdsPreProcessamento.FieldByName('VLCOMPLEMENTO2_NOVO').AsString := cdsPlanilha.FieldByName('VLCOMPLEMENTO2').AsString;
        cdsPreProcessamento.Post;

        cdsPlanilha.Next;
      end;}

      cdsPreProcessamento.First;
      while not cdsPreProcessamento.Eof do
      begin
        if (cdsPreProcessamento.FieldByName('NMUSUARIO_ATUAL').AsString = '')  and
          (cdsPreProcessamento.FieldByName('TELEFONE_ATUAL').AsString = '') and
          (cdsPreProcessamento.FieldByName('RECEIVERID_ATUAL').AsInteger = 0)
         then
        begin
          qtdeNovo := qtdeNovo +1;

          cdsPreProcessamento.Edit;
          cdsPreProcessamento.FieldByName('TIPOACAO').AsString := 'INSERT';
          //cdsPreProcessamento.FieldByName('ENVIAR').AsString := 'S';
          cdsPreProcessamento.Post;
        end
        else
        if ((cdsPreProcessamento.FieldByName('NMUSUARIO_ATUAL').AsString <> cdsPreProcessamento.FieldByName('NMUSUARIO_NOVO').AsString)  or
          ((cdsPreProcessamento.FieldByName('TELEFONE_ATUAL').AsString <> cdsPreProcessamento.FieldByName('TELEFONE_NOVO').AsString)  and (Copy(cdsPreProcessamento.FieldByName('TELEFONE_NOVO').AsString,0,4) <> '5500')) or
          (cdsPreProcessamento.FieldByName('RECEIVERID_ATUAL').AsInteger <> cdsPreProcessamento.FieldByName('RECEIVERID_NOVO').AsInteger) or
          (cdsPreProcessamento.FieldByName('VLCOMPLEMENTO1_ATUAL').AsString <> cdsPreProcessamento.FieldByName('VLCOMPLEMENTO1_NOVO').AsString) or
          (cdsPreProcessamento.FieldByName('VLCOMPLEMENTO2_ATUAL').AsString <> cdsPreProcessamento.FieldByName('VLCOMPLEMENTO2_NOVO').AsString))
          and
          (cdsPreProcessamento.FieldByName('NMUSUARIO_NOVO').AsString <> '')  and
          (cdsPreProcessamento.FieldByName('TELEFONE_NOVO').AsString <> '')
          //and (cdsPreProcessamento.FieldByName('RECEIVERID_NOVO').AsInteger > 0)
         then
        begin
          qtdeAlteracao := qtdeAlteracao +1;

          cdsPreProcessamento.Edit;
          cdsPreProcessamento.FieldByName('TIPOACAO').AsString := 'UPDATE';
          //cdsPreProcessamento.FieldByName('ENVIAR').AsString := 'S';
          cdsPreProcessamento.Post;
        end;

        cdsPreProcessamento.Next;
      end;

      cdsPlanilha.Addindex('idxNMUSUARIO', 'NMUSUARIO' ,[]);
      cdsPlanilha.IndexName := 'idxNMUSUARIO';
      cdsPreProcessamento.Addindex('idxNMUSUARIO_ATUAL', 'NMUSUARIO_ATUAL;NMUSUARIO_NOVO' ,[]);
      cdsPreProcessamento.IndexName := 'idxNMUSUARIO_ATUAL';

      for i := 0 to grPreProcessamento.Columns.Count - 1 do
      begin
        if grPreProcessamento.Columns[i].Width>250 then
          grPreProcessamento.Columns[i].Width := 250;
      end;

      cdsPlanilha.First;
      cdsPreProcessamento.First;
    finally
      cdsPlanilha.EnableControls;
      cdsPreProcessamento.EnableControls;
      edTotalPlanilha.Text := IntToStr( cdsPlanilha.RecordCount );
      edTotalPreProcessamento.Text := IntToStr( cdsPreProcessamento.RecordCount );
      edTotalAlteracao.Text := IntToStr(qtdeAlteracao);
      edTotalNovo.Text := IntToStr(qtdeNovo);

      // Fecha o Microsoft Excel
      if not VarIsEmpty(XLSAplicacao) then
      begin
            XLSAplicacao.Quit;
            XLSAplicacao := Unassigned;
            AbaXLS := Unassigned;
            //Result := True;
      end;
    end;

  end;


end;

procedure TfrmImportarUsuario.Button1Click(Sender: TObject);
var
  RESTClient: TRESTClient;
  RESTRequest: TRESTRequest;
  RESTResponse: TRESTResponse;
  FRESTParams : TRESTRequestParams;
  JSONValue: TJSONValue;
  JSONArray: TJSONArray;
  i, y : Integer;
  memo_RequestBody: TMemo;
  UTF8 : UTF8String;
  Valor : String;
  JSONOBject : TJSONObject;
  URL: string;

  COMPLEMENTO : TObjectList<TClientUserComplemento>;
  lUserCompl : TClientUserComplemento;
  TELEFONE_NOVO, UUIDUSUARIO: string;
  IDUSUARIO: Integer;

  lDM : TDM;
  lDataset : TDataSet;
const
  jsonInsereUser : String = ' { ' +
                            '    "UUIDINTEGRADOR": "%s",' +
                            '    "USUARIO": [{ ' +
                            '            "NOME": "%s", ' +
                            '            "TELEFONE": "%s", ' +
                            '            "FLRECEIVEINCOMMONBOXES": 0, ' +
                            '            "FLCADEIRANTE": 0 ' +
                            '        } ' +
                            '    ] ' +
                            '} ' ;

begin
  cdsPreProcessamento.DisableControls;
  cdsPreProcessamento.Filter := 'ENVIAR=''S''';
  cdsPreProcessamento.Filtered := True;

  Gauge1.MinValue := 0;
  Gauge1.MaxValue := cdsPreProcessamento.RecordCount;
  Gauge1.Progress := 0;
  //edtProgresso.Text := '0';
  //edtTotal.Text := IntToStr(Gauge1.MaxValue);

  cdsPreProcessamento.First;
  while not cdsPreProcessamento.Eof do
  begin
    Gauge1.Progress := cdsPreProcessamento.RecNo;
    //edtProgresso.Text := IntToStr(Gauge1.Progress);
    Application.ProcessMessages;

    if cdsPreProcessamento.FieldByName('ENVIAR').AsString = 'S' then
    begin
      if ((Copy(cdsPreProcessamento.FieldByName('TELEFONE_NOVO').AsString,0,4) = '55'+edDDDPadrao.Text ) and (cdsPreProcessamento.FieldByName('TELEFONE_ATUAL').AsString <> '')) then
        TELEFONE_NOVO := cdsPreProcessamento.FieldByName('TELEFONE_ATUAL').AsString
      else
        TELEFONE_NOVO := cdsPreProcessamento.FieldByName('TELEFONE_NOVO').AsString;

      COMPLEMENTO := TObjectList<TClientUserComplemento>.Create;

        //for y := 0 to COMPLEMENTO.Count -1 do
        //begin
          lUserCompl := TClientUserComplemento.Create;
          lUserCompl.UUIDTIPOCOMPLEMENTO := qryTipoComplementoUUIDTIPOCOMPLEMENTO.AsString;//COMPLEMENTO.Items[y].UUIDTIPOCOMPLEMENTO;
          lUserCompl.VLCOMPLEMENTO := cdsPreProcessamento.FieldByName('VLCOMPLEMENTO1_NOVO').AsString;//COMPLEMENTO.Items[y].VLCOMPLEMENTO;

          COMPLEMENTO.Add(lUserCompl);
        //end;
         if ckbTipoComplemento2.Checked then
           if qryTipoComplemento2UUIDTIPOCOMPLEMENTO.AsString <> '' then
           begin
            lUserCompl := TClientUserComplemento.Create;
            lUserCompl.UUIDTIPOCOMPLEMENTO := qryTipoComplemento2UUIDTIPOCOMPLEMENTO.AsString;//COMPLEMENTO.Items[y].UUIDTIPOCOMPLEMENTO;
            lUserCompl.VLCOMPLEMENTO := cdsPreProcessamento.FieldByName('VLCOMPLEMENTO2_NOVO').AsString;//COMPLEMENTO.Items[y].VLCOMPLEMENTO;

            COMPLEMENTO.Add(lUserCompl);
           end;

      if cdsPreProcessamento.FieldByName('TIPOACAO').AsString = 'INSERT' then
      begin
        UUIDUSUARIO := InsertUsuario(qryMCMUUIDINTEGRADOR.AsString,qryMCMUUIDMCM.AsString,0,cdsPreProcessamento.FieldByName('NMUSUARIO_NOVO').AsString,TELEFONE_NOVO,COMPLEMENTO );
      end
      else
      begin
        UUIDUSUARIO := UpdateUsuario(qryMCMUUIDINTEGRADOR.AsString,Copy(cdsPreProcessamento.FieldByName('UUIDUSUARIO').AsString,2,length(cdsPreProcessamento.FieldByName('UUIDUSUARIO').AsString)-2),qryMCMUUIDMCM.AsString,0,cdsPreProcessamento.FieldByName('NMUSUARIO_NOVO').AsString,TELEFONE_NOVO,COMPLEMENTO );
      end;

      //(*
      if UUIDUSUARIO <> '' then
      begin
        DM.qryAux.Close;
        DM.qryAux.SQL.Text :=
          ' SELECT IDUSUARIO '+
          ' FROM MLUSUARIO WITH(NOLOCK) '+
          //' WHERE TRY_CONVERT(UNIQUEIDENTIFIER, UUIDUSUARIO) = '''+Copy(UUIDUSUARIO,2,length(UUIDUSUARIO)-2)+'''';
          ' WHERE TRY_CONVERT(UNIQUEIDENTIFIER, UUIDUSUARIO) = '''+UUIDUSUARIO+'''';
        DM.qryAux.Open;
        DM.qryAux.First;

        IDUSUARIO := DM.qryAux.FieldByName('IDUSUARIO').AsInteger;
                 {
        DM.FDConnection.ExecSQL(
          ' UPDATE MLCOMPLEMENTO SET VLCOMPLEMENTO='+QuotedStr(cdsPreProcessamento.FieldByName('VLCOMPLEMENTO_NOVO').AsString)+',RECEIVERID = '+IntToStr(cdsPreProcessamento.FieldByName('RECEIVERID_NOVO').AsInteger)+
          ' WHERE IDCOMPLEMENTO IN( '+
          '   SELECT DISTINCT CO.IDCOMPLEMENTO '+
          '   FROM MLUSUARIO U WITH(NOLOCK) '+
          '   JOIN MLUSUARIO_MLENDERECO UE WITH(NOLOCK) ON ( UE.IDUSUARIO = U.IDUSUARIO AND UE.IDMCM = '+IntToStr(qryMCMIDMCM.AsInteger)+') '+
          '   JOIN MLENDERECO E WITH(NOLOCK)ON ( E.IDENDERECO = UE.IDENDERECO ) '+
          '   JOIN MLCOMPLEMENTO CO WITH(NOLOCK) ON E.IDENDERECO = CO.IDENDERECO '+
          '  WHERE '+
          '  U.IDUSUARIO='+IntToStr(IDUSUARIO)+' ) ');
        lDM := TDM.Create(nil); }
        for y := 0 to COMPLEMENTO.Count -1 do
        begin

          try
            lDM := TDM.Create(nil);
            lDM.FDConnection.ExecSQL(' UPDATE MLCOMPLEMENTO SET VLCOMPLEMENTO='+QuotedStr(COMPLEMENTO.Items[y].VLCOMPLEMENTO)+',RECEIVERID = '+IntToStr(cdsPreProcessamento.FieldByName('RECEIVERID_NOVO').AsInteger)+
            ' WHERE IDCOMPLEMENTO IN( '+
            '   SELECT DISTINCT CO.IDCOMPLEMENTO '+
            '   FROM MLUSUARIO U WITH(NOLOCK) '+
            '   JOIN MLUSUARIO_MLENDERECO UE WITH(NOLOCK) ON ( UE.IDUSUARIO = U.IDUSUARIO AND UE.IDMCM = '+IntToStr(qryMCMIDMCM.AsInteger)+') '+
            '   JOIN MLENDERECO E WITH(NOLOCK)ON ( E.IDENDERECO = UE.IDENDERECO ) '+
            '   JOIN MLCOMPLEMENTO CO WITH(NOLOCK) ON E.IDENDERECO = CO.IDENDERECO '+
            '  WHERE '+
            '  U.IDUSUARIO='+IntToStr(IDUSUARIO)+

            iif( y = 0,
            ' AND CO.IDTIPOCOMPLEMENTO = '+qryTipoComplementoIDTIPOCOMPLEMENTO.AsString,
            ' AND CO.IDTIPOCOMPLEMENTO = '+qryTipoComplemento2IDTIPOCOMPLEMENTO.AsString )
            +
            ' ) ');
          finally
            lDM.FDConnection.Close;
            lDM.Free;
          end;
        end;

      end; //*)
    end;
    Sleep(2000);
    cdsPreProcessamento.Next;
  end;

end;

procedure TfrmImportarUsuario.cbkTodasAlteracoesClick(Sender: TObject);
begin
  try
    cdsPreProcessamento.DisableControls;
    cdsPreProcessamento.First;
    while not cdsPreProcessamento.Eof do
    begin
      if cdsPreProcessamento.FieldByName('TIPOACAO').AsString = 'UPDATE' then
      begin
        cdsPreProcessamento.Edit;

        if cbkTodasAlteracoes.Checked then
          cdsPreProcessamento.FieldByName('ENVIAR').AsString := 'S'
        else
          cdsPreProcessamento.FieldByName('ENVIAR').AsString := 'N';

        cdsPreProcessamento.Post;
      end;
      cdsPreProcessamento.Next;
    end;
  finally
    cdsPreProcessamento.EnableControls;
  end;
end;

procedure TfrmImportarUsuario.cbkTodosClick(Sender: TObject);
begin
  try
    cdsPreProcessamento.DisableControls;
    cdsPreProcessamento.First;
    while not cdsPreProcessamento.Eof do
    begin
      cdsPreProcessamento.Edit;
      cdsPreProcessamento.FieldByName('ENVIAR').AsString := 'S';
      cdsPreProcessamento.Post;
      cdsPreProcessamento.Next;
    end;
  finally
    cdsPreProcessamento.EnableControls;
  end;
end;

procedure TfrmImportarUsuario.cbkTodosNovosClick(Sender: TObject);
begin
  try
    cdsPreProcessamento.DisableControls;
    cdsPreProcessamento.First;
    while not cdsPreProcessamento.Eof do
    begin
      if cdsPreProcessamento.FieldByName('TIPOACAO').AsString = 'INSERT' then
      begin
        cdsPreProcessamento.Edit;

        if cbkTodosNovos.Checked then
          cdsPreProcessamento.FieldByName('ENVIAR').AsString := 'S'
        else
          cdsPreProcessamento.FieldByName('ENVIAR').AsString := 'N';

        cdsPreProcessamento.Post;
      end;
      cdsPreProcessamento.Next;
    end;
  finally
    cdsPreProcessamento.EnableControls;
  end;
end;

procedure TfrmImportarUsuario.EnviaInsertAssociacaoMCM(lUser : TClientUserNewAssociateIntegrador);
var
  RESTClient: TRESTClient;
  RESTRequest: TRESTRequest;
  RESTResponse: TRESTResponse;
  FRESTParams : TRESTRequestParams;
  JSONValue: TJSONValue;
  JSONArray: TJSONArray;
  i : Integer;
  memo_RequestBody: TMemo;
  UTF8 : UTF8String;
  Valor : String;
  JSONOBject : TJSONObject;

const
  jsonAssociaMCM : String = ' { ' +
                            '    "UUIDMCM": "%s", ' +
                            '    "UUIDUSUARIO": "%s", ' +
                            '    "FLUSERADM": 0, ' +
                            '    "COMPLEMENTO": [{ ' +
                            '            "UUIDTIPOCOMPLEMENTO": "E95EEE8A-B39B-4A53-BB0F-064624F861D0", ' +
                            '            "VLCOMPLEMENTO": "%s" ' +
                            '        }, { ' +
                            '            "UUIDTIPOCOMPLEMENTO": "BC1EB465-82C7-4564-B330-535279DA2554", ' +
                            '            "VLCOMPLEMENTO": "%s" ' +
                            '        } ' +
                            '    ] ' +
                            ' } ';


begin
  // Inicialize os componentes
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
  RESTResponse := TRESTResponse.Create(nil);
  FRESTParams := TRESTRequestParams.Create;
  memo_RequestBody := TMemo.Create(nil);

  // Configure os componentes
  RESTClient.BaseURL := 'http://34.233.169.195:8091/modulockerrest/v1/api/IntegratorUserMCMInsert';
  RESTRequest.Client := RESTClient;
  RESTRequest.Response := RESTResponse;
  RESTRequest.Method := rmPOST; // Ou qualquer outro método HTTP necessário

  //memo_RequestBody.Text := Format( jsonAssociaMCM, [edtMCM.Text, UUIDUSUARIO, cdsPlanilhatorre.AsString,cdsPlanilhaapto.AsString] );
  memo_RequestBody.Text := GetDefaultSerializer.SerializeObject(lUser);

  RESTRequest.ResetToDefaults;
  RESTResponse.ResetToDefaults;

  FRESTParams.URL := 'http://34.233.169.195:8091/modulockerrest/v1/api/IntegratorUserMCMInsert' ;
  FRESTParams.Resource := '';
  FRESTParams.ContentType := 'application/json';
  FRESTParams.AuthMethod := amNONE;
//    FRESTParams.AuthUsername := UserName;
//    FRESTParams.AuthPassword := Password;
  FRESTParams.CustomBody.Clear;

  FRESTParams.CustomBody.Seek(0,soFromBeginning);
  UTF8 := UTF8String(memo_RequestBody.Text);
  FRESTParams.CustomBody.WriteBuffer(UTF8[1], Length(UTF8));

  RESTClient.BaseURL := FRESTParams.URL;
  RESTRequest.Resource := FRESTParams.Resource;

  RESTRequest.Params.Clear;
  RESTRequest.Params.Assign(FRESTParams.CustomParams);

  if FRESTParams.CustomBody.Size > 0 then
  begin
    RESTRequest.AddBody(FRESTParams.CustomBody, TRESTContentType.ctAPPLICATION_JSON);
  end;

  RESTRequest.Method := TRESTRequestMethod.rmPOST;


  // Execute a solicitação
  RESTRequest.Execute;

  // Verifique se a resposta foi bem-sucedida
  if ((RESTResponse.StatusCode =200) or (RESTResponse.StatusCode = 201)) then
  begin
    // A resposta está no formato JSON
    JSONValue := TJSONObject.ParseJSONValue(RESTResponse.Content);
    //Valor := JSONValue.GetValue<String>('UUIDUSUARIOMCM');
    //Memo1.Lines.Add(Valor);

    cdsPlanilha.Edit;
    cdsPlanilha.FieldByName('ENVIADO').AsInteger := 1;
    cdsPlanilha.Post;
    try
      if Assigned(JSONValue) and (JSONValue is TJSONArray) then
      begin
          Valor := JSONObject.GetValue('UUIDUSUARIOMCM').Value;
          Memo1.Lines.Add(Valor);
        // Converta o JSONValue para TJSONArray
        JSONArray := JSONValue as TJSONArray;
        // Faça o processamento necessário com o JSONArray
        // Por exemplo, itere pelos elementos do JSONArray e extraia os dados desejados
        for I := 0 to JSONArray.Count - 1 do
        begin
          // Acesse os elementos do JSONArray conforme necessário
          // Exemplo:
          JSONObject := JSONArray.Items[I] as TJSONObject;
          Valor := JSONObject.GetValue('UUIDUSUARIOMCM').Value;

          //Memo1.Lines.Add(Valor);

          // Envia outroEndPoint
        end;
      end;
    finally
      JSONValue.Free;
    end;
  end;

  // Libere os componentes
  RESTClient.Free;
  RESTRequest.Free;
  RESTResponse.Free;
end;

procedure TfrmImportarUsuario.EnviaUpdateAssociacaoMCM(
  lUser: TClientUserNewAssociateIntegrador);
var
  RESTClient: TRESTClient;
  RESTRequest: TRESTRequest;
  RESTResponse: TRESTResponse;
  FRESTParams : TRESTRequestParams;
  JSONValue: TJSONValue;
  JSONArray: TJSONArray;
  i : Integer;
  memo_RequestBody: TMemo;
  UTF8 : UTF8String;
  Valor : String;
  JSONOBject : TJSONObject;

const
  jsonAssociaMCM : String = ' { ' +
                            '    "UUIDMCM": "%s", ' +
                            '    "UUIDUSUARIO": "%s", ' +
                            '    "FLUSERADM": 0, ' +
                            '    "COMPLEMENTO": [{ ' +
                            '            "UUIDTIPOCOMPLEMENTO": "E95EEE8A-B39B-4A53-BB0F-064624F861D0", ' +
                            '            "VLCOMPLEMENTO": "%s" ' +
                            '        }, { ' +
                            '            "UUIDTIPOCOMPLEMENTO": "BC1EB465-82C7-4564-B330-535279DA2554", ' +
                            '            "VLCOMPLEMENTO": "%s" ' +
                            '        } ' +
                            '    ] ' +
                            ' } ';


begin
  // Inicialize os componentes
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
  RESTResponse := TRESTResponse.Create(nil);
  FRESTParams := TRESTRequestParams.Create;
  memo_RequestBody := TMemo.Create(nil);

  // Configure os componentes
  RESTClient.BaseURL := 'http://34.233.169.195:8091/modulockerrest/v1/api/IntegratorUserMCMInsert';
  RESTRequest.Client := RESTClient;
  RESTRequest.Response := RESTResponse;
  RESTRequest.Method := rmPUT; // Ou qualquer outro método HTTP necessário

  //memo_RequestBody.Text := Format( jsonAssociaMCM, [edtMCM.Text, UUIDUSUARIO, cdsPlanilhatorre.AsString,cdsPlanilhaapto.AsString] );
  memo_RequestBody.Text := GetDefaultSerializer.SerializeObject(lUser);

  RESTRequest.ResetToDefaults;
  RESTResponse.ResetToDefaults;

  FRESTParams.URL := 'http://34.233.169.195:8091/modulockerrest/v1/api/IntegratorUserMCMInsert' ;
  FRESTParams.Resource := '';
  FRESTParams.ContentType := 'application/json';
  FRESTParams.AuthMethod := amNONE;
//    FRESTParams.AuthUsername := UserName;
//    FRESTParams.AuthPassword := Password;
  FRESTParams.CustomBody.Clear;

  FRESTParams.CustomBody.Seek(0,soFromBeginning);
  UTF8 := UTF8String(memo_RequestBody.Text);
  FRESTParams.CustomBody.WriteBuffer(UTF8[1], Length(UTF8));

  RESTClient.BaseURL := FRESTParams.URL;
  RESTRequest.Resource := FRESTParams.Resource;

  RESTRequest.Params.Clear;
  RESTRequest.Params.Assign(FRESTParams.CustomParams);

  if FRESTParams.CustomBody.Size > 0 then
  begin
    RESTRequest.AddBody(FRESTParams.CustomBody, TRESTContentType.ctAPPLICATION_JSON);
  end;

  RESTRequest.Method := TRESTRequestMethod.rmPUT;


  // Execute a solicitação
  RESTRequest.Execute;

  // Verifique se a resposta foi bem-sucedida
  if ((RESTResponse.StatusCode =200) or (RESTResponse.StatusCode = 201)) then
  begin
    // A resposta está no formato JSON
    JSONValue := TJSONObject.ParseJSONValue(RESTResponse.Content);
    Valor := JSONValue.GetValue<String>('UUIDUSUARIOMCM');
    Memo1.Lines.Add(Valor);

    cdsPlanilha.Edit;
    cdsPlanilha.FieldByName('ENVIADO').AsInteger := 1;
    cdsPlanilha.Post;
    try
      if Assigned(JSONValue) then
      begin
          //Valor := JSONObject.GetValue('UUIDUSUARIOMCM').Value;
          //Memo1.Lines.Add(Valor);
        // Converta o JSONValue para TJSONArray
        //JSONArray := JSONValue as TJSONArray;
        // Faça o processamento necessário com o JSONArray
        // Por exemplo, itere pelos elementos do JSONArray e extraia os dados desejados
        //for I := 0 to JSONArray.Count - 1 do
        begin
          // Acesse os elementos do JSONArray conforme necessário
          // Exemplo:


          // Envia outroEndPoint
        end;
      end;
    finally
      JSONValue.Free;
    end;
  end;

  // Libere os componentes
  RESTClient.Free;
  RESTRequest.Free;
  RESTResponse.Free;
end;

function TfrmImportarUsuario.FormatarTelefone(aTexto: string): string;
begin
  Result := '';

  if Trim(aTexto) = '' then
  begin
    if cbGerarTelefone.Checked then
      Result := GerarTelefone(Trim(aTexto), edDDDPadrao.Text);

    Exit;
  end;

  Result := StringReplace(aTexto,' ','', [rfReplaceAll]);
  Result := StringReplace(Result,'-','', [rfReplaceAll]);
  Result := StringReplace(Result,'(','', [rfReplaceAll]);
  Result := StringReplace(Result,')','', [rfReplaceAll]);
  Result := StringReplace(Result,'}','', [rfReplaceAll]);
  Result := StringReplace(Result,'{','', [rfReplaceAll]);

  if length(Result) <= 9 then
    Result := '11' + Result;

  if length(Result) <= 11 then
    Result := '55' + Result;
end;

procedure TfrmImportarUsuario.FormShow(Sender: TObject);
begin
  qryMCM.Close;
  qryMCM.Open;

  qryTipoComplemento.Close;
  qryTipoComplemento.Open;

  qryTipoComplemento2.Close;
  qryTipoComplemento2.Open;
end;

function TfrmImportarUsuario.GerarTelefone(aTexto, DDD: string): string;
var Telefone:string;
loop: Boolean;
begin
  loop := True;

  while loop do
  begin
    Telefone := '55'+DDD+ IntToStr(RandomRange(100000000,999999999));

    DM.qryAux.Close;
    DM.qryAux.SQL.Text :=
      ' SELECT TOP 1 IDUSUARIO '+
      ' FROM MLUSUARIO WITH(NOLOCK) '+
      ' WHERE TELEFONE = '''+Telefone+'''';
    DM.qryAux.Open;
    DM.qryAux.First;

    if DM.qryAux.Eof and DM.qryAux.Bof then
      loop := False
  end;

  Result := Telefone;
end;

function TfrmImportarUsuario.GetStrNumber(const S: string): string;
var
  vText : PChar;
begin
  vText := PChar(S);
  Result := '';

  while (vText^ <> #0) do
  begin
    {$IFDEF UNICODE}
    if CharInSet(vText^, ['0'..'9']) then
    {$ELSE}
    if vText^ in ['0'..'9'] then
    {$ENDIF}
      Result := Result + vText^;

    Inc(vText);
  end;
end;

procedure TfrmImportarUsuario.grPreProcessamentoDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  if cdsPreProcessamento.IsEmpty then
    Exit;

  if (cdsPreProcessamento.FieldByName('NMUSUARIO_ATUAL').AsString = '')  and
    (cdsPreProcessamento.FieldByName('TELEFONE_ATUAL').AsString = '') and
    (cdsPreProcessamento.FieldByName('RECEIVERID_ATUAL').AsInteger = 0)
   then
  begin
    grPreProcessamento.Canvas.Brush.Color:= $0080FF80;
    grPreProcessamento.DefaultDrawDataCell(Rect, grPreProcessamento.columns[datacol].field, State);
  end
  else
  if ((cdsPreProcessamento.FieldByName('NMUSUARIO_ATUAL').AsString <> cdsPreProcessamento.FieldByName('NMUSUARIO_NOVO').AsString)  or
    ((cdsPreProcessamento.FieldByName('TELEFONE_ATUAL').AsString <> cdsPreProcessamento.FieldByName('TELEFONE_NOVO').AsString) and (Copy(cdsPreProcessamento.FieldByName('TELEFONE_NOVO').AsString,0,4) <> '5500')) or
    (cdsPreProcessamento.FieldByName('RECEIVERID_ATUAL').AsInteger <> cdsPreProcessamento.FieldByName('RECEIVERID_NOVO').AsInteger) or
    (cdsPreProcessamento.FieldByName('VLCOMPLEMENTO1_ATUAL').AsString <> cdsPreProcessamento.FieldByName('VLCOMPLEMENTO1_NOVO').AsString)or
    (cdsPreProcessamento.FieldByName('VLCOMPLEMENTO2_ATUAL').AsString <> cdsPreProcessamento.FieldByName('VLCOMPLEMENTO2_NOVO').AsString))
    and
    (cdsPreProcessamento.FieldByName('NMUSUARIO_NOVO').AsString <> '')  and
    (cdsPreProcessamento.FieldByName('TELEFONE_NOVO').AsString <> '') and
    (cdsPreProcessamento.FieldByName('RECEIVERID_NOVO').AsInteger > 0)
   then
  begin
    grPreProcessamento.Canvas.Brush.Color:= $0080FFFF;
    grPreProcessamento.DefaultDrawDataCell(Rect, grPreProcessamento.columns[datacol].field, State);
  end;
end;

function TfrmImportarUsuario.InsertUsuario(UUIDINTEGRADOR: string;UUIDMCM: string;FLUSERADM: Integer;NOME: string;TELEFONE: string;COMPLEMENTO : TObjectList<TClientUserComplemento>): string;
var
  RESTClient: TRESTClient;
  RESTRequest: TRESTRequest;
  RESTResponse: TRESTResponse;
  FRESTParams : TRESTRequestParams;
  JSONValue: TJSONValue;
  JSONArray: TJSONArray;
  i,y : Integer;
  memo_RequestBody: TMemo;
  UTF8 : UTF8String;
  Valor : String;
  JSONOBject : TJSONObject;
  URL: string;

  lUser : TClientUserNewAssociateIntegrador;
  lUserCompl : TClientUserComplemento;
  Tentativas: Integer;
  Finalizado: Boolean;
const
  jsonInsereUser : String = ' { ' +
                            '    "UUIDINTEGRADOR": "%s",' +
                            '    "USUARIO": [{ ' +
                            '            "NOME": "%s", ' +
                            '            "TELEFONE": "%s", ' +
                            '            "FLRECEIVEINCOMMONBOXES": 0, ' +
                            '            "FLCADEIRANTE": 0 ' +
                            '        } ' +
                            '    ] ' +
                            '} ' ;

begin
  Application.ProcessMessages;
  Result := '';
  Tentativas := 0;
  Finalizado := False;
  // Inicialize os componentes
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
  RESTResponse := TRESTResponse.Create(nil);
  FRESTParams := TRESTRequestParams.Create;
  memo_RequestBody := TMemo.Create(nil);

  if UUIDINTEGRADOR = '' then
    UUIDINTEGRADOR := 'F637AF90-09A3-4A59-BDB8-14A250066D36'; //coloco o integrador Easytech só para passar pela validação

  URL := 'http://34.233.169.195:8091/modulockerrest/v1/api/IntegratorUserInsert';
  memo_RequestBody.Text := Format( jsonInsereUser, [UUIDINTEGRADOR, NOME,TELEFONE] );

  // Configure os componentes
  RESTClient.BaseURL := URL;
  RESTRequest.Client := RESTClient;
  RESTRequest.Response := RESTResponse;
  RESTRequest.Method := rmPOST; // Ou qualquer outro método HTTP necessário

  RESTRequest.ResetToDefaults;
  RESTResponse.ResetToDefaults;

  FRESTParams.URL := URL;
  FRESTParams.Resource := '';
  FRESTParams.ContentType := 'application/json';
  FRESTParams.AuthMethod := amNONE;
//    FRESTParams.AuthUsername := UserName;
//    FRESTParams.AuthPassword := Password;
  FRESTParams.CustomBody.Clear;

  FRESTParams.CustomBody.Seek(0,soFromBeginning);
  UTF8 := UTF8String(memo_RequestBody.Text);
  FRESTParams.CustomBody.WriteBuffer(UTF8[1], Length(UTF8));

  RESTClient.BaseURL := FRESTParams.URL;
  RESTRequest.Resource := FRESTParams.Resource;

  RESTRequest.Params.Clear;
  RESTRequest.Params.Assign(FRESTParams.CustomParams);

  if FRESTParams.CustomBody.Size > 0 then
  begin
    RESTRequest.AddBody(FRESTParams.CustomBody, TRESTContentType.ctAPPLICATION_JSON);
  end;

  RESTRequest.Method := TRESTRequestMethod.rmPOST;

  while (Tentativas <= 3) and (Finalizado = False) do
  begin
    Tentativas := Tentativas + 1;
    try
      // Execute a solicitação
      RESTRequest.Execute;

      // Verifique se a resposta foi bem-sucedida
      if ((RESTResponse.StatusCode = 200) or (RESTResponse.StatusCode = 201)) then
      begin
        Finalizado := True;

        // A resposta está no formato JSON
        JSONValue := TJSONObject.ParseJSONValue(RESTResponse.Content);
        try
          if Assigned(JSONValue) and (JSONValue is TJSONArray) then
          begin
            // Converta o JSONValue para TJSONArray
            JSONArray := JSONValue as TJSONArray;
            // Faça o processamento necessário com o JSONArray
            // Por exemplo, itere pelos elementos do JSONArray e extraia os dados desejados
            for I := 0 to JSONArray.Count - 1 do
            begin
              // Acesse os elementos do JSONArray conforme necessário
              JSONObject := JSONArray.Items[I] as TJSONObject;

              lUser := TClientUserNewAssociateIntegrador.Create;
              lUser.UUIDMCM := UUIDMCM;
              lUser.UUIDUSUARIO := JSONObject.GetValue('UUIDUSUARIO').Value;
              lUser.FLUSERADM := FLUSERADM;

              lUser.COMPLEMENTO := TObjectList<TClientUserComplemento>.Create;

              for y := 0 to COMPLEMENTO.Count -1 do
              begin
                lUserCompl := TClientUserComplemento.Create;
                lUserCompl.UUIDTIPOCOMPLEMENTO := COMPLEMENTO.Items[y].UUIDTIPOCOMPLEMENTO;
                lUserCompl.VLCOMPLEMENTO := COMPLEMENTO.Items[y].VLCOMPLEMENTO;

                lUser.COMPLEMENTO.Add(lUserCompl);
              end;

              EnviaInsertAssociacaoMCM(lUser);
              // Envia outroEndPoint

              Result :=  lUser.UUIDUSUARIO;
            end;
          end;
        finally
          JSONValue.Free;
        end;
      end;
    except
      Sleep(5000);
    end;
  end;

  // Libere os componentes
  RESTClient.Free;
  RESTRequest.Free;
  RESTResponse.Free;
end;

function TfrmImportarUsuario.NumeroPorLetra(n: integer): string;
begin
  Result := '';

  case n of
    1: Result := 'A';
    2: Result := 'B';
    3: Result := 'C';
    4: Result := 'D';
    5: Result := 'E';
    6: Result := 'F';
  end;
end;

function TfrmImportarUsuario.TrocaCaracterEspecial(aTexto: string;
  aLimExt: boolean): string;
const
  //Lista de caracteres especiais
  xCarEsp: array[1..40] of String = ('á', 'à', 'ã', 'â', 'ä','Á', 'À', 'Ã', 'Â', 'Ä',
                                     'é', 'è','É', 'È','ê','Ê','í', 'ì','Í', 'Ì',
                                     'ó', 'ò', 'ö','õ', 'ô','Ó', 'Ò', 'Ö', 'Õ', 'Ô',
                                     'ú', 'ù', 'ü','Ú','Ù', 'Ü','ç','Ç','ñ','Ñ');
  //Lista de caracteres para troca
  xCarTro: array[1..40] of String = ('a', 'a', 'a', 'a', 'a','A', 'A', 'A', 'A', 'A',
                                     'e', 'e','E', 'E','e','E','i', 'i','I', 'I',
                                     'o', 'o', 'o','o', 'o','O', 'O', 'O', 'O', 'O',
                                     'u', 'u', 'u','u','u', 'u','c','C','n', 'N');
  //Lista de Caracteres Extras
  xCarExt: array[1..50] of string = ('<','>','!','@','#','$','%','¨','&','*',
                                     '(',')','_','+','=','{','}','[',']','?',
                                     ';',':',',','|','*','"','~','^','´','`',
                                     '¨','æ','Æ','ø','£','Ø','ƒ','ª','º','¿',
                                     '®','½','¼','ß','µ','þ','ý','Ý','/','\');
var
  xTexto : string;
  i : Integer;

  Function tira_espaco(x:String):String; Export;
  var
  quant: integer;
  x_ini, x_fim: string;
  Begin
    quant:= Length(x);
    x_ini:= copy(x,0,1);
    x_fim:= copy(x,quant,1);

     if (x_ini = ' ') and (x_fim = ' ') then
       begin
        delete(x,1,1);
        delete(x,(quant-1),1);
       end;
     if (x_ini = ' ') and (x_fim <> ' ') then
        delete(x,1,1);

     if (x_ini <> ' ') and (x_fim = ' ') then
        delete(x,quant,1);

    Result:=x;
  end;
begin
   xTexto := aTexto;

   xTexto := StringReplace(xTexto, '\t', '', [rfreplaceall]);
   xTexto := StringReplace(xTexto, '''', '', [rfreplaceall]);

   for i := 1 to 40 do
     xTexto := StringReplace(xTexto, xCarEsp[i], xCarTro[i], [rfreplaceall]);

   xTexto := StringReplace(xTexto, '  ', ' ', [rfreplaceall]);
   xTexto := StringReplace(xTexto, '   ', ' ', [rfreplaceall]);
   //De acordo com o parâmetro aLimExt, elimina caracteres extras.
   if (aLimExt) then
     for i := 1 to 50 do
       xTexto := StringReplace(xTexto, xCarExt[i], '', [rfreplaceall]);

   Result := tira_espaco(xTexto);
end;

function TfrmImportarUsuario.UpdateUsuario(UUIDINTEGRADOR: string; UUIDUSUARIO: string;UUIDMCM: string;FLUSERADM: Integer;NOME: string;TELEFONE: string;COMPLEMENTO : TObjectList<TClientUserComplemento>): string;
var
  RESTClient: TRESTClient;
  RESTRequest: TRESTRequest;
  RESTResponse: TRESTResponse;
  FRESTParams : TRESTRequestParams;
  JSONValue: TJSONValue;
  JSONArray: TJSONArray;
  i,y : Integer;
  memo_RequestBody: TMemo;
  UTF8 : UTF8String;
  Valor : String;
  JSONOBject : TJSONObject;
  URL: string;

  lUser : TClientUserNewAssociateIntegrador;
  lUserCompl : TClientUserComplemento;
  Tentativas: Integer;
  Finalizado: Boolean;
const
  jsonInsereUser : String = ' { ' +
                            '    "UUIDINTEGRADOR": "%s",' +
                            '    "UUIDUSUARIO": "%s",' +
                            '    "NOME": "%s",' +
                            '    "TELEFONE": "%s", ' +
                            '    "FLCADEIRANTE": 0,' +
                            '    "FLRECEIVEINCOMMONBOXES": 0 ' +
                            '        } ' +
                            '    ] ' +
                            '} ' ;
begin
  Application.ProcessMessages;
  Result := '';
  Tentativas := 0;
  Finalizado := False;

  // Inicialize os componentes
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
  RESTResponse := TRESTResponse.Create(nil);
  FRESTParams := TRESTRequestParams.Create;
  memo_RequestBody := TMemo.Create(nil);

  if UUIDINTEGRADOR = '' then
    UUIDINTEGRADOR := 'F637AF90-09A3-4A59-BDB8-14A250066D36'; //coloco o integrador Easytech só para passar pela validação

  URL := 'http://34.233.169.195:8091/modulockerrest/v1/api/IntegratorUserUpdate';
  memo_RequestBody.Text := Format( jsonInsereUser, [UUIDINTEGRADOR, UUIDUSUARIO, NOME,TELEFONE] );

  // Configure os componentes
  RESTClient.BaseURL := URL;
  RESTRequest.Client := RESTClient;
  RESTRequest.Response := RESTResponse;
  RESTRequest.Method := rmPOST; // Ou qualquer outro método HTTP necessário

  RESTRequest.ResetToDefaults;
  RESTResponse.ResetToDefaults;

  FRESTParams.URL := URL;
  FRESTParams.Resource := '';
  FRESTParams.ContentType := 'application/json';
  FRESTParams.AuthMethod := amNONE;
//    FRESTParams.AuthUsername := UserName;
//    FRESTParams.AuthPassword := Password;
  FRESTParams.CustomBody.Clear;

  FRESTParams.CustomBody.Seek(0,soFromBeginning);
  UTF8 := UTF8String(memo_RequestBody.Text);
  FRESTParams.CustomBody.WriteBuffer(UTF8[1], Length(UTF8));

  RESTClient.BaseURL := FRESTParams.URL;
  RESTRequest.Resource := FRESTParams.Resource;

  RESTRequest.Params.Clear;
  RESTRequest.Params.Assign(FRESTParams.CustomParams);

  if FRESTParams.CustomBody.Size > 0 then
  begin
    RESTRequest.AddBody(FRESTParams.CustomBody, TRESTContentType.ctAPPLICATION_JSON);
  end;

  RESTRequest.Method := TRESTRequestMethod.rmPUT;

  while (Tentativas <= 3) and (Finalizado = False) do
  begin
    Tentativas := Tentativas + 1;
    try
      // Execute a solicitação
      RESTRequest.Execute;

      // Verifique se a resposta foi bem-sucedida
      if ((RESTResponse.StatusCode = 200) or (RESTResponse.StatusCode = 201)) then
      begin
        Finalizado := True;

        // A resposta está no formato JSON
        JSONValue := TJSONObject.ParseJSONValue(RESTResponse.Content);
        try
          if Assigned(JSONValue) then
          begin
            // Converta o JSONValue para TJSONArray
            //JSONArray := JSONValue as TJSONArray;
            // Faça o processamento necessário com o JSONArray
            // Por exemplo, itere pelos elementos do JSONArray e extraia os dados desejados
            //for I := 0 to JSONArray.Count - 1 do
            begin
              // Acesse os elementos do JSONArray conforme necessário
              // Exemplo:
              //JSONObject := JSONArray.Items[I] as TJSONObject;

              lUser := TClientUserNewAssociateIntegrador.Create;
              lUser.UUIDMCM := UUIDMCM;
              lUser.UUIDUSUARIO := UUIDUSUARIO;
              lUser.FLUSERADM := FLUSERADM;

              lUser.COMPLEMENTO := TObjectList<TClientUserComplemento>.Create;

              for y := 0 to COMPLEMENTO.Count -1 do
              begin
                lUserCompl := TClientUserComplemento.Create;
                lUserCompl.UUIDTIPOCOMPLEMENTO := COMPLEMENTO.Items[y].UUIDTIPOCOMPLEMENTO;
                lUserCompl.VLCOMPLEMENTO := COMPLEMENTO.Items[y].VLCOMPLEMENTO;

                lUser.COMPLEMENTO.Add(lUserCompl);
              end;

              EnviaUpdateAssociacaoMCM(lUser);
              // Envia outroEndPoint

              Result :=  lUser.UUIDUSUARIO;
            end;
          end;
        finally
          JSONValue.Free;
        end;
      end;
    except
      Sleep(5000);
    end;
  end;

  // Libere os componentes
  RESTClient.Free;
  RESTRequest.Free;
  RESTResponse.Free;
end;

{ TClientUserNewAssociateIntegrador }

procedure TClientUserNewAssociateIntegrador.SetCOMPLEMENTO(
  const Value: TObjectlist<TClientUserComplemento>);
begin
  FCOMPLEMENTO := Value;
end;

procedure TClientUserNewAssociateIntegrador.SetFLUSERADM(const Value: Integer);
begin
  FFLUSERADM := Value;
end;

procedure TClientUserNewAssociateIntegrador.SetUUIDMCM(const Value: String);
begin
  FUUIDMCM := Value;
end;

procedure TClientUserNewAssociateIntegrador.SetUUIDUSUARIO(const Value: String);
begin
  FUUIDUSUARIO := Value;
end;
  {
procedure TClientUserNewAssociateIntegrador.SetUUIDUSUARIOMCM(
  const Value: String);
begin
  FUUIDUSUARIOMCM := Value;
end;}

{ TClientUserComplemento }
  {
procedure TClientUserComplemento.SetDSCOMPLEMENTO(const Value: String);
begin
  FDSCOMPLEMENTO := Value;
end;}

procedure TClientUserComplemento.SetUUIDTIPOCOMPLEMENTO(const Value: String);
begin
  FUUIDTIPOCOMPLEMENTO := Value;
end;

procedure TClientUserComplemento.SetVLCOMPLEMENTO(const Value: String);
begin
  FVLCOMPLEMENTO := Value;
end;

end.
