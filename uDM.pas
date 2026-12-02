unit uDM;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet, Datasnap.Provider, Datasnap.DBClient,
  FireDAC.Phys.ODBCBase, forms,Winapi.Windows, System.Variants,Vcl.Dialogs,
  FireDAC.Comp.UI;

type
  TDM = class(TDataModule)
    FDConnection: TFDConnection;
    qryMCM: TFDQuery;
    dsMCM: TDataSource;
    qryMCMIDMCM: TFDAutoIncField;
    qryMCMIDENDERECO: TIntegerField;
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
    qryMCMIDINSTALL: TIntegerField;
    qryMCMCAHTAVALIDITYMIN: TIntegerField;
    qryMCMUUIDMCM: TGuidField;
    FDPhysMSSQLDriverLink1: TFDPhysMSSQLDriverLink;
    qryModule: TFDQuery;
    dsModule: TDataSource;
    qryModuleIDMODULE: TFDAutoIncField;
    qryModuleIDMCM: TIntegerField;
    qryModuleNRORDER: TIntegerField;
    qryModuleDSMODULE: TStringField;
    qryModuleOBS: TStringField;
    qryModuleSNMODULE: TStringField;
    qryModuleIDTEMPLATEBOX: TIntegerField;
    qryModuleBRIDGEUID: TIntegerField;
    qryModuleBRIDGEADDR: TIntegerField;
    qryModuleSTMLMODULE: TIntegerField;
    qryUnidadeLogica: TFDQuery;
    dsUnidadeLogica: TDataSource;
    qryBox: TFDQuery;
    dsBox: TDataSource;
    qryUnidadeLogicaIDUNIDADELOGICA: TFDAutoIncField;
    qryUnidadeLogicaIDMODELONEGOCIO: TIntegerField;
    qryUnidadeLogicaDHATIVACAO: TSQLTimeStampField;
    qryUnidadeLogicaIDMODULE: TIntegerField;
    qryUnidadeLogicaDSUNIDADE: TStringField;
    qryUnidadeLogicaSTUNIDADELOGICA: TIntegerField;
    qryBoxIDBOX: TFDAutoIncField;
    qryBoxIDPARAMETRO: TIntegerField;
    qryBoxIDUNIDADELOGICA: TIntegerField;
    qryBoxIDTAMANHOBOX: TIntegerField;
    qryBoxSITUACAO: TIntegerField;
    qryBoxDHINSTALACAO: TSQLTimeStampField;
    qryBoxDHATIVACAO: TSQLTimeStampField;
    qryBoxDHDESINSTALACAO: TSQLTimeStampField;
    qryBoxLINHA: TIntegerField;
    qryBoxCOLUNA: TIntegerField;
    qryBoxNUMERO: TIntegerField;
    qryBoxDRIVERBOX: TIntegerField;
    qryBoxCHANNEL: TIntegerField;
    qryBoxIDTEMPLATEBOXDETAIL: TIntegerField;
    qryBoxTAG: TIntegerField;
    qryMCMComplemento: TFDQuery;
    qryMCMComplementoIDTIPOCOMPLEMENTO: TIntegerField;
    qryMCMComplementoIDMCM: TIntegerField;
    qryMCMComplementoORDEM: TIntegerField;
    qryMCMComplementoDSCOMPLEMENTO: TStringField;
    dsMCMComplemento: TDataSource;
    qryMCMEndereco: TFDQuery;
    dsMCMEndereco: TDataSource;
    qryGrupo: TFDQuery;
    dsGrupo: TDataSource;
    qryUsuario: TFDQuery;
    dsUsuario: TDataSource;
    qryModuleDSTEMPLATEBOX: TStringField;
    qryBoxPARAMETRO: TStringField;
    qryBoxTAMANHO: TStringField;
    qryBoxLARGURA: TFloatField;
    qryBoxALTURA: TFloatField;
    qryBoxPROFUNDIDADE: TFloatField;
    qryTemplate: TFDQuery;
    qryTemplateIDTEMPLATEBOXDETAIL: TFDAutoIncField;
    qryTemplateIDTEMPLATEBOX: TIntegerField;
    qryTemplateIDTAMANHOBOX: TIntegerField;
    qryTemplateORDEM: TIntegerField;
    qryTemplateLINHA: TIntegerField;
    qryTemplateCOLUNA: TIntegerField;
    qryTemplateIDPARAMETRO: TIntegerField;
    qryTemplateSLOT_INIC: TIntegerField;
    qryTemplateSLOT_FIM: TIntegerField;
    qryTemplateDTATUALIZACAO: TSQLTimeStampField;
    qryTemplateCHANNEL: TIntegerField;
    dsTemplate: TDataSource;
    qryEnderecoUsuario: TFDQuery;
    qryComplementoUsuario: TFDQuery;
    qryComplementoUsuarioIDCOMPLEMENTO: TFDAutoIncField;
    qryComplementoUsuarioIDENDERECO: TIntegerField;
    qryComplementoUsuarioIDTIPOCOMPLEMENTO: TIntegerField;
    qryComplementoUsuarioVLCOMPLEMENTO: TStringField;
    qryComplementoUsuarioUUIDCOMPLEMENTO: TGuidField;
    qryComplementoUsuarioDSCOMPLEMENTO: TStringField;
    qryOwner: TFDQuery;
    qryMCMEnderecoIDENDERECO: TFDAutoIncField;
    qryMCMEnderecoIDCIDADE: TIntegerField;
    qryMCMEnderecoLOGRADOURO: TStringField;
    qryMCMEnderecoNUMERO: TStringField;
    qryMCMEnderecoCOMPLEMENTO: TStringField;
    qryMCMEnderecoBAIRRO: TStringField;
    qryMCMEnderecoCEP: TStringField;
    qrylstTemplateBox: TFDQuery;
    qryTemplateBoxDetail: TFDQuery;
    dsTemplateBoxDetail: TDataSource;
    qryTemplateBoxDetailIDTEMPLATEBOXDETAIL: TFDAutoIncField;
    qryTemplateBoxDetailIDTEMPLATEBOX: TIntegerField;
    qryTemplateBoxDetailIDTAMANHOBOX: TIntegerField;
    qryTemplateBoxDetailORDEM: TIntegerField;
    qryTemplateBoxDetailLINHA: TIntegerField;
    qryTemplateBoxDetailCOLUNA: TIntegerField;
    qryTemplateBoxDetailIDPARAMETRO: TIntegerField;
    qryTemplateBoxDetailSLOT_INIC: TIntegerField;
    qryTemplateBoxDetailSLOT_FIM: TIntegerField;
    qryTemplateBoxDetailDTATUALIZACAO: TSQLTimeStampField;
    qryTemplateBoxDetailCHANNEL: TIntegerField;
    qryGrupoIDGRUPOUSUARIO: TFDAutoIncField;
    qryGrupoIDOWNER: TIntegerField;
    qryGrupoDSGRUPOUSUARIO: TStringField;
    qryGrupoIDUNIDADELOGICA: TIntegerField;
    qryAux: TFDQuery;
    qryOwnerIDOWNER: TFDAutoIncField;
    qryOwnerIDENDERECO: TIntegerField;
    qryOwnerRAZAOSOCIAL: TStringField;
    qryOwnerCNPJ: TStringField;
    qryOwnerTIPOPESSOA: TIntegerField;
    qryOwnerCHAVE: TStringField;
    dsOwner: TDataSource;
    qryOwnerEndereco: TFDQuery;
    dsOwnerEndereco: TDataSource;
    qryOwnerEnderecoIDENDERECO: TFDAutoIncField;
    qryOwnerEnderecoIDCIDADE: TIntegerField;
    qryOwnerEnderecoLOGRADOURO: TStringField;
    qryOwnerEnderecoNUMERO: TStringField;
    qryOwnerEnderecoCOMPLEMENTO: TStringField;
    qryOwnerEnderecoBAIRRO: TStringField;
    qryOwnerEnderecoCEP: TStringField;
    qrylstTipoComplemento: TFDQuery;
    qrylstTipoComplementoIDTIPOCOMPLEMENTO: TFDAutoIncField;
    qrylstTipoComplementoDSCOMPLEMENTO: TStringField;
    qrylstTipoComplementoUUIDTIPOCOMPLEMENTO: TGuidField;
    qryEndereco: TFDQuery;
    dsEndereco: TDataSource;
    qryEnderecoIDENDERECO: TFDAutoIncField;
    qryEnderecoIDCIDADE: TIntegerField;
    qryEnderecoLOGRADOURO: TStringField;
    qryEnderecoNUMERO: TStringField;
    qryEnderecoCOMPLEMENTO: TStringField;
    qryEnderecoBAIRRO: TStringField;
    qryEnderecoCEP: TStringField;
    qryNewUser: TFDQuery;
    qryNewUserIDUSUARIO: TFDAutoIncField;
    qryNewUserNMUSUARIO: TStringField;
    qryNewUserCPF: TStringField;
    qryNewUserTELEFONE: TStringField;
    qryNewUserEMAIL: TStringField;
    qryNewUserTOKEN: TStringField;
    qryNewUserOBS: TStringField;
    qryNewUserLOGIN: TStringField;
    qryNewUserSENHA: TStringField;
    qryNewUserSMSTOKEN: TStringField;
    qryNewUserSYSTEMOP: TStringField;
    qryNewUserVERSIONOP: TStringField;
    qryNewUserSTUSUARIO: TIntegerField;
    qryNewUserDTUPDATE: TSQLTimeStampField;
    qryNewUserGUID: TStringField;
    qryNewUserFLCADEIRANTE: TIntegerField;
    qryNewUserNICKNAME: TStringField;
    qryNewUserADDTOKEN: TStringField;
    qryNewUserDTTOKEN: TSQLTimeStampField;
    qryNewUserIDPARENTUSER: TIntegerField;
    qryNewUserFLRECEIVEINCOMMONBOXES: TIntegerField;
    qryNewUserIDPARENTMCM: TIntegerField;
    qryNewUserDTATIVACAO: TSQLTimeStampField;
    qryNewUserIDSTAPP: TIntegerField;
    qryNewUserUUIDUSUARIO: TGuidField;
    qryNewUserTOKENEMERGENCIAL: TStringField;
    qryNewUserAPPVERSION: TStringField;
    qryCidade: TFDQuery;
    qryCidadeIDCIDADE: TFDAutoIncField;
    qryCidadeIDFUSOHORARIO: TIntegerField;
    qryCidadeIDUF: TIntegerField;
    qryCidadeDSCIDADE: TStringField;
    qryCidadeCODCIDADE: TStringField;
    dsCidade: TDataSource;
    qryInstall: TFDQuery;
    dsInstall: TDataSource;
    qryInstallIDINSTALL: TFDAutoIncField;
    qryInstallIDSITE: TStringField;
    qryInstallDSINSTALL: TStringField;
    qryInstallIDINTEGRADOR: TIntegerField;
    qryInstallUUIDINSTALL: TGuidField;
    qryParametroOperacional: TFDQuery;
    qryRESTLogComm: TFDQuery;
    dsRestLogComm: TDataSource;
    qryEventos: TFDQuery;
    dsEventos: TDataSource;
    qrySystem: TFDQuery;
    dsSystem: TDataSource;
    qryLog: TFDQuery;
    dsLog: TDataSource;
    qryTransacao: TFDQuery;
    dsTransacao: TDataSource;
    qryLogTransacao: TFDQuery;
    dsLogTransacao: TDataSource;
    qryCredencial: TFDQuery;
    dsCredencial: TDataSource;
    qryParametro: TFDQuery;
    dsParametro: TDataSource;
    qryMCMParameter: TFDQuery;
    qryMCMParameterIDMCMPARAMETER: TFDAutoIncField;
    qryMCMParameterIDMCM: TIntegerField;
    qryMCMParameterCHAVE: TStringField;
    qryMCMParameterVALOR: TStringField;
    qryPesquisa: TFDQuery;
    dsPesquisa: TDataSource;
    qryPesquisaIDMCM: TFDAutoIncField;
    qryPesquisaDSMCM: TStringField;
    qryPesquisaUUIDMCM: TGuidField;
    qryPesquisaDSMODELOMCM: TStringField;
    qryPesquisaSTATUS: TStringField;
    qryPesquisaIDSITE: TStringField;
    qryPesquisaDSGRUPOUSUARIO: TStringField;
    qryPesquisaNMINTEGRADOR: TStringField;
    qryPesquisaLOGRADOURO: TStringField;
    qryPesquisaNUMERO: TStringField;
    qryPesquisaCOMPLEMENTO: TStringField;
    qryPesquisaBAIRRO: TStringField;
    qryPesquisaCEP: TStringField;
    qryPesquisaDSCIDADE: TStringField;
    qryPesquisaUF: TStringField;
    qryPesquisaQTD_USUARIOS: TIntegerField;
    qryPesquisaIDOWNER: TFDAutoIncField;
    qryPesquisaIDINSTALL: TFDAutoIncField;
    qrylstIntegrador: TFDQuery;
    qrylstIntegradorIDINTEGRADOR: TFDAutoIncField;
    qrylstIntegradorNMINTEGRADOR: TStringField;
    qrylstIntegradorTELEFONE: TStringField;
    qrylstIntegradorEMAIL: TStringField;
    qrylstIntegradorCONTATO: TStringField;
    qrylstIntegradorOBS: TStringField;
    qrylstIntegradorUUIDINTEGRADOR: TGuidField;
    qrylstIntegradorCREDENCIALADM: TIntegerField;
    qrylstSTMCM: TFDQuery;
    qrylstSTMCMIDSTMCM: TIntegerField;
    qrylstSTMCMNOME: TStringField;
    qryMCMIDTEMPLATEBOX: TIntegerField;
    qryMCMAPROVACAOAUTOMATICA: TIntegerField;
    qryMCMIDPARCEIRO: TIntegerField;
    qryMCMIDMODALIDADE: TIntegerField;
    qryMCMIDTIPOCONTRATO: TIntegerField;
    qryMCMIDTIPOPORTARIA: TIntegerField;
    qryMCMISUPGRADED: TIntegerField;
    qrylstParceiro: TFDQuery;
    qrylstModalidade: TFDQuery;
    qrylstTipoContrato: TFDQuery;
    qrylstTipoPortaria: TFDQuery;
    qrylstTipoPortariaIDTIPOPORTARIA: TFDAutoIncField;
    qrylstTipoPortariaDESCR: TStringField;
    qrylstTipoContratoIDTIPOCONTRATO: TFDAutoIncField;
    qrylstTipoContratoDESCR: TStringField;
    qrylstModalidadeIDMODALIDADE: TFDAutoIncField;
    qrylstModalidadeDESCR: TStringField;
    qrylstParceiroIDPARCEIRO: TFDAutoIncField;
    qrylstParceiroDESCR: TStringField;
    qryParametroOperacionalCHAVE: TStringField;
    qryParametroOperacionalIDMCM: TIntegerField;
    qryParametroOperacionalVALOR: TStringField;
    qryOwner_UnidadeLogica: TFDQuery;
    qryOwner_UnidadeLogicaIDUNIDADELOGICA: TIntegerField;
    qryOwner_UnidadeLogicaIDOWNER: TIntegerField;
    qryUsuarioIDUSUARIO: TFDAutoIncField;
    qryUsuarioNMUSUARIO: TStringField;
    qryUsuarioCPF: TStringField;
    qryUsuarioTELEFONE: TStringField;
    qryUsuarioEMAIL: TStringField;
    qryUsuarioTOKEN: TStringField;
    qryUsuarioOBS: TStringField;
    qryUsuarioLOGIN: TStringField;
    qryUsuarioSENHA: TStringField;
    qryUsuarioSMSTOKEN: TStringField;
    qryUsuarioSYSTEMOP: TStringField;
    qryUsuarioVERSIONOP: TStringField;
    qryUsuarioSTUSUARIO: TIntegerField;
    qryUsuarioDTUPDATE: TSQLTimeStampField;
    qryUsuarioGUID: TStringField;
    qryUsuarioFLCADEIRANTE: TIntegerField;
    qryUsuarioNICKNAME: TStringField;
    qryUsuarioADDTOKEN: TStringField;
    qryUsuarioDTTOKEN: TSQLTimeStampField;
    qryUsuarioIDPARENTUSER: TIntegerField;
    qryUsuarioFLRECEIVEINCOMMONBOXES: TIntegerField;
    qryUsuarioIDPARENTMCM: TIntegerField;
    qryUsuarioDTATIVACAO: TSQLTimeStampField;
    qryUsuarioIDSTAPP: TIntegerField;
    qryUsuarioUUIDUSUARIO: TGuidField;
    qryUsuarioTOKENEMERGENCIAL: TStringField;
    qryUsuarioAPPVERSION: TStringField;
    qryUsuarioNOTIFYWPP: TIntegerField;
    qryUsuarioUPDATEPSW: TIntegerField;
    qryUsuarioCOMPLEMENTO: TStringField;
    qryUsuarioSTATUSUSUARIO: TStringField;
    qryGrupoUsuario_Usuario: TFDQuery;
    qryGrupoUsuario_UsuarioIDGRUPOUSUARIO: TIntegerField;
    qryGrupoUsuario_UsuarioIDUSUARIO: TIntegerField;
    qryGrupoUsuario_UsuarioFLUSERADM: TIntegerField;
    qryGrupoUsuario_UsuarioIDPERFILUSUARIO: TIntegerField;
    qryGrupoUsuario_UsuarioSTUSUARIO: TIntegerField;
    qryGrupoUsuario_UsuarioUUIDUSUARIOMCM: TGuidField;
    qryGrupoUsuario_UsuarioIDTIPONOTIFICACAO: TIntegerField;
    qryPesquisaIDENDERECO: TFDAutoIncField;
    qrylstSimNao: TFDQuery;
    qrylstSimNaoID: TStringField;
    qrylstSimNaoNOME: TStringField;
    qryMCMENABLEOFFLINEPICKUP: TIntegerField;
    qryMCMETIQUETAMCM: TStringField;
    qrylstTemplateBoxIDTEMPLATEBOX: TFDAutoIncField;
    qrylstTemplateBoxDSTEMPLATEBOX: TStringField;
    qrylstTemplateBoxSKUTEMPLATEBOX: TStringField;
    qryOwnerComplemento: TFDQuery;
    qryOwnerComplementoIDTIPOCOMPLEMENTO: TIntegerField;
    qryOwnerComplementoIDOWNER: TIntegerField;
    qryOwnerComplementoORDEM: TIntegerField;
    qryOwnerComplementoDSCOMPLEMENTO: TStringField;
    qryComplementoUsuarioORDEM: TIntegerField;
    qryPesquisaIDENDERECO_OWNER: TFDAutoIncField;
    qryPesquisaIDGRUPOUSUARIO: TFDAutoIncField;
    qryEnderecoUsuarioMCM: TFDQuery;
    qryEnderecoUsuarioIDENDERECO: TFDAutoIncField;
    qryEnderecoUsuarioIDCIDADE: TIntegerField;
    qryEnderecoUsuarioLOGRADOURO: TStringField;
    qryEnderecoUsuarioNUMERO: TStringField;
    qryEnderecoUsuarioCOMPLEMENTO: TStringField;
    qryEnderecoUsuarioBAIRRO: TStringField;
    qryEnderecoUsuarioCEP: TStringField;
    qryEnderecoUsuarioMCMIDENDERECO: TIntegerField;
    qryEnderecoUsuarioMCMIDUSUARIO: TIntegerField;
    qryEnderecoUsuarioMCMIDMCM: TIntegerField;
    qryUsuarioIDENDERECO: TIntegerField;
    qryUsuarioGRUPO_STUSUARIO: TIntegerField;
    qryEnderecoUsuarioIDUSUARIO: TIntegerField;
    qryEnderecoUsuarioIDMCM: TIntegerField;
    qryComplementoUsuarioIDUSUARIO: TIntegerField;
    qryGrupoBackOffice: TFDQuery;
    qryGrupoBackOfficeIDGRUPOUSUARIO: TFDAutoIncField;
    qryGrupoBackOfficeIDPERMISSAOACESSO: TIntegerField;
    qryGrupoBackOfficeDSGRUPO: TStringField;
    qryGrupoBackOfficeIDUNIDADELOGICA: TIntegerField;
    qryParametroTipoEntrega: TFDQuery;
    qryParametroTipoEntregaVALOR: TStringField;
    qryParametroSirene: TFDQuery;
    qryParametroEntregador: TFDQuery;
    qrylsTipoEntrega: TFDQuery;
    qrylsTipoEntregaID: TIntegerField;
    qrylsTipoEntregaNOME: TStringField;
    qrylsSirene: TFDQuery;
    IntegerField1: TIntegerField;
    StringField3: TStringField;
    qrylsEntregador: TFDQuery;
    IntegerField2: TIntegerField;
    StringField4: TStringField;
    qryParametroEntregadorCHAVE: TStringField;
    qryParametroEntregadorIDMCM: TIntegerField;
    qryParametroEntregadorVALOR: TStringField;
    qryParametroSireneVALOR: TStringField;
    qryParametroSireneCHAVE: TStringField;
    qryParametroSireneIDMCM: TIntegerField;
    qryParametroTipoEntregaCHAVE: TStringField;
    qryParametroTipoEntregaIDMCM: TIntegerField;
    qryRelMCM: TFDQuery;
    qryRelMCMIDMCM: TFDAutoIncField;
    qryRelMCMSNMCM: TStringField;
    qryRelMCMDHINSTALACAO: TSQLTimeStampField;
    qryRelMCMDHATIVACAO: TSQLTimeStampField;
    qryRelMCMDSMCM: TStringField;
    qryRelMCMIP: TStringField;
    qryRelMCMSTMCM: TStringField;
    qryRelMCMUUIDMCM: TGuidField;
    qryRelMCMAPROVACAOAUTOMATICA: TStringField;
    qryRelMCMDSMODELOMCM: TStringField;
    qryRelMCMQTDBOX: TIntegerField;
    qryRelMCMDESCR: TStringField;
    qryRelBoxDefeito: TFDQuery;
    qryRelBoxDefeitoDSMCM: TStringField;
    qryRelBoxDefeitoIP: TStringField;
    qryRelBoxDefeitoTAG: TIntegerField;
    qryRelBoxDefeitoDSNOTIFCODEEXT: TStringField;
    qryRelBoxDefeitoBOTAO: TIntegerField;
    qryRelBoxDefeitoIDMCM: TFDAutoIncField;
    qryRelBoxDefeitoIDBOX: TFDAutoIncField;
    qryRelTransacao: TFDQuery;
    qryRelTransacaoIDTRANSACAO: TFDAutoIncField;
    qryRelTransacaoDHINICIO: TSQLTimeStampField;
    qryRelTransacaoDHFIM: TSQLTimeStampField;
    qryRelTransacaoSTATUS: TStringField;
    qryRelTransacaoIDMCM: TFDAutoIncField;
    qryRelTransacaoDSMCM: TStringField;
    qryRelTransacaoTAG: TIntegerField;
    qryRelTransacaoSIZE: TStringField;
    qryRelTransacaoNMUSUARIO: TStringField;
    qryRelCredencial: TFDQuery;
    qryRelCredencialIDTRANSACAO: TIntegerField;
    qryRelCredencialNMUSUARIO: TStringField;
    qryRelCredencialTELEFONE: TStringField;
    qryParametroQrCode: TFDQuery;
    qryParametroQrCodeIDMCM: TIntegerField;
    qryParametroQrCodeCHAVE: TStringField;
    qryParametroQrCodeVALOR: TStringField;
    qryRelLogTransacao: TFDQuery;
    qryRelLogTransacaoIDTRANSACAO: TIntegerField;
    qryRelLogTransacaoDHLOGTRANSACAO: TSQLTimeStampField;
    qryRelLogTransacaoSTATUS: TStringField;
    qryRelBoxDefeitoBOTAO2: TIntegerField;
    qryNotifMCM: TFDQuery;
    qryNotifMCMIDNOTIFMCM: TFDAutoIncField;
    qryNotifMCMDTCOMM: TSQLTimeStampField;
    qryNotifMCMDSNOTIFTAG: TStringField;
    qryNotifMCMDSNOTIFCODEEXT: TStringField;
    qryNotifMCMTAG: TIntegerField;
    qryRelMCMREDE: TStringField;
    qryRelMCMULTIMOKEEPALIVE: TSQLTimeStampField;
    qryNotifMCMOBJ: TStringField;
    qryMCMNotify: TFDQuery;
    FDEventAlerter1: TFDEventAlerter;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    qryMCMISBROKER_MODULOCKER: TIntegerField;
    qryMCMTECNOLOGIACOMUNICACAO: TIntegerField;
    qryMCMVERSAOTABLET: TStringField;
    qryMCMFLBLOCKCADEIRANTE: TIntegerField;
    procedure qryMCMAfterInsert(DataSet: TDataSet);
    procedure qryMCMEnderecoAfterInsert(DataSet: TDataSet);
    procedure qryEnderecoUsuarioAfterInsert(DataSet: TDataSet);
    procedure qryMCMReconcileError(DataSet: TFDDataSet; E: EFDException;
      UpdateKind: TFDDatSRowState; var Action: TFDDAptReconcileAction);
    procedure qryOwnerAfterInsert(DataSet: TDataSet);
    procedure qryOwnerBeforeApplyUpdates(DataSet: TFDDataSet);
    procedure qryMCMParameterBeforeApplyUpdates(DataSet: TFDDataSet);
    procedure qryModuleBeforeApplyUpdates(DataSet: TFDDataSet);
    procedure qryGrupoBeforeApplyUpdates(DataSet: TFDDataSet);
    procedure qryModuleAfterApplyUpdates(DataSet: TFDDataSet; AErrors: Integer);
    procedure qryOwnerComplementoAfterApplyUpdates(DataSet: TFDDataSet;
      AErrors: Integer);
    procedure qryOwnerEnderecoAfterApplyUpdates(DataSet: TFDDataSet;
      AErrors: Integer);
    procedure qryGrupoAfterInsert(DataSet: TDataSet);
    procedure qryOwnerComplementoAfterInsert(DataSet: TDataSet);
    procedure qryModuleAfterInsert(DataSet: TDataSet);
    procedure qryOwnerComplementoBeforeApplyUpdates(DataSet: TFDDataSet);
    procedure qryMCMComplementoAfterInsert(DataSet: TDataSet);
    procedure qryMCMComplementoBeforeApplyUpdates(DataSet: TFDDataSet);
    procedure qryBoxBeforeApplyUpdates(DataSet: TFDDataSet);
    procedure qryUnidadeLogicaAfterApplyUpdates(DataSet: TFDDataSet;
      AErrors: Integer);
    procedure qryGrupoAfterApplyUpdates(DataSet: TFDDataSet; AErrors: Integer);
    procedure qryEnderecoUsuarioAfterApplyUpdates(DataSet: TFDDataSet;
      AErrors: Integer);
    procedure qryUsuarioAfterInsert(DataSet: TDataSet);
    procedure qryGrupoBackOfficeBeforeApplyUpdates(DataSet: TFDDataSet);
    procedure qryParametroOperacionalBeforeApplyUpdates(DataSet: TFDDataSet);
    procedure dsUsuarioDataChange(Sender: TObject; Field: TField);
    procedure qryMCMBeforeApplyUpdates(DataSet: TFDDataSet);
    procedure qryMCMEnderecoAfterApplyUpdates(DataSet: TFDDataSet;
      AErrors: Integer);
    procedure FDConnectionAfterConnect(Sender: TObject);
    procedure FDEventAlerter1Alert(ASender: TFDCustomEventAlerter;
      const AEventName: string; const AArgument: Variant);
  private
    { Private declarations }
    FDEventAlerter2 : TFDEventAlerter;
    procedure CalcularSerial(lTablet: boolean; ID: Integer; var Serial:string; var Etiqueta: string );
    procedure DoAlert(ASender: TFDCustomEventAlerter; const AEventName: String; const AArgument: Variant);
    procedure DoTimeout(ASender: TObject);
  public
    { Public declarations }
    _lInsert, _lInsertModule ,_lUpdate : Boolean;
  end;

