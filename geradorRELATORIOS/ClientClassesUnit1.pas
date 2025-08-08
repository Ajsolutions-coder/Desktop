//
// Created by the DataSnap proxy generator.
// 25/03/2020 19:42:51
// 

unit ClientClassesUnit1;

interface

uses MidasLib,
  Midas, System.JSON, Datasnap.DSProxyRest, Datasnap.DSClientRest, Data.DBXCommon, Data.DBXClient, Data.DBXDataSnap, Data.DBXJSON, Datasnap.DSProxy, System.Classes, System.SysUtils, Data.DB, Data.SqlExpr, Data.DBXDBReaders, Data.DBXCDSReaders, Data.DBXJSONReflect;

type
  TFuncoesClient = class(TDSAdminRestClient)
  private
    FEchoStringCommand: TDSRestCommand;
    FReverseStringCommand: TDSRestCommand;
    FwaPedidoEntregaCommand: TDSRestCommand;
    FwaOSCommand: TDSRestCommand;
    FwaMensagemCommand: TDSRestCommand;
    FwaArquivoCommand: TDSRestCommand;

  public
    constructor Create(ARestConnection: TDSRestConnection); overload;
    constructor Create(ARestConnection: TDSRestConnection; AInstanceOwner: Boolean); overload;
    destructor Destroy; override;
    function EchoString(Value: string; const ARequestFilter: string = ''): string;
    function ReverseString(Value: string; const ARequestFilter: string = ''): string;
    function waPedidoEntrega(PedidoVenda: Integer; idpessoa: Integer; empresa: Integer; situacao: string; const ARequestFilter: string = ''): string;
    function waOS(os: Integer; idpessoa: Integer; empresa: Integer; const ARequestFilter: string = ''): string;
    function waMensagem(texto: string; celular: string; empresa: Integer; const ARequestFilter: string = ''): string;
    function waArquivo(texto, celular: string; empresa: Integer; Arquivo: String; const ARequestFilter: string): string;
  end;

const
  TFuncoes_EchoString: array [0..1] of TDSRestParameterMetaData =
  (
    (Name: 'Value'; Direction: 1; DBXType: 26; TypeName: 'string'),
    (Name: ''; Direction: 4; DBXType: 26; TypeName: 'string')
  );

  TFuncoes_ReverseString: array [0..1] of TDSRestParameterMetaData =
  (
    (Name: 'Value'; Direction: 1; DBXType: 26; TypeName: 'string'),
    (Name: ''; Direction: 4; DBXType: 26; TypeName: 'string')
  );

  TFuncoes_waPedidoEntrega: array [0..4] of TDSRestParameterMetaData =
  (
    (Name: 'PedidoVenda'; Direction: 1; DBXType: 6; TypeName: 'Integer'),
    (Name: 'idpessoa'; Direction: 1; DBXType: 6; TypeName: 'Integer'),
    (Name: 'empresa'; Direction: 1; DBXType: 6; TypeName: 'Integer'),
    (Name: 'situacao'; Direction: 1; DBXType: 26; TypeName: 'string'),
    (Name: ''; Direction: 4; DBXType: 26; TypeName: 'string')
  );

  TFuncoes_waOS: array [0..3] of TDSRestParameterMetaData =
  (
    (Name: 'os'; Direction: 1; DBXType: 6; TypeName: 'Integer'),
    (Name: 'idpessoa'; Direction: 1; DBXType: 6; TypeName: 'Integer'),
    (Name: 'empresa'; Direction: 1; DBXType: 6; TypeName: 'Integer'),
    (Name: ''; Direction: 4; DBXType: 26; TypeName: 'string')
  );

  TFuncoes_waMensagem: array [0..3] of TDSRestParameterMetaData =
  (
    (Name: 'texto'; Direction: 1; DBXType: 26; TypeName: 'string'),
    (Name: 'celular'; Direction: 1; DBXType: 26; TypeName: 'string'),
    (Name: 'empresa'; Direction: 1; DBXType: 6; TypeName: 'Integer'),
    (Name: ''; Direction: 4; DBXType: 26; TypeName: 'string')
  );
  TFuncoes_waArquivo: array [0..4] of TDSRestParameterMetaData =
  (
    (Name: 'texto'; Direction: 1; DBXType: 26; TypeName: 'string'),
    (Name: 'celular'; Direction: 1; DBXType: 26; TypeName: 'string'),
    (Name: 'empresa'; Direction: 1; DBXType: 6; TypeName: 'Integer'),
    (Name: 'arquivo'; Direction: 1; DBXType: 26; TypeName: 'string'),
    (Name: ''; Direction: 4; DBXType: 26; TypeName: 'string')
  );

implementation

function TFuncoesClient.EchoString(Value: string; const ARequestFilter: string): string;
begin
  if FEchoStringCommand = nil then
  begin
    FEchoStringCommand := FConnection.CreateCommand;
    FEchoStringCommand.RequestType := 'GET';
    FEchoStringCommand.Text := 'TFuncoes.EchoString';
    FEchoStringCommand.Prepare(TFuncoes_EchoString);
  end;
  FEchoStringCommand.Parameters[0].Value.SetWideString(Value);
  FEchoStringCommand.Execute(ARequestFilter);
  Result := FEchoStringCommand.Parameters[1].Value.GetWideString;
