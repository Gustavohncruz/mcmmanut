unit Constantes;

interface

uses Messages, Graphics, IdGlobal, Classes;

type

  TChave = array[0..15] of byte;

  pConfigAcesso = ^TConfigAcesso;
  TConfigAcesso = record
    AppServerAddress: array[0..63] of byte;
    DBHostName: array[0..63] of byte;
    DBDataBase: array[0..63] of byte;
    DBUserName: array[0..63] of byte;
    DBPassword: array[0..63] of byte;
    PortaComDatabase: word;
    PortaComServerClient: word;
    PortaComServerEasyNetEVT: word;
    PortaComServerEasyNetCFG: word;
    ComServerAddress: array[0..63] of byte;
    PortaComServer: word;
    ComServerAppEVT: word;
    AutenticaEmail: Byte;
    PortaLogClient: Word;
    PortaLogServer: Word;
    Filler: array[0..46] of byte;
  end;


  {$ALIGN ON}
const
  ChaveCrypt: TChave = ($0F, $15, $71, $C9,
    $47, $D9, $E8, $59,
    $0C, $B7, $AD, $D6,
    $AF, $7F, $67, $98);

  ENCRYPT = 0;
  DECRYPT = 1;
  CONNECTIONSTRINGFIREDAC = 'Password=%s;User_Name=%s;Database=%s;SERVER=%s;DriverID=MSSQL';
  NomeArquivoConfig = 'easywatch.dat';
implementation

end.

