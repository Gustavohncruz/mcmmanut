program MCMManager;

uses
  Vcl.Forms,
  ufrmModulocker in 'ufrmModulocker.pas' {frmModulocker},
  uDM in 'uDM.pas' {DM: TDataModule},
  uMCMCad in 'uMCMCad.pas' {frmCadModulocker},
  uFrmModule in 'uFrmModule.pas' {frmModule},
  uFrmBussinessModel in 'uFrmBussinessModel.pas' {frmBussinessModel},
  uFrmLog in 'uFrmLog.pas' {frmLog},
  ufrmMessage in 'ufrmMessage.pas' {frmMessage},
  util in 'util.pas',
  Constantes in 'Constantes.pas',
  ufrmMain in 'ufrmMain.pas' {frmMain},
  ufrmCadPadrao in 'ufrmCadPadrao.pas' {frmCadPadrao},
  ufrmUsuario in 'ufrmUsuario.pas' {frmUsuario},
  uDMUsuario in 'uDMUsuario.pas' {DMUsuario: TDataModule},
  ufrmUsuarioFrontend in 'ufrmUsuarioFrontend.pas' {frmUsuarioFrontend},
  uDMUsuarioOffice in 'uDMUsuarioOffice.pas' {DMUsuarioOffice: TDataModule},
  ufrmImportaUsuario in 'ufrmImportaUsuario.pas' {frmImportarUsuario},
  uFrmRelModulocker in 'uFrmRelModulocker.pas' {frmRelModulocker},
  Funcoes_64 in 'Funcoes_64.pas',
  ExcelExport in 'ExcelExport.pas',
  uFrmRelBoxDefeito in 'uFrmRelBoxDefeito.pas' {frmRelBoxDefeito},
  uFrmRelTransacao in 'uFrmRelTransacao.pas' {frmRelTransacao};

{$R *.res}


begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TDMUsuario, DMUsuario);
  Application.CreateForm(TDMUsuarioOffice, DMUsuarioOffice);
  Application.CreateForm(TfrmMain, frmMain);
  Application.Run;
end.
