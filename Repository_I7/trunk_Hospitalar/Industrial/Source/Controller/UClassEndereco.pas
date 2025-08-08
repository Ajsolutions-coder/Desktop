unit UClassEndereco;

interface

uses UClassGlobal, UDMEndereco, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassCidade, System.Classes, Controls,
  UClassAuditoria;

type
  TEndereco = Class
  Protected
    FEndEmpresa     : Integer;
    FEndId          : Integer;
    FEndEndereco    : string;
    FEndNumero      : string;
    FEndComplemento : string;
    FEndBairro      : string;
    FEndCidade      : TCidade;
    FEndCep         : string;
    FEndCNPJ        : string;
  Published
    property EndEmpresa     : integer  read FEndEmpresa      write FEndEmpresa;
    property EndId          : integer  read FEndId           write FEndId;
    property EndEndereco    : string   read FEndEndereco     write FEndEndereco;
    property EndNumero      : string   read FEndNumero       write FEndNumero;
    property EndComplemento : string   read FEndComplemento  write FEndComplemento;
    property EndBairro      : string   read FEndBairro       write FEndBairro;
    property EndCidade      : TCidade  read FEndCidade       write FEndCidade;
    property EndCep         : string   read FEndCep          write FEndCep;
    property EndCNPJ        : string   read FEndCNPJ          write FEndCNPJ;
  End;

  procedure AbrirQuery(pAbertura: TParametro);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  function RetornarDadosEndereco(pEndereco: Integer): TEndereco;
  function RetornarQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa();

  var
    QryAnterior, QryNovo: TFDQuery;
    vAcaoConf: string;

implementation

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassCidade.AbrirQueryLista;

  DMEndereco.fdqryTB_ENDERECO.Close;
  DMEndereco.fdqryTB_ENDERECO.ParamByName('end_id').AsInteger := pAbertura.pInteger01;
  DMEndereco.fdqryTB_ENDERECO.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMEndereco.fdtrnsEndereco.StartTransaction;
  DMEndereco.fdqryTB_ENDERECO.Close;

  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMEndereco.fdqryTB_ENDERECO.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMEndereco.fdqryTB_ENDERECOEND_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMEndereco.fdqryTB_ENDERECOEND_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_ENDERECO', False);
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMEndereco.fdtrnsEndereco;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMEndereco.fdqryTB_ENDERECO.SQL.Text;
    QryAnterior.ParamByName('end_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMEndereco.fdqryTB_ENDERECO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vEndID, vEndNome: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DMEndereco.fdqryTB_ENDERECOEND_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vEndID := DMEndereco.fdqryTB_ENDERECOEND_ID.AsString;
    vEndNome := DMEndereco.fdqryTB_ENDERECOEND_ENDERECO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMEndereco.fdqryTB_ENDERECO.State in [dsEdit, dsInsert]) then
        DMEndereco.fdqryTB_ENDERECO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMEndereco.fdqryTB_ENDERECO.Delete;
    end;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMEndereco.fdqryTB_ENDERECO;
      UClassAuditoria.AuditarQuery('TB_ENDERECO', 'ENDERECO', vEndID, vEndNome, Acao, getNow, QryAnterior, QryNovo, DMEndereco.fdtrnsEndereco, TGlobal.GetInstance.UsuId);
    end;

    // Comitar
    if (DMEndereco.fdtrnsEndereco.Active) then
      DMEndereco.fdtrnsEndereco.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMEndereco.fdqryTB_ENDERECO.State in [dsEdit]) then
      DMEndereco.fdqryTB_ENDERECO.Cancel;
  end;
  UClassCidade.FecharQueryLista;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;

  UClassCidade.FecharQueryLista;
end;

function RetornarDadosEndereco(pEndereco: Integer): TEndereco;
var
  Query: TFDQuery;
  vEnd: TEndereco;
begin
  vEnd := TEndereco.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEndereco.fdtrnsEndereco;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                   ');
    Query.SQL.Add('    tb_endereco.end_id,                  ');
    Query.SQL.Add('    tb_endereco.end_empresa,             ');
    Query.SQL.Add('    tb_endereco.end_cnpj,                ');
    Query.SQL.Add('    tb_endereco.end_endereco,            ');
    Query.SQL.Add('    tb_endereco.end_numero,              ');
    Query.SQL.Add('    tb_endereco.end_complemento,         ');
    Query.SQL.Add('    tb_endereco.end_bairro,              ');
    Query.SQL.Add('    tb_endereco.end_cidade,              ');
    Query.SQL.Add('    tb_endereco.end_cep                  ');
    Query.SQL.Add('from tb_endereco                         ');
    Query.SQL.Add('where                                    ');
    Query.SQL.Add('      (tb_endereco.end_id = :end_id)     ');
    Query.ParamByName('end_id').AsInteger := pEndereco;

    Query.Open;
    Query.First;
    if (Query.RecordCount > 0) then
    begin
      vEnd.EndId          :=   Query.FieldByName('end_id').AsInteger;
      vEnd.EndEndereco    :=   Query.FieldByName('end_endereco').AsString;
      vEnd.EndNumero      :=   Query.FieldByName('end_numero').AsString;
      vEnd.EndComplemento :=   Query.FieldByName('end_complemento').AsString;
      vEnd.EndBairro      :=   Query.FieldByName('end_bairro').AsString;
      vEnd.EndCidade      :=   UClassCidade.RetornarDadosCidade(Query.FieldByName('end_cidade').AsInteger, EmptyStr);
      vEnd.EndCep         :=   Query.FieldByName('end_cep').AsString;
      vEnd.EndCNPJ        :=   Query.FieldByName('end_cnpj').AsString;
    end
    else
      vEnd.EndId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vEnd;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMEndereco.fdqryPESQUISA_ENDERECO.Close;
  Result := DMEndereco.fdqryPESQUISA_ENDERECO;
end;

procedure FecharQueryPesquisa();
begin
  DMEndereco.fdqryPESQUISA_ENDERECO.Close;
end;

end.
