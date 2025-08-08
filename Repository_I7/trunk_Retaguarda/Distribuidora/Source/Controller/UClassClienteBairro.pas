unit UClassClienteBairro;

interface

uses UClassGlobal, UDMClienteGrupo, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.Classes;

Type
  TClienteBairro = Class
  Protected
    FCBairro: string;

  Published
    property CBairro : string read FCBairro write FCBairro;
  End;

  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  //procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  //procedure FinalizarCadastro(Botao, Acao: string);
  function RetornaQueryPesquisa : TFDQuery;
  procedure FecharQueryPesquisa;

  //Pesquisa
  //function RetornaDadosBairroCliente(pBairro: string): TClienteBairro;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa,
  UClassExportarCadastro, UDMClienteBairro;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMClienteBairro.fdqryTB_CLIENTE_BAIRRO.Close;
  DMClienteBairro.fdqryTB_CLIENTE_BAIRRO.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMClienteBairro.fdqryTB_CLIENTE_BAIRRO.ParamByName('cli_bairro').AsString   := pAbertura.pString01;
  DMClienteBairro.fdqryTB_CLIENTE_BAIRRO.Open;
end;

procedure AbrirQueryLista;
begin
  DMClienteBairro.fdqryLISTA_CLIENTE_BAIRRO.ParamByName('clib_bairro').AsInteger := TGlobal.GetInstance.EmpId;
  DMClienteBairro.fdqryLISTA_CLIENTE_BAIRRO.Open();
end;

procedure FecharQueryLista;
begin
  DMClienteBairro.fdqryLISTA_CLIENTE_BAIRRO.Close;
  if (DMClienteBairro.fdtrnsClienteBairro.Active) then
    DMClienteBairro.fdtrnsClienteBairro.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMClienteBairro.fdqryLISTA_CLIENTE_BAIRRO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMClienteBairro.fdqryLISTA_CLIENTE_BAIRRO);
  DMClienteBairro.fdqryLISTA_CLIENTE_BAIRRO.SQL.Clear;
  DMClienteBairro.fdqryLISTA_CLIENTE_BAIRRO.SQL.Add(SqlPadrao);
  DMClienteBairro.fdqryLISTA_CLIENTE_BAIRRO.SQL.Add(' where ( tb_cliente.cli_bairro = ' + IntToStr(TGlobal.GetInstance.EmpId) +' )');
  if (pValor <> EmptyStr) then
    DMClienteBairro.fdqryLISTA_CLIENTE_BAIRRO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMClienteBairro.fdqryLISTA_CLIENTE_BAIRRO.SQL.Add(' order by tb_cliente.cli_id desc ');
  DMClienteBairro.fdqryLISTA_CLIENTE_BAIRRO.Open();
end;

function RetornaQueryPesquisa : TFDQuery;
begin
  DMClienteBairro.fdqryPESQUISA_BAIRRO_CLIENTE.Close;
  DMClienteBairro.fdqryPESQUISA_BAIRRO_CLIENTE.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMClienteBairro.fdqryPESQUISA_BAIRRO_CLIENTE;
end;

procedure FecharQueryPesquisa;
begin
  DMClienteBairro.fdqryPESQUISA_BAIRRO_CLIENTE.Close;
end;



end.
