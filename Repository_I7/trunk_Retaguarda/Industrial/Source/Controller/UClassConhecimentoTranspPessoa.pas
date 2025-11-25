unit UClassConhecimentoTranspPessoa;

interface

uses UClassGlobal, UClassCidade,  DB, FireDAC.Comp.Client, System.Classes, System.SysUtils;

type
  TConhecimentoTranspPessoa = Class
  Protected
    FCtpId             : integer;
    FCtpCnpjCpf        : string;
    FCtpNome           : string;
    FCtpFantasia       : string;
    FCtpIe             : string;
    FCtpTelefone       : string;
    FCtpIsuf           : string;
    FCtpEndereco       : string;
    FCtpNumero         : string;
    FCtpComplemento    : string;
    FCtpBairro         : string;
    FCtpCodMunicipio   : integer;
    FCtpCidade         : Integer;
    FCtpCidadeNome     : string;
    FCtpCep            : string;
    FCtpUf             : string;
    FCtpCodPais        : integer;
    FCtpNomePais       : string;
    FCtpEmail          : string;

  Published
    property CtpId             : integer read FCtpId            write FCtpId            ;
    property CtpCnpjCpf        : string  read FCtpCnpjCpf       write FCtpCnpjCpf       ;
    property CtpNome           : string  read FCtpNome          write FCtpNome          ;
    property CtpFantasia       : string  read FCtpFantasia      write FCtpFantasia      ;
    property CtpIe             : string  read FCtpIe            write FCtpIe            ;
    property CtpTelefone       : string  read FCtpTelefone      write FCtpTelefone      ;
    property CtpIsuf           : string  read FCtpIsuf          write FCtpIsuf          ;
    property CtpEndereco       : string  read FCtpEndereco      write FCtpEndereco      ;
    property CtpNumero         : string  read FCtpNumero        write FCtpNumero        ;
    property CtpComplemento    : string  read FCtpComplemento   write FCtpComplemento   ;
    property CtpBairro         : string  read FCtpBairro        write FCtpBairro        ;
    property CtpCodMunicipio   : integer read FCtpCodMunicipio  write FCtpCodMunicipio  ;
    property CtpCidade         : integer  read FCtpCidade       write FCtpCidade        ;
    property CtpCidadeNome     : string  read FCtpCidadeNome   write FCtpCidadeNome        ;
    property CtpCep            : string  read FCtpCep           write FCtpCep           ;
    property CtpUf             : string  read FCtpUf            write FCtpUf            ;
    property CtpCodPais        : integer read FCtpCodPais       write FCtpCodPais       ;
    property CtpNomePais       : string  read FCtpNomePais      write FCtpNomePais      ;
    property CtpEmail          : string  read FCtpEmail         write FCtpEmail         ;
  End;

procedure AbrirQuery(pAbertura: TParametro);
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure FinalizarCadastro(Botao, Acao: string);
function ProximoID: Integer;
function RetornarDadosTranspPessoa(pCodigo: integer; pCnpj: String = ''): TConhecimentoTranspPessoa;

var
  QryProdPrecoLicitacaoAnterior, QryProdPrecoLicitacaoNovo : TFDQuery;
  QryAnterior, QryNovo: TFDQuery;

implementation

uses UDMConhecimentoTranspPessoa, UDMBase;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOA.Close;
  DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOA.ParamByName('ctp_id').AsInteger := pAbertura.pInteger01;
  DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOA.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMConhecimentoTranspPessoa.fdtrnsConhecimentoTranspPessoa.StartTransaction;
  DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassConhecimentoTranspPessoa.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOA.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ID.AsInteger := UClassConhecimentoTranspPessoa.ProximoID();
    DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COD_PAIS.AsInteger := 1058;
    DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NOME_PAIS.AsString := 'BRASIL';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    UClassConhecimentoTranspPessoa.AbrirQuery(pAbertura);

     // 2 - Colocar o dataset em modo de edição
    DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    UClassConhecimentoTranspPessoa.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOA.State in [dsEdit, dsInsert]) then
        DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOA.Post;
      if (DMConhecimentoTranspPessoa.fdtrnsConhecimentoTranspPessoa.Active) then
        DMConhecimentoTranspPessoa.fdtrnsConhecimentoTranspPessoa.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Usuairio
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOA.Delete;
      if (DMConhecimentoTranspPessoa.fdtrnsConhecimentoTranspPessoa.Active) then
        DMConhecimentoTranspPessoa.fdtrnsConhecimentoTranspPessoa.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOA.State in [dsEdit]) then
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOA.Cancel;
    if (DMConhecimentoTranspPessoa.fdtrnsConhecimentoTranspPessoa.Active) then
      DMConhecimentoTranspPessoa.fdtrnsConhecimentoTranspPessoa.Rollback;
  end;
  DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOA.Close;