var
  DM: TDM;

implementation

uses System.Math;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDM.CalcularSerial(lTablet: boolean; ID: Integer; var Serial,
  Etiqueta: string);
var DateDefault: TDateTime;
  cCodigo:string;
  nModCond : Int64;
  n26Bits, n18Bits: string;
  nPotencia18,nPotencia30 : Int64;
  nTotal : Int64;
begin
  Serial := '';
  Etiqueta := '';
  DateDefault := StrToDateTime('01/01/2020 00:00');
  n26Bits := FormatFloat('00000000',( StrToDateTime( FormatDateTime('dd/mm/yyyy hh:nn', Now) ) - DateDefault ) * 24 * 60);

  if lTablet then
    cCodigo := '0A'
  else
    cCodigo := '0B'; //Hardware

  nModCond := (Ord( cCodigo[1]) - 48) * 256 + Ord(cCodigo[2]);

  n18Bits := FormatFloat('000000',ID);

  nPotencia18 := Trunc(Power(2,18));
  nPotencia30 := Trunc(Power(2,30));

  nTotal := (StrToInt64(n26Bits) * nPotencia30)+ (nModCond*nPotencia18)+ StrToInt64(n18Bits);
  Serial := IntToHex( nTotal, 14);//SNMCM
  Etiqueta := n26Bits + cCodigo  + n18Bits;
