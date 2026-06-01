unit UClassImportacaoCliente;

interface

  uses System.SysUtils, Vcl.Dialogs, Vcl.Forms, firedac.comp.client, Data.DB, System.StrUtils, UClassCliente, UClassRecebimento;

  Type
    TClienteEndereco = Class
      protected
      //Cobrança
      FCobCiente        : Integer;
      FCobEndereco      : string;
      FCobNumero        : string;
      FCobComplemento   : string;
      FCobBairro        : string;
      FCobCidade        : Integer;
      FCobCep           : string;
      FCobCNPJ          : string;
      FCobRazao         : string;
      //Entrega
      FEntCiente        : Integer;
      FEntEndereco      : string;
      FEntNumero        : string;
      FEntComplemento   : string;
      FEntBairro        : string;
      FEntCidade        : Integer;
      FEntCep           : string;
      FEntCNPJ          : string;
      FEntRazao         : string;
Published
    //Cobrança
    property CobCiente      : Integer  read FCobCiente      write FCobCiente       ;
    property CobEndereco    : string   read FCobEndereco    write FCobEndereco     ;
    property CobNumero      : string   read FCobNumero      write FCobNumero       ;
    property CobComplemento : string   read FCobComplemento write FCobComplemento  ;
    property CobBairro      : string   read FCobBairro      write FCobBairro       ;
    property CobCidade      : Integer  read FCobCidade      write FCobCidade       ;
    property CobCep         : string   read FCobCep         write FCobCep          ;
    property CobCNPJ        : string   read FCobCNPJ        write FCobCNPJ         ;
    property CobRazao       : string   read FCobRazao       write FCobRazao        ;
    //Entrega
    property EntCiente      : Integer  read FEntCiente      write FEntCiente       ;
    property EntEndereco    : string   read FEntEndereco    write FEntEndereco     ;
    property EntNumero      : string   read FEntNumero      write FEntNumero       ;
    property EntComplemento : string   read FEntComplemento write FEntComplemento  ;
    property EntBairro      : string   read FEntBairro      write FEntBairro       ;
    property EntCidade      : Integer  read FEntCidade      write FEntCidade       ;
    property EntCep         : string   read FEntCep         write FEntCep          ;
    property EntCNPJ        : string   read FEntCNPJ        write FEntCNPJ         ;
    property EntRazao       : string   read FEntRazao       write FEntRazao        ;

    End;

  function IncluirCliente(objCliente : TCliente) : boolean;
  function IncluirEnderecoCliente(pObjEndereco: TClienteEndereco) : Integer;
  function IncluirCNPJCliente(objCliente: TCliente): Boolean;

  function IncluirContasReceber(objRecebimento : TRecebimento) : boolean;

implementation

  uses UDMBase, UClassGlobal, UDMRecebimento;

function IncluirCliente(objCliente : TCliente) : boolean;
var
  Query : TFDQuery;
