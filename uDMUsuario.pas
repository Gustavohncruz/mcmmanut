unit uDMUsuario;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMUsuario = class(TDataModule)
    qryPesquisa: TFDQuery;
    qryAux: TFDQuery;
    qryUsuario: TFDQuery;
    qryPesquisaIDUSUARIO: TFDAutoIncField;
    qryPesquisaNMUSUARIO: TStringField;
    qryPesquisaTELEFONE: TStringField;
    qryPesquisaSYSTEMOP: TStringField;
    qryPesquisaVERSIONOP: TStringField;
    qryPesquisaSTUSUARIO: TIntegerField;
    qryPesquisaDTUPDATE: TSQLTimeStampField;
    qryPesquisaFLCADEIRANTE_STR: TStringField;
    qryPesquisaUUIDUSUARIO: TGuidField;
    qryPesquisaFLCADEIRANTE: TIntegerField;
    qryPesquisaNOTIFYWPP_STR: TStringField;
    qryPesquisaSITUACAO: TStringField;
    qryPesquisaNOTIFYWPP: TIntegerField;
    qryPesquisaDTINC: TSQLTimeStampField;
    qrylstSimNao: TFDQuery;
    qrylstSimNaoNOME: TStringField;
    qrylsStatusUsuario: TFDQuery;
    qrylsStatusUsuarioIDSTUSUARIO: TIntegerField;
    qrylsStatusUsuarioNOME: TStringField;
    qryMCM: TFDQuery;
    qryComplemento: TFDQuery;
    qryMCMIDMCM: TFDAutoIncField;
    qryMCMDSMCM: TStringField;
    qryMCMAPROVACAOAUTOMATICA: TIntegerField;
    qryMCMIDENDERECO: TIntegerField;
    qryMCMFLUSERADM: TIntegerField;
    qryMCMSTUSUARIO: TIntegerField;
    qrylstSimNaoADM: TFDQuery;
    qrylsStatusMCM: TFDQuery;
    qrylsStatusMCMIDSTUSUARIO: TIntegerField;
    qrylsStatusMCMNOME: TStringField;
    qrylstSimNaoADMNOME: TStringField;
    qryUsuarioIDUSUARIO: TFDAutoIncField;
    qryUsuarioNMUSUARIO: TStringField;
    qryUsuarioTELEFONE: TStringField;
    qryUsuarioSYSTEMOP: TStringField;
    qryUsuarioVERSIONOP: TStringField;
    qryUsuarioSTUSUARIO: TIntegerField;
    qryUsuarioDTUPDATE: TSQLTimeStampField;
    qryUsuarioFLCADEIRANTE: TIntegerField;
    qryUsuarioNOTIFYWPP: TIntegerField;
    qryUsuarioUUIDUSUARIO: TGuidField;
    qryUsuarioAdmAcesso: TFDQuery;
    fduMCM: TFDUpdateSQL;
    qryMCMUUIDUSUARIOMCM: TGuidField;
    qryMCMFLUSERADM_STR: TStringField;
    qryMCMNOME: TStringField;
    qryMCMIDUSUARIO: TFDAutoIncField;
    qryMCMIDGRUPOUSUARIO: TIntegerField;
    qryUsuarioAdmAcessoIDUSUARIOADMACESSO: TFDAutoIncField;
    qryUsuarioAdmAcessoIDUSUARIO: TIntegerField;
    qryUsuarioAdmAcessoIDGRUPOUSUARIO: TIntegerField;
    qryUsuarioAdmAcessoDIASEMANA: TStringField;
    qryUsuarioAdmAcessoINICIO: TStringField;
    qryUsuarioAdmAcessoFIM: TStringField;
    fduComplemento: TFDUpdateSQL;
    qrylsMCM: TFDQuery;
    qrylsMCMIDMCM: TFDAutoIncField;
    qrylsMCMIDENDERECO: TIntegerField;
    qrylsMCMIDTEMPLATEBOX: TIntegerField;
    qrylsMCMIDMODELOMCM: TIntegerField;
    qrylsMCMSNMCM: TStringField;
    qrylsMCMDHINSTALACAO: TSQLTimeStampField;
    qrylsMCMDHATIVACAO: TSQLTimeStampField;
    qrylsMCMDHDESINSTALACAO: TSQLTimeStampField;
    qrylsMCMUID: TStringField;
    qrylsMCMSEED: TStringField;
    qrylsMCMDSMCM: TStringField;
    qrylsMCMOBS: TStringField;
    qrylsMCMCONNID: TStringField;
    qrylsMCMLAT: TFloatField;
    qrylsMCMLON: TFloatField;
    qrylsMCMIP: TStringField;
    qrylsMCMSTMCM: TIntegerField;
    qrylsMCMENABLEOFFLINEPICKUP: TIntegerField;
    qrylsMCMIDINSTALL: TIntegerField;
    qrylsMCMCAHTAVALIDITYMIN: TIntegerField;
    qrylsMCMUUIDMCM: TGuidField;
    qrylsMCMAPROVACAOAUTOMATICA: TIntegerField;
    qrylsMCMIDPARCEIRO: TIntegerField;
    qrylsMCMIDMODALIDADE: TIntegerField;
    qrylsMCMIDTIPOCONTRATO: TIntegerField;
    qrylsMCMIDTIPOPORTARIA: TIntegerField;
    qrylsMCMISUPGRADED: TIntegerField;
    qrylsMCMETIQUETAMCM: TStringField;
    qryMCMIDCIDADE: TIntegerField;
    qryMCMLOGRADOURO: TStringField;
    qryMCMNUMERO: TStringField;
    qryMCMCOMPLEMENTO: TStringField;
    qryMCMBAIRRO: TStringField;
    qryMCMCEP: TStringField;
    qrylsComplementoMCM: TFDQuery;
    qrylsComplementoMCMIDTIPOCOMPLEMENTO: TIntegerField;
    qrylsComplementoMCMORDEM: TIntegerField;
    qrylsComplementoMCMIDMCM: TFDAutoIncField;
    qryComplementoIDENDERECO: TIntegerField;
    qryComplementoORDEM: TIntegerField;
    qryComplementoVLCOMPLEMENTO: TStringField;
    qryComplementoIDTIPOCOMPLEMENTO: TIntegerField;
    qryComplementoIDCOMPLEMENTO: TFDAutoIncField;
    qryComplementoDSCOMPLEMENTO: TStringField;
    qrylsComplementoMCMDSCOMPLEMENTO: TStringField;
    qrylstSimNaoID: TIntegerField;
    qrylstSimNaoADMID: TIntegerField;
    qrylsComplementoPadrao: TFDQuery;
    qrylsComplementoPadraoVLCOMPLEMENTO: TStringField;
    qrylsComplementoPadraoIDTIPOCOMPLEMENTO: TIntegerField;
    qryMCMIP: TStringField;
    qrylsMCMIDGRUPOUSUARIO: TFDAutoIncField;
    qrylsMCMIDCIDADE: TIntegerField;
    qrylsMCMLOGRADOURO: TStringField;
    qrylsMCMNUMERO: TStringField;
    qrylsMCMCOMPLEMENTO: TStringField;
    qrylsMCMBAIRRO: TStringField;
    qrylsMCMCEP: TStringField;
    qryUsuarioEndereco: TFDQuery;
    qryUsuarioEnderecoIDENDERECO: TIntegerField;
    qryUsuarioEnderecoIDUSUARIO: TIntegerField;
    qryUsuarioEnderecoIDMCM: TIntegerField;
    qryUsuarioIDPARENTMCM: TIntegerField;
    qryComplementoIDMCM: TIntegerField;
    qryUsuarioTOKEN: TStringField;
    procedure qryMCMAfterScroll(DataSet: TDataSet);
    procedure qryComplementoBeforeApplyUpdates(DataSet: TFDDataSet);
    procedure qryComplementoAfterInsert(DataSet: TDataSet);
    procedure qrylsMCMAfterScroll(DataSet: TDataSet);
    procedure qryUsuarioAfterInsert(DataSet: TDataSet);
    procedure qryComplementoVLCOMPLEMENTOGetText(Sender: TField;
      var Text: string; DisplayText: Boolean);
    procedure qryMCMAfterInsert(DataSet: TDataSet);
    procedure qryMCMBeforeApplyUpdates(DataSet: TFDDataSet);
    procedure qryUsuarioEnderecoAfterScroll(DataSet: TDataSet);
    procedure qryUsuarioBeforeApplyUpdates(DataSet: TFDDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    _lInsert: Boolean;
  end;

var
  DMUsuario: TDMUsuario;

implementation
uses uDM;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDMUsuario.qryComplementoAfterInsert(DataSet: TDataSet);
begin
  qryComplementoIDENDERECO.AsInteger := -1;
  qryComplementoIDMCM.AsInteger := -1;
end;

procedure TDMUsuario.qryComplementoBeforeApplyUpdates(DataSet: TFDDataSet);
begin
  if _lInsert then
  begin
    try
      qryMCM.DisableControls;
      qryComplemento.DisableControls;
      qryComplemento.Filtered := False;

      qryMCM.First;
      while not qryMCM.Eof do
      begin
        qryComplemento.Filtered := False;
        qryComplemento.Filter := 'IDENDERECO='+IntToStr(qryMCMIDENDERECO.AsInteger);
        qryComplemento.Filtered := True;

        qryComplemento.First;
        while not qryComplemento.Eof do
        begin
          qryComplemento.Edit;
          qryComplementoIDENDERECO.AsInteger := qryUsuarioEnderecoIDENDERECO.AsInteger;
          qryComplemento.Post;
          //qryComplemento.Next;
        end;
        qryMCM.Next;
      end;
    finally
      qryComplemento.Filtered := False;
      qryComplemento.Filter := 'IDENDERECO='+IntToStr(qryUsuarioEnderecoIDENDERECO.AsInteger);
      qryComplemento.Filtered := True;

      qryMCM.EnableControls;
      qryComplemento.EnableControls;
    end;
  end;
end;

procedure TDMUsuario.qryComplementoVLCOMPLEMENTOGetText(Sender: TField;
  var Text: string; DisplayText: Boolean);
begin
  Text := UpperCase(qryComplementoVLCOMPLEMENTO.Value);
end;

procedure TDMUsuario.qrylsMCMAfterScroll(DataSet: TDataSet);
begin
  if not qrylsMCM.IsEmpty then
  begin
    qrylsComplementoMCM.Close;
    qrylsComplementoMCM.ParamByName('IDMCM').AsInteger := qrylsMCMIDMCM.AsInteger;
    qrylsComplementoMCM.Open;
  end
  else
  begin
    qrylsComplementoMCM.Close;
    qrylsComplementoPadrao.Close;
  end;
end;

procedure TDMUsuario.qryMCMAfterInsert(DataSet: TDataSet);
begin
  qryMCMFLUSERADM.AsInteger := 0;
  qryMCMSTUSUARIO.AsInteger := 0;
end;

procedure TDMUsuario.qryMCMAfterScroll(DataSet: TDataSet);
begin
  if (qryUsuarioEndereco.ParamByName('IDUSUARIO').AsInteger <> qryUsuarioIDUSUARIO.AsInteger) or
  (qryUsuarioEndereco.ParamByName('IDMCM').AsInteger <> qryMCMIDMCM.AsInteger) then
  begin
    qryUsuarioEndereco.Close;
    qryUsuarioEndereco.ParamByName('IDUSUARIO').AsInteger := qryUsuarioIDUSUARIO.AsInteger;
    qryUsuarioEndereco.ParamByName('IDMCM').AsInteger := qryMCMIDMCM.AsInteger;
    qryUsuarioEndereco.Open;
  end;
end;

procedure TDMUsuario.qryMCMBeforeApplyUpdates(DataSet: TFDDataSet);
begin
  if _lInsert then
  begin
    qryMCM.Edit;
    qryMCMIDUSUARIO.AsInteger := qryUsuarioIDUSUARIO.AsInteger;
    qryMCM.Post;
  end;
end;

procedure TDMUsuario.qryUsuarioAfterInsert(DataSet: TDataSet);
begin
  qryUsuarioNOTIFYWPP.AsInteger := 0;
  qryUsuarioFLCADEIRANTE.AsInteger := 0;
  qryUsuarioSTUSUARIO.AsInteger := 0;
  qryUsuarioTOKEN.AsString := 'INTEGRADOR';
end;

procedure TDMUsuario.qryUsuarioBeforeApplyUpdates(DataSet: TFDDataSet);
begin
  if qryUsuarioNOTIFYWPP.IsNull then
  begin
    qryUsuario.Edit;
    qryUsuarioNOTIFYWPP.AsInteger := 0;
    qryUsuario.Post;
  end;

  if qryUsuarioIDPARENTMCM.IsNull then
  begin
    qryMCM.First;
    qryUsuario.Edit;
    qryUsuarioIDPARENTMCM.AsInteger := qryMCMIDMCM.AsInteger;
    qryUsuario.Post;
  end;

end;

procedure TDMUsuario.qryUsuarioEnderecoAfterScroll(DataSet: TDataSet);
begin
  if qryUsuarioEnderecoIDENDERECO.AsInteger >0 then
  begin
    try
      qryComplemento.DisableControls;
      qryComplemento.Filtered := False;
      qryComplemento.Filter := 'IDENDERECO='+IntToStr(qryUsuarioEnderecoIDENDERECO.AsInteger);
      qryComplemento.Filtered := True;

      if qryComplemento.RecordCount = 0 then
      begin
        qryComplemento.Filtered := False;
        qryComplemento.Filter := 'IDENDERECO='+IntToStr(qryMCMIDENDERECO.AsInteger);
        qryComplemento.Filtered := True;
      end;

    finally
      qryComplemento.EnableControls;
    end;
  end;
end;

end.