end;

procedure TDM.DoAlert(ASender: TFDCustomEventAlerter; const AEventName: String;
  const AArgument: Variant);
begin
  if CompareText(AEventName, 'MLMCM') = 0 then
   ShowMessage('DoAlert');
end;

procedure TDM.DoTimeout(ASender: TObject);
begin
  ShowMessage('DoTimeout');
end;

procedure TDM.dsUsuarioDataChange(Sender: TObject; Field: TField);
begin
  qryComplementoUsuario.DisableControls;
  qryComplementoUsuario.Filtered := False;
  qryComplementoUsuario.Filter := 'IDUSUARIO='+ IntToStr(qryUsuarioIDUSUARIO.AsInteger);
  qryComplementoUsuario.Filtered := True;
  qryComplementoUsuario.EnableControls;
end;

procedure TDM.FDConnectionAfterConnect(Sender: TObject);
begin
  (*FDEventAlerter2 := TFDEventAlerter.Create(nil);
  FDEventAlerter2.Connection := FDConnection;
  //FDEventAlerter2.Options.Kind := 'DBMS_ALERT';
  FDEventAlerter2.Names.Clear;
  FDEventAlerter2.Names.Add('QUEUE=serviceTargetQueue');
  FDEventAlerter2.Names.Add('QUEUE=serviceIntiatorQueue');
  FDEventAlerter2.Names.Add('serviceTargetQueue');
  FDEventAlerter2.Names.Add('serviceIntiatorQueue');
  FDEventAlerter2.Names.Add('SERVICE=ServiceTargetQueue');
  FDEventAlerter2.Names.Add('SERVICE=InitiatorService');
  FDEventAlerter2.Names.Add('SERVICE=TargetService');
  FDEventAlerter2.Names.Add('InitiatorService');
  FDEventAlerter2.Names.Add('TargetService');
  FDEventAlerter2.Names.Add('ServiceRequest');
  FDEventAlerter2.Names.Add('ServiceResponse');

  {FDEventAlerter2.Names.Add(//'CHANGE2=trae; '+
  'DECLARE @ResponseDialogHandle UNIQUEIDENTIFIER '+
  'DECLARE @checkmessagename NVARCHAR(256) '+
  'DECLARE @messagebody XML '+
  'DECLARE @responsemessage XML '+
  'BEGIN TRANSACTION ; '+
  'WAITFOR( '+
  'RECEIVE TOP(1)  '+
  '@ResponseDialogHandle = conversation_handle, '+
  '@checkmessagename = message_type_name, '+
  '@messagebody = CAST(message_body AS XML) '+
  'FROM ServiceTargetQueue),TIMEOUT 1000;');}
  FDEventAlerter2.Options.Synchronize := True;
  //FDEventAlerter2.Options.Timeout := 10000;
  FDEventAlerter2.OnAlert := DoAlert;
  FDEventAlerter2.OnTimeout := DoTimeout;
  FDEventAlerter2.Active := True;
  FDEventAlerter2.Register;*)