begin
  Result := False;

  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBase.fdtrnsBase;

  try
    with Query do
    begin
      try
        Close;
        SQL.Clear;
        SQL.Add('update or insert into tb_cliente(cli_empresa, cli_id, cli_tipo_pessoa, cli_rsocial_nome, cli_fantasia_apelido, cli_cnpj_cpf,             ');
        SQL.Add('                                 cli_ie_rg, cli_endereco, cli_numero, cli_complemento, cli_cep, cli_bairro, cli_cidade,                  ');
        SQL.Add('                                 cli_telefone, cli_fax, cli_celular, cli_email, cli_contato, cli_observacao,                             ');
        SQL.Add('                                 cli_dt_cadastro, cli_dt_nascimento, cli_status, cli_limite_credito,                                     ');
        SQL.Add('                                 cli_nacionalidade, cli_estado_civil, cli_profissao, cli_editado, cli_prazo, cli_comprador_autorizado_1, ');
        SQL.Add('                                 cli_comprador_autorizado_2, cli_regiao, cli_regime, cli_vendedor, cli_grupo, cli_ajuste, cli_ajustar)   ');
        SQL.Add('values (:cli_empresa, :cli_id, :cli_tipo_pessoa, :cli_rsocial_nome, :cli_fantasia_apelido, :cli_cnpj_cpf, :cli_ie_rg,                    ');
        SQL.Add('        :cli_endereco, :cli_numero, :cli_complemento, :cli_cep, :cli_bairro, :cli_cidade, :cli_telefone, :cli_fax, :cli_celular,         ');
        SQL.Add('        :cli_email, :cli_contato, :cli_observacao, :cli_dt_cadastro, :cli_dt_nascimento, :cli_status, :cli_limite_credito,               ');
        SQL.Add('        :cli_nacionalidade, :cli_estado_civil, :cli_profissao, :cli_editado, :cli_prazo, :cli_comprador_autorizado_1,                    ');
        SQL.Add('        :cli_comprador_autorizado_2, :cli_regiao, :cli_regime, :cli_vendedor, :cli_grupo, :cli_ajuste, :cli_ajustar)                     ');
        SQL.Add('matching (cli_empresa, cli_id)'                                                                                                           );
        ParamByName('cli_empresa').AsInteger               := UClassGlobal.TGlobal.GetInstance.EmpId;
        ParamByName('cli_id').AsInteger                    := objCliente.CliId;
        ParamByName('cli_tipo_pessoa').AsString            := objCliente.CliTipoPessoa;
        ParamByName('cli_cnpj_cpf').AsString               := objCliente.CliCnpjCpf;
        ParamByName('cli_ie_rg').AsString                  := objCliente.CliIeRg;
        ParamByName('cli_rsocial_nome').AsString           := objCliente.CliRSocialNome;
        ParamByName('cli_fantasia_apelido').AsString       := objCliente.CliFantasiaApelido;
        ParamByName('cli_endereco').AsString               := objCliente.CliEndereco;
        ParamByName('cli_numero').AsString                 := objCliente.CliNumero;
        ParamByName('cli_complemento').AsString            := objCliente.CliComplemento;
        ParamByName('cli_cep').AsString                    := objCliente.CliCep;
        ParamByName('cli_bairro').AsString                 := objCliente.CliBairro;
        ParamByName('cli_observacao').AsString             := objCliente.CliObservacao;
        ParamByName('cli_contato').AsString                := objCliente.CliContato;

        if (objCliente.CliCidade.CidId > 0) then
          ParamByName('cli_cidade').AsInteger              := objCliente.CliCidade.CidId
        else
          ParamByName('cli_cidade').IsNull;

        ParamByName('cli_telefone').AsString               := objCliente.CliTelefone;
        ParamByName('cli_fax').AsString                    := objCliente.CliFax;
        ParamByName('cli_celular').AsString                := objCliente.CliCelular;
        ParamByName('cli_email').AsString                  := objCliente.CliEmail;
        ParamByName('cli_dt_cadastro').AsDate              := objCliente.CliDtCadastro;
        ParamByName('cli_dt_nascimento').AsDate            := objCliente.CliDtNascimento;
        ParamByName('cli_status').AsString                 := objCliente.CliStatus;
        ParamByName('cli_limite_credito').AsCurrency       := objCliente.CliLimiteCredito;
        ParamByName('cli_nacionalidade').AsString          := EmptyStr;
        ParamByName('cli_estado_civil').AsString           := EmptyStr;
        ParamByName('cli_profissao').AsString              := objCliente.CliProfissao;  //EmptyStr;
        ParamByName('cli_editado').AsString                := 'S';
        ParamByName('cli_prazo').AsInteger                 := 30;
        ParamByName('cli_comprador_autorizado_1').AsString := EmptyStr;
        ParamByName('cli_comprador_autorizado_2').AsString := EmptyStr;
        ParamByName('cli_comprador_autorizado_2').AsString := EmptyStr;

        if (objCliente.CliGrupo > 0) then
          ParamByName('cli_grupo').AsInteger    := objCliente.CliGrupo;

        ParamByName('cli_ajustar').AsString     := objCliente.CliAjustar;

        if (objCliente.CliAjuste > 0) then
          ParamByName('cli_ajuste').AsCurrency  := objCliente.CliAjuste;

        if (objCliente.CliVendedor > 0) then
          ParamByName('cli_vendedor').AsInteger := objCliente.CliVendedor;

        ParamByName('cli_regiao').IsNull;
        {'C' - Consumidor final, 'M' - Micro empreendedor, 'I' - Indústria, 'S' - Simples Nacional, 'P' - Produtor Rural, 'N' - Normal}
        ParamByName('cli_regime').AsString      := objCliente.CliRegime;

        ExecSQL;
      except
        on E : Exception do
        begin
          Result := False;
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, Query), mtWarning, [mbOK], 0);
          Exit;
        end;
      end;

      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;

      Result := True;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

