unit uDMUsuarioOffice;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMUsuarioOffice = class(TDataModule)
    qryAux: TFDQuery;
    qryPesquisa: TFDQuery;
    qryUsuario: TFDQuery;
    qrylstSimNao: TFDQuery;
    qrylstSimNaoID: TIntegerField;
    qrylstSimNaoNOME: TStringField;
    qryUsuarioIDUSUARIO: TFDAutoIncField;
    qryUsuarioNOME: TStringField;
    qryUsuarioTELEFONE: TStringField;
    qryUsuarioLOGIN: TStringField;
    qryUsuarioSENHA: TStringField;
    qryUsuarioUPDATEPSW: TIntegerField;
    qryUsuarioIDGRUPOUSUARIO: TIntegerField;
    qryPesquisaIDUSUARIO: TFDAutoIncField;
    qryPesquisaNOME: TStringField;
    qryPesquisaTELEFONE: TStringField;
    qryPesquisaLOGIN: TStringField;
    qryPesquisaSENHA: TStringField;
    qryPesquisaUPDATEPSW: TIntegerField;
    qryPesquisaIDGRUPOUSUARIO: TIntegerField;
    qryPesquisaDSGRUPO: TStringField;
    qryGrupoUsuario: TFDQuery;
    qryGrupoUsuarioIDGRUPOUSUARIO: TFDAutoIncField;
    qryGrupoUsuarioIDPERMISSAOACESSO: TIntegerField;
    qryGrupoUsuarioDSGRUPO: TStringField;
    qryGrupoUsuarioIDUNIDADELOGICA: TIntegerField;
    qryGrupoUsuarioIDUSUARIO: TIntegerField;
    qryGrupoUsuarioSTUSUARIO: TIntegerField;
    qryGrupoUsuarioFLUSERADM: TIntegerField;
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
    qrylstSimNaoADM: TFDQuery;
    qrylsStatusUsuario: TFDQuery;
    qrylsStatusUsuarioIDSTUSUARIO: TIntegerField;
    qrylsStatusUsuarioNOME: TStringField;
    qrylstGrupoUsuario: TFDQuery;
    qrylstGrupoUsuarioIDGRUPOUSUARIO: TFDAutoIncField;
    qrylstGrupoUsuarioIDPERMISSAOACESSO: TIntegerField;
    qrylstGrupoUsuarioDSGRUPO: TStringField;
    qrylstGrupoUsuarioIDUNIDADELOGICA: TIntegerField;
    qryGrupoUsuarioFLUSERADM_STR: TStringField;
    qryGrupoUsuarioNOME: TStringField;
    fduGrupoUsuario: TFDUpdateSQL;
    qrylstSimNaoADMID: TIntegerField;
    qrylstSimNaoADMNOME: TStringField;
    procedure qryGrupoUsuarioAfterScroll(DataSet: TDataSet);
    procedure qryUsuarioAfterInsert(DataSet: TDataSet);
    procedure qryGrupoUsuarioAfterInsert(DataSet: TDataSet);
    procedure qryGrupoUsuarioBeforeApplyUpdates(DataSet: TFDDataSet);
    procedure qryGrupoUsuarioAfterPost(DataSet: TDataSet);
    procedure qryGrupoUsuarioBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    _lInsert: Boolean;
  end;

var
  DMUsuarioOffice: TDMUsuarioOffice;

implementation
uses uDM;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDMUsuarioOffice.qryGrupoUsuarioAfterInsert(DataSet: TDataSet);
begin
  qryGrupoUsuarioIDUSUARIO.AsInteger := -1;
  qryGrupoUsuarioSTUSUARIO.AsInteger := 0;
  qryGrupoUsuarioFLUSERADM.AsInteger := 0;
  qryGrupoUsuarioIDPERMISSAOACESSO.AsInteger := 1;
end;

procedure TDMUsuarioOffice.qryGrupoUsuarioAfterPost(DataSet: TDataSet);
begin
  if qryMCM.Params.ParamByName('IDUNIDADELOGICA').AsInteger <> qryGrupoUsuarioIDUNIDADELOGICA.AsInteger then
  begin
    qryMCM.Close;
    qryMCM.Params.ParamByName('IDUNIDADELOGICA').AsInteger := qryGrupoUsuarioIDUNIDADELOGICA.AsInteger;
    qryMCM.Open;
  end;

  //qrylstGrupoUsuario.fil
end;

procedure TDMUsuarioOffice.qryGrupoUsuarioAfterScroll(DataSet: TDataSet);
begin
  qryMCM.Close;
  qryMCM.Params.ParamByName('IDUNIDADELOGICA').AsInteger := qryGrupoUsuarioIDUNIDADELOGICA.AsInteger;
  qryMCM.Open;
end;

procedure TDMUsuarioOffice.qryGrupoUsuarioBeforeApplyUpdates(
  DataSet: TFDDataSet);
begin
  begin
    try
      qryGrupoUsuario.DisableControls;
      qryMCM.DisableControls;

      qryGrupoUsuario.First;

      while not qryGrupoUsuario.Eof do
      begin
        if qryGrupoUsuarioIDUSUARIO.AsInteger <= 0 then
        begin
          qryGrupoUsuario.Edit;
          qryGrupoUsuarioIDUSUARIO.AsInteger := qryUsuarioIDUSUARIO.AsInteger;
          qryGrupoUsuario.Post;
        end;

        qryGrupoUsuario.Next;
      end;
    finally
      qryGrupoUsuario.EnableControls;
      qryMCM.EnableControls;
    end;
  end;
end;

procedure TDMUsuarioOffice.qryGrupoUsuarioBeforePost(DataSet: TDataSet);
begin
  if (DMUsuarioOffice.qryGrupoUsuario.State in [dsInsert]) then
  begin
    qryGrupoUsuarioIDGRUPOUSUARIO.AsInteger := qrylstGrupoUsuarioIDGRUPOUSUARIO.AsInteger;
    qryGrupoUsuarioDSGRUPO.AsString := qrylstGrupoUsuarioDSGRUPO.AsString;
    qryGrupoUsuarioFLUSERADM.AsInteger := qrylstSimNaoADMID.AsInteger;
    qryGrupoUsuarioSTUSUARIO.AsInteger := qrylsStatusUsuarioIDSTUSUARIO.AsInteger;
    qryGrupoUsuarioIDUNIDADELOGICA.AsInteger := qrylstGrupoUsuarioIDUNIDADELOGICA.AsInteger;
  end;
end;

procedure TDMUsuarioOffice.qryUsuarioAfterInsert(DataSet: TDataSet);
begin
  qryUsuarioSENHA.AsString := '050b1ded0ba590a3f053f9e0cf09b001d531970616ee43148e917563bdf0c8f2';
  qryUsuarioUPDATEPSW.AsInteger := 1;
end;

end.