end;

procedure TDM.FDEventAlerter1Alert(ASender: TFDCustomEventAlerter;
  const AEventName: string; const AArgument: Variant);
begin
  ShowMessage(AEventName);
end;

procedure TDM.qryBoxBeforeApplyUpdates(DataSet: TFDDataSet);
var id: Integer;
begin
  if _lInsert or _lInsertModule then
  begin
    try
      qryUnidadeLogica.DisableControls;
      qryUnidadeLogica.First;

      qryBox.DisableControls;
      qryBox.First;
      id := DM.qryBoxIDUNIDADELOGICA.AsInteger;

      while not DM.qryBox.Eof do
      begin
        if id <> DM.qryBoxIDUNIDADELOGICA.AsInteger then
        begin
          qryUnidadeLogica.Next;
          id := DM.qryBoxIDUNIDADELOGICA.AsInteger;
        end;

        DM.qryBox.Edit;
        DM.qryBoxIDUNIDADELOGICA.AsInteger := DM.qryUnidadeLogicaIDUNIDADELOGICA.AsInteger;
        DM.qryBox.Post;

        DM.qryBox.Next;
      end;
    finally
      qryBox.EnableControls;
      qryUnidadeLogica.EnableControls;
    end;
  end;
end;

procedure TDM.qryEnderecoUsuarioAfterApplyUpdates(DataSet: TFDDataSet;
  AErrors: Integer);