function IncluirEnderecoCliente(pObjEndereco: TClienteEndereco) : Integer;
var
  QueryCobranca: TFDQuery;
  QueryEntrega: TFDQuery;
begin
  QueryCobranca := TFDQuery.Create(nil);
  QueryEntrega := TFDQuery.Create(nil);
  try
    QueryCobranca.Connection := DMBase.fdconBase;
    QueryCobranca.Transaction := DMBase.fdtrnsBase;
    QueryCobranca.Close;
    if (pObjEndereco.CobEndereco <> EmptyStr) then
    begin
      QueryCobranca.SQL.Clear;
      QueryCobranca.SQL.Add(' insert into TB_CLIENTE_END_COB (ENDC_CLIENTE,     ');
      QueryCobranca.SQL.Add('                                 ENDC_CNPJ,        ');
      QueryCobranca.SQL.Add('                                 ENDC_ENDERECO,    ');
      QueryCobranca.SQL.Add('                                 ENDC_NUMERO,      ');
      QueryCobranca.SQL.Add('                                 ENDC_COMPLEMENTO, ');
      QueryCobranca.SQL.Add('                                 ENDC_BAIRRO,      ');
      QueryCobranca.SQL.Add('                                 ENDC_CIDADE,      ');
      QueryCobranca.SQL.Add('                                 ENDC_CEP,         ');
      QueryCobranca.SQL.Add('                                 ENDC_RAZAO)       ');
      QueryCobranca.SQL.Add('                        values (:ENDC_CLIENTE,     ');
      QueryCobranca.SQL.Add('                                :ENDC_CNPJ,        ');
      QueryCobranca.SQL.Add('                                :ENDC_ENDERECO,    ');
      QueryCobranca.SQL.Add('                                :ENDC_NUMERO,      ');
      QueryCobranca.SQL.Add('                                :ENDC_COMPLEMENTO, ');
      QueryCobranca.SQL.Add('                                :ENDC_BAIRRO,      ');
      QueryCobranca.SQL.Add('                                :ENDC_CIDADE,      ');
      QueryCobranca.SQL.Add('                                :ENDC_CEP,         ');
      QueryCobranca.SQL.Add('                                :ENDC_RAZAO)       ');

      QueryCobranca.ParamByName('ENDC_CLIENTE').AsInteger    := pObjEndereco.CobCiente;
      QueryCobranca.ParamByName('ENDC_CNPJ').AsString        := pObjEndereco.CobCNPJ;
      QueryCobranca.ParamByName('ENDC_ENDERECO').AsString    := pObjEndereco.CobEndereco;
      QueryCobranca.ParamByName('ENDC_NUMERO').AsString      := pObjEndereco.CobNumero;
      QueryCobranca.ParamByName('ENDC_COMPLEMENTO').AsString := pObjEndereco.CobComplemento;
      QueryCobranca.ParamByName('ENDC_BAIRRO').AsString      := pObjEndereco.CobBairro;
      QueryCobranca.ParamByName('ENDC_CIDADE').AsInteger     := pObjEndereco.CobCidade;
      QueryCobranca.ParamByName('ENDC_CEP').AsString         := pObjEndereco.CobCep;
      QueryCobranca.ParamByName('ENDC_RAZAO').AsString       := pObjEndereco.CobRazao;

      QueryCobranca.ExecSQL;