end;

function TFuncoesClient.ReverseString(Value: string; const ARequestFilter: string): string;
begin
  if FReverseStringCommand = nil then
  begin
    FReverseStringCommand := FConnection.CreateCommand;
    FReverseStringCommand.RequestType := 'GET';
    FReverseStringCommand.Text := 'TFuncoes.ReverseString';
    FReverseStringCommand.Prepare(TFuncoes_ReverseString);
  end;
  FReverseStringCommand.Parameters[0].Value.SetWideString(Value);
  FReverseStringCommand.Execute(ARequestFilter);
  Result := FReverseStringCommand.Parameters[1].Value.GetWideString;
end;

function TFuncoesClient.waPedidoEntrega(PedidoVenda: Integer; idpessoa: Integer; empresa: Integer; situacao: string; const ARequestFilter: string): string;
begin
  if FwaPedidoEntregaCommand = nil then
  begin
    FwaPedidoEntregaCommand := FConnection.CreateCommand;
    FwaPedidoEntregaCommand.RequestType := 'GET';
    FwaPedidoEntregaCommand.Text := 'TFuncoes.waPedidoEntrega';
    FwaPedidoEntregaCommand.Prepare(TFuncoes_waPedidoEntrega);
  end;
  FwaPedidoEntregaCommand.Parameters[0].Value.SetInt32(PedidoVenda);
  FwaPedidoEntregaCommand.Parameters[1].Value.SetInt32(idpessoa);
  FwaPedidoEntregaCommand.Parameters[2].Value.SetInt32(empresa);
  FwaPedidoEntregaCommand.Parameters[3].Value.SetWideString(situacao);
  FwaPedidoEntregaCommand.Execute(ARequestFilter);
  Result := FwaPedidoEntregaCommand.Parameters[4].Value.GetWideString;
end;

function TFuncoesClient.waOS(os: Integer; idpessoa: Integer; empresa: Integer; const ARequestFilter: string): string;
begin
  if FwaOSCommand = nil then
  begin
    FwaOSCommand := FConnection.CreateCommand;
    FwaOSCommand.RequestType := 'GET';
    FwaOSCommand.Text := 'TFuncoes.waOS';
    FwaOSCommand.Prepare(TFuncoes_waOS);
  end;
  FwaOSCommand.Parameters[0].Value.SetInt32(os);
  FwaOSCommand.Parameters[1].Value.SetInt32(idpessoa);
  FwaOSCommand.Parameters[2].Value.SetInt32(empresa);
  FwaOSCommand.Execute(ARequestFilter);
  Result := FwaOSCommand.Parameters[3].Value.GetWideString;
end;

function TFuncoesClient.waMensagem(texto: string; celular: string; empresa: Integer; const ARequestFilter: string): string;
begin
  if FwaMensagemCommand = nil then
  begin
    FwaMensagemCommand := FConnection.CreateCommand;
    FwaMensagemCommand.RequestType := 'GET';
    FwaMensagemCommand.Text := 'TFuncoes.waMensagem';
    FwaMensagemCommand.Prepare(TFuncoes_waMensagem);
  end;
  FwaMensagemCommand.Parameters[0].Value.SetWideString(texto);
  FwaMensagemCommand.Parameters[1].Value.SetWideString(celular);
  FwaMensagemCommand.Parameters[2].Value.SetInt32(empresa);
  FwaMensagemCommand.Execute(ARequestFilter);
  Result := FwaMensagemCommand.Parameters[3].Value.GetWideString;
end;

function TFuncoesClient.waArquivo(texto: string; celular: string; empresa: Integer; Arquivo: String; const ARequestFilter: string): string;
begin
  if FwaArquivoCommand = nil then
  begin
    FwaArquivoCommand := FConnection.CreateCommand;
    FwaArquivoCommand.RequestType := 'GET';
    FwaArquivoCommand.Text := 'TFuncoes.waArquivo';
    FwaArquivoCommand.Prepare(TFuncoes_waArquivo);
  end;
  FwaArquivoCommand.Parameters[0].Value.SetWideString(texto);
  FwaArquivoCommand.Parameters[1].Value.SetWideString(celular);
  FwaArquivoCommand.Parameters[2].Value.SetInt32(empresa);
  FwaArquivoCommand.Parameters[3].Value.SetWideString(Arquivo);
  FwaArquivoCommand.Execute(ARequestFilter);
  Result := FwaArquivoCommand.Parameters[4].Value.GetWideString;
end;


constructor TFuncoesClient.Create(ARestConnection: TDSRestConnection);
begin
  inherited Create(ARestConnection);
end;

constructor TFuncoesClient.Create(ARestConnection: TDSRestConnection; AInstanceOwner: Boolean);
begin
  inherited Create(ARestConnection, AInstanceOwner);
end;

destructor TFuncoesClient.Destroy;
begin
  FEchoStringCommand.DisposeOf;
  FReverseStringCommand.DisposeOf;
  FwaPedidoEntregaCommand.DisposeOf;
  FwaOSCommand.DisposeOf;
  FwaMensagemCommand.DisposeOf;
  inherited;
end;

end.