begin
  if qryUsuario.RecordCount <> qryEnderecoUsuarioMCM.RecordCount then
  begin
    qryUsuario.First;

    while not qryUsuario.Eof do
    begin
      qryEnderecoUsuario.First;
      while not qryEnderecoUsuario.Eof do
      begin
        if not qryEnderecoUsuarioMCM.Locate('IDENDERECO;IDUSUARIO',VarArrayOf([qryEnderecoUsuarioIDENDERECO.AsInteger,qryUsuarioIDUSUARIO.AsInteger]),[]) then
        begin
          qryEnderecoUsuarioMCM.Insert;
          qryEnderecoUsuarioMCMIDENDERECO.AsInteger := qryEnderecoUsuarioIDENDERECO.AsInteger;
          qryEnderecoUsuarioMCMIDUSUARIO.AsInteger := qryUsuarioIDUSUARIO.AsInteger;
          qryEnderecoUsuarioMCMIDMCM.AsInteger := qryMCMIDMCM.AsInteger;
          qryEnderecoUsuarioMCM.Post;

          Break;
        end;

        qryEnderecoUsuario.Next;
      end;

      qryUsuario.Next;
    end;
  end;
end;

procedure TDM.qryEnderecoUsuarioAfterInsert(DataSet: TDataSet);
begin
  qryEnderecoUsuarioIDCIDADE.AsInteger := -1;