end;

function ProximoID: Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  proximo_id := 1;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConhecimentoTranspPessoa.fdtrnsConhecimentoTranspPessoa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select max(tb_conhecimento_transp_pessoas.ctp_id) + 1 PROXIMO_ID from tb_conhecimento_transp_pessoas ');
    Query.Open;
    if (Query.RecordCount > 0)and(Query.FieldByName('PROXIMO_ID').AsInteger <>0) then
      proximo_id := Query.FieldByName('PROXIMO_ID').AsInteger;
    if (DMConhecimentoTranspPessoa.fdtrnsConhecimentoTranspPessoa.Active) then
      DMConhecimentoTranspPessoa.fdtrnsConhecimentoTranspPessoa.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

function RetornarDadosTranspPessoa(pCodigo: integer; pCnpj: String = ''): TConhecimentoTranspPessoa;
var
  Query: TFDQuery;
  vConhecimentoTranspPessoa: TConhecimentoTranspPessoa;
begin
  vConhecimentoTranspPessoa := TConhecimentoTranspPessoa.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConhecimentoTranspPessoa.fdtrnsConhecimentoTranspPessoa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_id,               ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_cnpj_cpf,         ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_nome,             ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_fantasia,         ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_ie,               ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_telefone,         ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_isuf,             ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_endereco,         ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_numero,           ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_complemento,      ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_bairro,           ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_cod_municipio,    ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_cidade,           ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_cidade_nome,      ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_cep,              ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_uf,               ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_cod_pais,         ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_nome_pais,        ');
    Query.SQL.Add('     tb_conhecimento_transp_pessoas.ctp_email             ');
    Query.SQL.Add(' from tb_conhecimento_transp_pessoas                      ');
    Query.SQL.Add(' where                      ');
    if (pCodigo > 0) then
    begin
      Query.SQL.Add('    (tb_conhecimento_transp_pessoas.ctp_id = :ctp_id)   ');
      Query.ParamByName('ctp_id').AsInteger      := pCodigo;
    end;
    if (pCnpj <> EmptyStr) then
    begin
      Query.SQL.Add('    (tb_conhecimento_transp_pessoas.ctp_cnpj_cpf = :ctp_cnpj_cpf)   ');
      Query.ParamByName('ctp_cnpj_cpf').AsString := pCnpj;
    end;

    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vConhecimentoTranspPessoa.CtpId           := Query.FieldByName('ctp_id').AsInteger;
      vConhecimentoTranspPessoa.CtpCnpjCpf      := Query.FieldByName('ctp_cnpj_cpf').AsString;
      vConhecimentoTranspPessoa.CtpNome         := Query.FieldByName('ctp_nome').AsString;
      vConhecimentoTranspPessoa.CtpFantasia     := Query.FieldByName('ctp_fantasia').AsString;
      vConhecimentoTranspPessoa.CtpIe           := Query.FieldByName('ctp_ie').AsString;
      vConhecimentoTranspPessoa.CtpTelefone     := Query.FieldByName('ctp_telefone').AsString;
      vConhecimentoTranspPessoa.CtpIsuf         := Query.FieldByName('ctp_isuf').AsString;
      vConhecimentoTranspPessoa.CtpEndereco     := Query.FieldByName('ctp_endereco').AsString;
      vConhecimentoTranspPessoa.CtpNumero       := Query.FieldByName('ctp_numero').AsString;
      vConhecimentoTranspPessoa.CtpComplemento  := Query.FieldByName('ctp_complemento').AsString;
      vConhecimentoTranspPessoa.CtpBairro       := Query.FieldByName('ctp_bairro').AsString;
      vConhecimentoTranspPessoa.CtpCodMunicipio := Query.FieldByName('ctp_cod_municipio').AsInteger;
      vConhecimentoTranspPessoa.CtpCidade       := Query.FieldByName('ctp_cidade').AsInteger;
      vConhecimentoTranspPessoa.CtpCidadeNome   := Query.FieldByName('ctp_cidade_nome').AsString;
      vConhecimentoTranspPessoa.CtpCep          := Query.FieldByName('ctp_cep').AsString;
      vConhecimentoTranspPessoa.CtpUf           := Query.FieldByName('ctp_uf').AsString;
      vConhecimentoTranspPessoa.CtpCodPais      := Query.FieldByName('ctp_cod_pais').AsInteger;
      vConhecimentoTranspPessoa.CtpNomePais     := Query.FieldByName('ctp_nome_pais').AsString;
      vConhecimentoTranspPessoa.CtpEmail        := Query.FieldByName('ctp_email').AsString;
    end
    else
      vConhecimentoTranspPessoa.CtpId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vConhecimentoTranspPessoa;

end;


end.