//    if (pTransacao.Active) then
//      pTransacao.CommitRetaining;
      QueryCobranca.Close;
    end;

    QueryEntrega.Connection := DMBase.fdconBase;
    QueryEntrega.Transaction := dmbase.fdtrnsBase;
    QueryEntrega.Close;

    if (pObjEndereco.EntEndereco <> EmptyStr) then
    begin
      QueryEntrega.SQL.Clear;
      QueryEntrega.SQL.Add(' insert into TB_CLIENTE_END_ENT (ENDT_CLIENTE,     ');
      QueryEntrega.SQL.Add('                                 ENDT_CNPJ,        ');
      QueryEntrega.SQL.Add('                                 ENDT_ENDERECO,    ');
      QueryEntrega.SQL.Add('                                 ENDT_NUMERO,      ');
      QueryEntrega.SQL.Add('                                 ENDT_COMPLEMENTO, ');
      QueryEntrega.SQL.Add('                                 ENDT_BAIRRO,      ');
      QueryEntrega.SQL.Add('                                 ENDT_CIDADE,      ');
      QueryEntrega.SQL.Add('                                 ENDT_CEP,         ');
      QueryEntrega.SQL.Add('                                 ENDT_RAZAO)       ');
      QueryEntrega.SQL.Add('                        values (:ENDT_CLIENTE,     ');
      QueryEntrega.SQL.Add('                                :ENDT_CNPJ,        ');
      QueryEntrega.SQL.Add('                                :ENDT_ENDERECO,    ');
      QueryEntrega.SQL.Add('                                :ENDT_NUMERO,      ');
      QueryEntrega.SQL.Add('                                :ENDT_COMPLEMENTO, ');
      QueryEntrega.SQL.Add('                                :ENDT_BAIRRO,      ');
      QueryEntrega.SQL.Add('                                :ENDT_CIDADE,      ');
      QueryEntrega.SQL.Add('                                :ENDT_CEP,         ');
      QueryEntrega.SQL.Add('                                :ENDT_RAZAO)       ');

      QueryEntrega.ParamByName('ENDT_CLIENTE').AsInteger    := pObjEndereco.EntCiente;
      QueryEntrega.ParamByName('ENDT_CNPJ').AsString        := pObjEndereco.EntCNPJ;
      QueryEntrega.ParamByName('ENDT_ENDERECO').AsString    := pObjEndereco.EntEndereco;
      QueryEntrega.ParamByName('ENDT_NUMERO').AsString      := pObjEndereco.EntNumero;
      QueryEntrega.ParamByName('ENDT_COMPLEMENTO').AsString := pObjEndereco.EntComplemento;
      QueryEntrega.ParamByName('ENDT_BAIRRO').AsString      := pObjEndereco.EntBairro;
      QueryEntrega.ParamByName('ENDT_CIDADE').AsInteger     := pObjEndereco.EntCidade;
      QueryEntrega.ParamByName('ENDT_CEP').AsString         := pObjEndereco.EntCep;
      QueryEntrega.ParamByName('ENDT_RAZAO').AsString       := pObjEndereco.EntRazao;

      QueryEntrega.ExecSQL;
  //    if (pTransacao.Active) then
  //      pTransacao.CommitRetaining;
      QueryEntrega.Close;
    end;
  finally
    FreeAndNil(QueryCobranca);
    FreeAndNil(QueryEntrega);
  end;
  Result := 1;
end;

function IncluirCNPJCliente(objCliente: TCliente): Boolean;
var
  Query : TFDQuery;
begin
  Result := False;

  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBase.fdtrnsBase;

  try
    with Query do
    begin
      try
        Close;
        SQL.Clear;
        SQL.Add('update TB_CLIENTE set CLI_CNPJ_CPF = :CLI_CNPJ_CPF, CLI_IE_RG = :CLI_IE_RG ');
        SQL.Add('where (CLI_EMPRESA = :CLI_EMPRESA) and (cli_rsocial_nome = :cli_rsocial_nome) ');
        ParamByName('cli_empresa').AsInteger               := UClassGlobal.TGlobal.GetInstance.EmpId;
        ParamByName('cli_cnpj_cpf').AsString               := objCliente.CliCnpjCpf;
        ParamByName('cli_ie_rg').AsString                  := objCliente.CliIeRg;
        ParamByName('cli_rsocial_nome').AsString           := objCliente.CliRSocialNome;
        ExecSQL;
      except
        on E : Exception do
        begin
          Result := False;
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, Query), mtWarning, [mbOK], 0);
          Exit;
        end;
      end;

      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;

      Result := True;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

function IncluirContasReceber(objRecebimento : TRecebimento) : boolean;
begin
  Result := False;

  try
    UClassRecebimento.IncluirRecebimento(objRecebimento, DMbase.fdtrnsBase);
  except
    on E : Exception do
    begin
      Result := False;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      Exit;
    end;
  end;

  if DMBase.fdtrnsBase.Active then
    dmbase.fdtrnsBase.CommitRetaining;

  Result := True;
end;

end.