end;

procedure TDM.qryGrupoAfterApplyUpdates(DataSet: TFDDataSet; AErrors: Integer);
begin
  if _lInsert then
  begin
    qryUsuario.First;

    while not qryUsuario.Eof do
    begin
      qryGrupoUsuario_Usuario.Insert;
      qryGrupoUsuario_UsuarioIDGRUPOUSUARIO.AsInteger := qryGrupoIDGRUPOUSUARIO.AsInteger;
      qryGrupoUsuario_UsuarioIDUSUARIO.AsInteger := qryUsuarioIDUSUARIO.AsInteger;

      if qryUsuarioNMUSUARIO.AsString = '' then //Usuário automático
        qryGrupoUsuario_UsuarioFLUSERADM.AsString := '1'
      else
        qryGrupoUsuario_UsuarioFLUSERADM.AsInteger := 0;

      qryGrupoUsuario_UsuarioSTUSUARIO.AsInteger := 0;
      qryGrupoUsuario_Usuario.Post;

      qryUsuario.Next;
    end;
  end;
end;

procedure TDM.qryGrupoAfterInsert(DataSet: TDataSet);
begin
  qryGrupoDSGRUPOUSUARIO.AsString := qryMCMDSMCM.AsString;
  qryGrupoIDOWNER.AsInteger := -1;
  //qryGrupoIDUNIDADELOGICA.AsInteger := -1;
end;

procedure TDM.qryGrupoBackOfficeBeforeApplyUpdates(DataSet: TFDDataSet);
begin
  //if _lInsert then
  begin
    qryUnidadeLogica.First;//posiciono no primeiro

    qryGrupoBackOffice.Edit;
    qryGrupoBackOfficeDSGRUPO.AsString := qryMCMDSMCM.AsString;

    if qryUnidadeLogicaIDUNIDADELOGICA.AsInteger > 0 then
      qryGrupoBackOfficeIDUNIDADELOGICA.AsInteger := qryUnidadeLogicaIDUNIDADELOGICA.AsInteger;

    qryGrupoBackOffice.Post;
  end;
end;

procedure TDM.qryGrupoBeforeApplyUpdates(DataSet: TFDDataSet);
begin
  //if _lInsert then
  begin
    qryUnidadeLogica.First;//posiciono no primeiro

    qryGrupo.Edit;
    qryGrupoDSGRUPOUSUARIO.AsString := qryMCMDSMCM.AsString;
    qryGrupoIDOWNER.AsInteger := qryOwnerIDOWNER.AsInteger;

    if qryUnidadeLogicaIDUNIDADELOGICA.AsInteger >0  then
      qryGrupoIDUNIDADELOGICA.AsInteger := qryUnidadeLogicaIDUNIDADELOGICA.AsInteger;

    qryGrupo.Post;
  end;
end;

procedure TDM.qryMCMAfterInsert(DataSet: TDataSet);
begin
  qryMCMIDENDERECO.AsInteger := -1;
  qryMCMCAHTAVALIDITYMIN.AsInteger := 1440;
  qryMCMIDMODALIDADE.AsInteger := 1;
  qryMCMIDPARCEIRO.AsInteger := 1;
  qryMCMIDTIPOCONTRATO.AsInteger := 1;
  qryMCMIDTIPOPORTARIA.AsInteger := 1;
  qryMCMAPROVACAOAUTOMATICA.AsInteger := 1;
  qryMCMSTMCM.AsInteger := 0;
  qryMCMSNMCM.AsString := '-1';
  qryMCMCONNID.AsString := 'bc:dd:c2:d1:b8:ae';
end;

procedure TDM.qryMCMBeforeApplyUpdates(DataSet: TFDDataSet);
var cSerial, cEtiqueta: String;
begin
  if _lInsert then
  begin
    qryAux.Close;
    qryAux.SQL.Text := 'SELECT MAX(IDMCM)+1 IDMCM FROM MLMCM WITH(NOLOCK)';
    qryAux.Open;

    CalcularSerial( True,qryAux.FieldByName('IDMCM').AsInteger,cSerial,cEtiqueta);

    qryMCM.Edit;
    qryMCMIDINSTALL.AsInteger := qryInstallIDINSTALL.AsInteger;
    qryMCMIDENDERECO.AsInteger := qryMCMEnderecoIDENDERECO.AsInteger;
    qryMCMSNMCM.AsString := cSerial;
    qryMCMETIQUETAMCM.AsString := cEtiqueta;
    qryMCM.Post;
  end;

  begin
    if qryGrupo.IsEmpty then
    begin
      qryGrupo.Insert;
      qryGrupoDSGRUPOUSUARIO.AsString := qryMCMDSMCM.AsString;
      qryGrupo.Post;
    end;

    if qryGrupoBackOffice.IsEmpty then
    begin
      qryGrupoBackOffice.Insert;
      qryGrupoBackOfficeDSGRUPO.AsString := qryMCMDSMCM.AsString;
      qryGrupoBackOfficeIDPERMISSAOACESSO.AsInteger := 1;
      qryGrupoBackOffice.Post;
    end;
  end;
end;

procedure TDM.qryMCMComplementoAfterInsert(DataSet: TDataSet);
begin
  qryMCMComplementoIDMCM.AsInteger := qryMCMIDMCM.AsInteger;
end;

procedure TDM.qryMCMComplementoBeforeApplyUpdates(DataSet: TFDDataSet);
begin
  if _lInsert then
  begin
    qryMCMComplemento.First;
    while not qryMCMComplemento.Eof do
    begin
      qryMCMComplemento.Edit;
      qryMCMComplementoIDMCM.AsInteger := qryMCMIDMCM.AsInteger;
      qryMCMComplemento.Post;

      qryMCMComplemento.Next;
    end;
  end;
end;

procedure TDM.qryMCMEnderecoAfterApplyUpdates(DataSet: TFDDataSet;
  AErrors: Integer);
begin
  if _lInsert or _lUpdate then
  begin
    if not (dsOwnerEndereco.State in[dsInsert,dsEdit]) then
    begin
      if qryOwnerEndereco.RecordCount = 0 then
        qryOwnerEndereco.Insert
      else
        qryOwnerEndereco.Edit;
    end;

    qryOwnerEnderecoLOGRADOURO.AsString := qryMCMEnderecoLOGRADOURO.AsString;
    qryOwnerEnderecoNUMERO.AsString := qryMCMEnderecoNUMERO.AsString;
    qryOwnerEnderecoBAIRRO.AsString := qryMCMEnderecoBAIRRO.AsString;
    qryOwnerEnderecoIDCIDADE.AsInteger := qryMCMEnderecoIDCIDADE.AsInteger;
    qryOwnerEnderecoCEP.AsString := qryMCMEnderecoCEP.AsString;
    qryOwnerEndereco.Post;
  end;
end;

procedure TDM.qryMCMEnderecoAfterInsert(DataSet: TDataSet);
begin
  qryMCMEnderecoIDCIDADE.AsInteger := -1;
end;

procedure TDM.qryMCMParameterBeforeApplyUpdates(DataSet: TFDDataSet);
begin
  if _lInsert then
  begin
    qryMCMParameter.First;
    while not qryMCMParameter.Eof do
    begin
      qryMCMParameter.Edit;
      qryMCMParameterIDMCM.AsInteger := qryMCMIDMCM.AsInteger;
      qryMCMParameter.Post;

      qryMCMParameter.Next;
    end;
  end;
end;

procedure TDM.qryMCMReconcileError(DataSet: TFDDataSet; E: EFDException;
  UpdateKind: TFDDatSRowState; var Action: TFDDAptReconcileAction);
  var msg:string;
begin
  if (UpdateKind = rsInserted) and (E is EFDDBEngineException) then // (EFDDBEngineException(E).Kind = ekUKViolated) then
  begin
    msg := (E.Message);
    //DataSet.FieldByName('IDMCM').AsInteger := GetNextFreeID;
    Action := TFDDAptReconcileAction(raCancel);

    Application.MessageBox(PChar(msg), 'Erro', MB_OK + MB_OK);
  end;
end;

procedure TDM.qryModuleAfterApplyUpdates(DataSet: TFDDataSet; AErrors: Integer);
begin
  if _lInsert or _lInsertModule then
  begin
    try
      qryModule.DisableControls;
      qryModule.First;
      while not qryModule.Eof do
      begin
        qryUnidadeLogica.Insert;
        qryUnidadeLogicaDSUNIDADE.AsString := qryMCMDSMCM.AsString;
        qryUnidadeLogicaIDMODELONEGOCIO.AsInteger := 1;
        qryUnidadeLogicaSTUNIDADELOGICA.AsInteger := 0;
        qryUnidadeLogicaIDMODULE.AsInteger := qryModuleIDMODULE.AsInteger;
        qryUnidadeLogica.Post;

        qryModule.Next;
      end;
    finally
      qryModule.EnableControls;
    end;
  end;
end;

procedure TDM.qryModuleAfterInsert(DataSet: TDataSet);
begin
  qryModuleIDMCM.AsInteger := qryMCMIDMCM.AsInteger;
end;

procedure TDM.qryModuleBeforeApplyUpdates(DataSet: TFDDataSet);
var i: Integer;
begin
  if _lInsert or _lInsertModule then
  begin
    try
      qryModule.DisableControls;
      qryModule.First;

      qryAux.Close;
      qryAux.SQL.Text :=
       ' SELECT MAX(SNMODULE) SNMODULE '+
       ' FROM MLMODULE WITH(NOLOCK)';
      qryAux.Open;

      i := 1;
      while not qryModule.Eof do
      begin
        qryModule.Edit;
        qryModuleIDMCM.AsInteger := qryMCMIDMCM.AsInteger;
        //qryModuleNRORDER.AsInteger := 1;
        //qryModuleBRIDGEADDR.AsInteger := qryModule.RecNo;
        qryModuleSNMODULE.AsString := IntToStr(qryAux.FieldByName('SNMODULE').AsInteger + i);
        qryModule.Post;

        qryModule.Next;
        i := i +1;
      end;
    finally
      qryModule.EnableControls;
    end;
  end;
end;

procedure TDM.qryOwnerAfterInsert(DataSet: TDataSet);
begin
  qryOwnerIDENDERECO.AsInteger := -1;
end;

procedure TDM.qryOwnerBeforeApplyUpdates(DataSet: TFDDataSet);
begin
  if _lInsert then
  begin
    qryOwner.Edit;
    qryOwnerIDENDERECO.AsInteger := qryOwnerEnderecoIDENDERECO.AsInteger;
    qryOwner.Post;
  end;
end;

procedure TDM.qryOwnerComplementoAfterApplyUpdates(DataSet: TFDDataSet;
  AErrors: Integer);
begin
  {if _lInsert or _lUpdate then
  begin

    qryOwnerComplemento.First;

    while not qryOwnerComplemento.Eof do
    begin
      if qryMCMComplemento.Locate('ORDEM',qryOwnerComplementoORDEM.AsInteger,[]) then
      begin
        qryMCMComplemento.Edit;
        qryMCMComplementoIDTIPOCOMPLEMENTO.AsInteger := qryOwnerComplementoIDTIPOCOMPLEMENTO.AsInteger;
        qryMCMComplemento.Post;
      end
      else
      begin
        qryMCMComplemento.Insert;
        qryMCMComplementoIDMCM.AsInteger := qryMCMIDMCM.AsInteger;
        qryMCMComplementoORDEM.AsInteger := qryOwnerComplementoORDEM.AsInteger;
        qryMCMComplementoIDTIPOCOMPLEMENTO.AsInteger := qryOwnerComplementoIDTIPOCOMPLEMENTO.AsInteger;
        qryMCMComplemento.Post;
      end;

      qryOwnerComplemento.Next;
    end;

    if qryOwnerComplemento.RecordCount <> qryMCMComplemento.RecordCount then
    begin
      qryMCMComplemento.First;

      while not qryMCMComplemento.Eof do
      begin
        if not qryOwnerComplemento.Locate('ORDEM',qryMCMComplementoORDEM.AsInteger,[]) then
          qryMCMComplemento.Delete;

        qryMCMComplemento.Next;
      end;
    end;
  end;}
end;

procedure TDM.qryOwnerComplementoAfterInsert(DataSet: TDataSet);
begin
  qryOwnerComplementoIDOWNER.AsInteger := qryOwnerIDOWNER.AsInteger;
end;

procedure TDM.qryOwnerComplementoBeforeApplyUpdates(DataSet: TFDDataSet);
begin
  if _lInsert then
  begin
    qryOwnerComplemento.First;

    while not qryOwnerComplemento.Eof do
    begin
      qryOwnerComplemento.Edit;
      qryOwnerComplementoIDOWNER.AsInteger := qryOwnerIDOWNER.AsInteger;
      qryOwnerComplemento.Post;
      qryOwnerComplemento.Next;
    end;
  end;
end;

procedure TDM.qryOwnerEnderecoAfterApplyUpdates(DataSet: TFDDataSet;
  AErrors: Integer);
begin
  {if _lInsert or _lUpdate then
  begin
    if not (dsMCMEndereco.State in[dsInsert,dsEdit]) then
    begin
      if qryMCMEndereco.RecordCount = 0 then
        qryMCMEndereco.Insert
      else
        qryMCMEndereco.Edit;
    end;

    qryMCMEnderecoLOGRADOURO.AsString := qryOwnerEnderecoLOGRADOURO.AsString;
    qryMCMEnderecoNUMERO.AsString := qryOwnerEnderecoNUMERO.AsString;
    qryMCMEnderecoBAIRRO.AsString := qryOwnerEnderecoBAIRRO.AsString;
    qryMCMEnderecoIDCIDADE.AsInteger := qryOwnerEnderecoIDCIDADE.AsInteger;
    qryMCMEnderecoCEP.AsString := qryOwnerEnderecoCEP.AsString;
    qryMCMEndereco.Post;
  end;}
end;

procedure TDM.qryParametroOperacionalBeforeApplyUpdates(DataSet: TFDDataSet);
begin
  if _lInsert then
  begin
    qryParametroOperacional.First;

    while  not qryParametroOperacional.Eof do
    begin
      qryParametroOperacional.Edit;
      qryParametroOperacionalIDMCM.AsInteger := qryMCMIDMCM.AsInteger;
      qryParametroOperacional.Post;
      qryParametroOperacional.Next;
    end;
  end;
end;

procedure TDM.qryUnidadeLogicaAfterApplyUpdates(DataSet: TFDDataSet;
  AErrors: Integer);
begin
  try
    qryUnidadeLogica.DisableControls;
    qryUnidadeLogica.First;

    while not qryUnidadeLogica.Eof do
    begin
      DM.qryBox.First;
      while not DM.qryBox.Eof do
      begin
        if qryBoxIDUNIDADELOGICA.AsInteger = qryUnidadeLogica.RecNo then
        begin
          qryBox.Edit;
          DM.qryBoxIDUNIDADELOGICA.AsInteger := qryUnidadeLogicaIDUNIDADELOGICA.AsInteger;
          qryBox.Post;
        end;
        DM.qryBox.Next;
      end;

      if not qryOwner_UnidadeLogica.Locate('IDOWNER;IDUNIDADELOGICA',VarArrayOf([qryOwnerIDOWNER.AsInteger,qryUnidadeLogicaIDUNIDADELOGICA.AsInteger]),[]) then
      begin
        qryOwner_UnidadeLogica.Insert;
        qryOwner_UnidadeLogicaIDOWNER.AsInteger := qryOwnerIDOWNER.AsInteger;
        qryOwner_UnidadeLogicaIDUNIDADELOGICA.AsInteger := qryUnidadeLogicaIDUNIDADELOGICA.AsInteger;
        qryOwner_UnidadeLogica.Post;
      end;

      qryUnidadeLogica.Next;
    end;

    if qryOwner_UnidadeLogica.RecordCount <> qryUnidadeLogica.RecordCount then
    begin
      qryOwner_UnidadeLogica.First;

      while not qryOwner_UnidadeLogica.Eof do
      begin
        if not qryUnidadeLogica.Locate('IDUNIDADELOGICA',qryOwner_UnidadeLogicaIDUNIDADELOGICA.AsInteger,[]) then
          qryOwner_UnidadeLogica.Delete;

        qryOwner_UnidadeLogica.Next;
      end;
    end;
  finally
    qryUnidadeLogica.EnableControls;
  end;
end;

procedure TDM.qryUsuarioAfterInsert(DataSet: TDataSet);
begin
  qryEnderecoUsuario.Insert;
  qryEnderecoUsuarioLOGRADOURO.AsString := qryMCMEnderecoLOGRADOURO.AsString;
  qryEnderecoUsuarioNUMERO.AsString := qryMCMEnderecoNUMERO.AsString;
  qryEnderecoUsuarioBAIRRO.AsString := qryMCMEnderecoBAIRRO.AsString;
  qryEnderecoUsuarioIDCIDADE.AsInteger := qryMCMEnderecoIDCIDADE.AsInteger;
  qryEnderecoUsuarioCEP.AsString := qryMCMEnderecoCEP.AsString;
  qryEnderecoUsuario.Post;

  qryMCMComplemento.First;

  while not qryMCMComplemento.Eof do
  begin
    qryComplementoUsuario.Insert;
    qryComplementoUsuarioORDEM.AsInteger := qryMCMComplementoORDEM.AsInteger;
    qryComplementoUsuarioIDTIPOCOMPLEMENTO.AsInteger := qryMCMComplementoIDTIPOCOMPLEMENTO.AsInteger;
    qryComplementoUsuario.Post;

    qryMCMComplemento.Next;
  end;
end;

end.
