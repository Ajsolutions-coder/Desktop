unit UClassImportacaoDigisat;

interface
  uses System.SysUtils, Vcl.Dialogs, Vcl.Forms, firedac.comp.client, Data.DB, System.StrUtils, UClassProduto;

  procedure AbrirConexaoDIGISAT(Caminho : string);
  procedure AbrirConexaoSIA();
  function RetornaCodMunicipioDigisat(NomeCidade : String) : String;
  procedure ImportarClienteDigisat(VersaoDigisat, TipoCliente : String);
  procedure ImportarFornecedorDigisat(VersaoDigisat : String);
  function PesquisaDocumentoPessoa(idPessoa : Integer; tipoDocumento : string) : string;
  procedure ImportarProdutoDigisat(VersaoDigisat : String);
  procedure ImportarGrupoSIA;

  //Auxiliares
  function ObterQuantidadeRegistros(pCodigo : string) : Integer;


implementation

uses UDMImportacaoWGestor, UClassImportacaoWGestor, UDMBase, UManImportacaoWGestor, UClassGlobal, UClassRegiao,
  UClassCliente, UClassCidade, UClassFornecedor, UClassImportacaoProduto, UClassImportacaoDados;

procedure AbrirConexaoDIGISAT(Caminho : string);
begin
  try
    DMImportacaoWGestor.conDigisat.Params.Values['Database'] := trim(Caminho);
    DMImportacaoWGestor.conDigisat.Params.Values['Server'] := DMBase.fdconBase.Params.Values['Server'];
    DMImportacaoWGestor.FDPhysFBDriverLink1.VendorLib := dmbase.fdlnkBase.VendorLib;
    DMImportacaoWGestor.conDigisat.Connected := True;
  except
    ShowMessage('Falha ao concectao ao banco de dados DIGISAT.');
  end;
  if (DMImportacaoWGestor.conDigisat.Connected = true) then
    ShowMessage('Base DIGISAT conectada com sucesso! - Pronto para iniciar importação.');
end;

procedure AbrirConexaoSIA();
begin
  try
    DMImportacaoWGestor.conSIA.Connected := True;
  except
    ShowMessage('Falha ao concectao ao banco de dados SIA.');
  end;
  if (DMImportacaoWGestor.conSIA.Connected = true) then
    ShowMessage('Base SIA conectada com sucesso! - Pronto para iniciar importação.');
end;

function RetornaCodMunicipioDigisat(NomeCidade : String) : String;
var
  qryCidade : TFDQuery;
begin
  qryCidade := TFDQuery.Create(nil);
  qryCidade.Connection := DMImportacaoWGestor.conDigisat;
  try
    with qryCidade do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select CODCIDADE, CIDADE from CIDADES where CIDADE = :CIDADE');
      ParamByName('CIDADE').AsString := NomeCidade;
      Open;
      if qryCidade.RecordCount > 0 then
        Result := qryCidade.FieldByName('CODCIDADE').AsString
      else
        Result := EmptyStr;
    end;
  finally
    qryCidade.Destroy;
  end;
end;

procedure ImportarClienteDigisat(VersaoDigisat, TipoCliente : String);
var
  qryCliente, qryDigisat: TFDQuery;
  dtsCliente : TdataSource;
  iCodCliente : Integer;
  cSql : string;
  objCliente : TCliente;
  objCidade : TCidade;

begin
  {Inicializando e conectando Querys}
  qryCliente := TFDQuery.Create(nil);
  qryCliente.Connection := DMBase.fdconBase;
  qryCliente.Transaction := DMBase.fdtrnsBase;

  qryDigisat := TFDQuery.Create(nil);

  if (VersaoDigisat = 'SIA') then
  begin
    qryDigisat.Connection := DMImportacaoWGestor.conSIA;
    qryDigisat.Transaction := DMImportacaoWGestor.fdtransSIA;
  end
  else
  begin
    qryDigisat.Connection := DMImportacaoWGestor.conDigisat;
    qryDigisat.Transaction := DMImportacaoWGestor.fdtrnsImportacao;
  end;

  dtsCliente := TDataSource.Create(nil);
  dtsCliente.DataSet := qryDigisat;
  {Sql}
  cSql := EmptyStr;
  {Inicializando Objeto Cliente (Instanciado da Calsse Cliente)}
  objCliente := TCliente.Create;
  objCidade  := TCidade.Create;

  if (VersaoDigisat = 'G4') then
  begin// Sql Clientes Geração 4
    cSql :=  'select                                                                               ' +
             '    clientes.codigo,                                                                 ' +
             '    clientes.nome,                                                                   ' +
             '    clientes.fantasia,                                                               ' +
             '    clientes.contato,                                                                ' +
             '    clientes.cnpj,                                                                   ' +
             '    clientes.cpf,                                                                    ' +
             '    clientes.ie,                                                                     ' +
             '    clientes.rg,                                                                     ' +
             '    clientes.uf,                                                                     ' +
             '    clientes.telefone,                                                               ' +
             '    clientes.fax,                                                                    ' +
             '    clientes.celular,                                                                ' +
             '    clientes.fis_jur,                                                                ' +
             '    clientes.tipo,                                                                   ' +
             '    clientes.vendedor,                                                               ' +
             '    clientes.limite_credito,                                                         ' +
             '    clientes.observacoes,                                                            ' +
             '    clientes.ativo,                                                                  ' +
             '    cli_enderecos.endereco,                                                          ' +
             '    cli_enderecos.complemento,                                                       ' +
             '    cli_enderecos.bairro,                                                            ' +
             '    cli_enderecos.cep,                                                               ' +
             '    cli_enderecos.cidade,                                                            ' +
             '    cli_enderecos.uf,                                                                ' +
             '    cli_enderecos.numero,                                                            ' +
             '    cli_adicionais.email,                                                            ' +
             '    cli_adicionais.nascimento,                                                       ' +
             '    cli_adicionais.nome_pai,                                                         ' +
             '    cli_adicionais.nome_mae,                                                         ' +
             '    cli_adicionais.data_cadastro,                                                    ' +
             '    cli_adicionais.profissao                                                         ' +
             'from clientes                                                                        ' +
             '   left outer join cli_adicionais on (clientes.codigo = cli_adicionais.codigo)       ' +
             '   left outer join cli_enderecos on (clientes.codigo = cli_enderecos.codigo)         ' +
             '   order by clientes.codigo                                                          ' ;
  end
  else
  if (VersaoDigisat = 'G5') then
  begin
    cSql :=  'select                                                                                ' +
             '      pessoa.id,                                                                      ' +
             '      pessoa.fisicaid,                                                                ' +
             '      pessoa.clienteid,                                                               ' +
             '      pessoa.juridicaid,                                                              ' +
             '      pessoa.fornecedorid,                                                            ' +
             '      pessoa.ativo,                                                                   ' +
             '      pessoa.nome as nome_usuario,                                                    ' +
             '      endereco.cep,                                                                   ' +
             '      endereco.logradouro,                                                            ' +
             '      endereco.numero,                                                                ' +
             '      endereco.complemento,                                                           ' +
             '      endereco.bairro,                                                                ' +
             '      municipio.nome as nome_municipio,                                               ' +
             '      municipio.codigoibge,                                                           ' +
             '      uf.sigla,                                                                       ' +
             '      uf.nome as nome_uf,                                                             ' +
             '      enderecoeletronico.endereco                                                     ' +
             '    from pessoa                                                                       ' +
             '      left outer join endereco on (pessoa.id = endereco.pessoaid)                     ' +
             '      left outer join municipio on (endereco.municipioid = municipio.id)              ' +
             '      left outer join uf on (municipio.ufid = uf.id)                                  ' +
             '      left outer join enderecoeletronico on (pessoa.id = enderecoeletronico.pessoaid) ' +
             '   order by pessoa.id                                                                 ' ;
//             '    where                                                                     ' +
//             '       (                                                                      ' +
//             '          (pessoa.fisicaid > 0)                                               ' +
//             '       )                                                                      ' ;
  end
  else
  if (VersaoDigisat = 'SIA') then
  begin
    cSql :=  'select                       ' +
             '      CODIGOCLI,             ' +
             '      NOMECLI,               ' +
             '      RAZAO,                 ' +
             '      ENDERCLI,              ' +
             '      BAIRROCLI,             ' +
             '      CIDADECLI,             ' +
             '      ESTADOCLI,             ' +
             '      CEPCLI,                ' +
             '      FONECLI,               ' +
             '      FAXCLI,                ' +
             '      NOMEPAI,               ' +
             '      NOMEMAE,               ' +
             '      INSCMUNI,              ' +
             '      LOCTRAB,               ' +
             '      DTNASCIMENTO,          ' +
             '      OBSERVACAO,            ' +
             '      CPFCGC,                ' +
             '      IDENINSC,              ' +
             '      PESSOA,                ' +
             '      EMAIL,                 ' +
             '      ESPECIAL,              ' +
             '      ATIVO,                 ' +
             '      LIMITE_CREDITO,        ' +
             '      ID_CIDADE,             ' +
             '      NOMECIDADE             ' +
             'from clientes order by CODIGOCLI ' ;
  end;

  with qryDigisat do
  begin
    Close;
    SQL.Clear;
    SQL.Text := cSql;
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacaoDigisat.DataSource := nil;
    gridImportacaoDigisat.Columns.Clear;
    qryDigisat.DisableControls;
    gridImportacaoDigisat.DataSource := dtsCliente;
    qryDigisat.EnableControls;
    lblImportandoDigisat.Caption := 'Importando';
  end;

  iCodCliente := 1;
  qryDigisat.First;

  while not qryDigisat.Eof do
  begin
    //Carregar o objeto
    if (VersaoDigisat = 'G4') then
    begin
      with objCliente do
      begin
        CliId := qryDigisat.FieldByName('codigo').AsInteger;

        if (qryDigisat.FieldByName('fis_jur').AsString = 'F') then
        begin      //Pessoa física
          CliTipoPessoa := 'F';
          CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('cpf').AsString), 0, 14);
          CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('rg').AsString), 0, 18);
        end
        else       //Pessoa jurídica
        if (qryDigisat.FieldByName('fis_jur').AsString = 'J') then
        begin
          CliTipoPessoa := 'J';
          CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('cnpj').AsString), 0, 14);
          CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('ie').AsString), 0, 18);
        end;

        CliRSocialNome     := Trim(Copy(qryDigisat.FieldByName('nome').AsString, 0, 100));
        CliFantasiaApelido := Trim(Copy(qryDigisat.FieldByName('fantasia').AsString, 0, 100));
        CliEndereco        := Trim(Copy(qryDigisat.FieldByName('endereco').AsString, 0, 100));
        CliNumero          := Trim(Copy(qryDigisat.FieldByName('numero').AsString, 0, 10));
        CliComplemento     := Trim(Copy(qryDigisat.FieldByName('complemento').AsString, 0, 20));
        CliCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('cep').AsString), 0, 10));
        CliBairro          := Trim(Copy(qryDigisat.FieldByName('bairro').AsString, 0, 50));

        {Para obter o código correto da cidade}
        if (RetornaCodMunicipioDigisat(qryDigisat.FieldByName('cidade').AsString) = EmptyStr) then
        begin
          CliObservacao := Copy(qryDigisat.FieldByName('cidade').AsString, 0, 100);
        end
        else
        begin
          objCidade.CidId := UClassImportacaoWGestor.RetornaMeuCodigoCidade(RetornaCodMunicipioDigisat(qryDigisat.FieldByName('cidade').AsString));
          CliObservacao   := Trim(Copy(qryDigisat.FieldByName('observacoes').AsString, 0, 100));
        end;

        CliTelefone     := Trim(Copy(qryDigisat.FieldByName('telefone').AsString, 0, 20));
        CliFax          := Trim(Copy(qryDigisat.FieldByName('fax').AsString, 0, 20));
        CliCelular      := Trim(Copy(qryDigisat.FieldByName('celular').AsString, 0, 20));
        CliEmail        := qryDigisat.FieldByName('Email').AsString;    //EmptyStr;
        CliContato      := qryDigisat.FieldByName('Contato').AsString;    //EmptyStr;

        if (qryDigisat.FieldByName('data_cadastro').AsDateTime > 0) then
          CliDtCadastro := qryDigisat.FieldByName('data_cadastro').AsDateTime
        else
          CliDtCadastro := getNow;

        CliDtNascimento := qryDigisat.FieldByName('nascimento').AsDateTime;

        if (qryDigisat.FieldByName('ativo').AsInteger <> 0) then
          CliStatus := 'A'
        else
          CliStatus := 'I';

        CliLimiteCredito := qryDigisat.FieldByName('limite_credito').AsCurrency;
        CliVendedor := qryDigisat.FieldByName('vendedor').AsInteger;
      end;
    end
    else
    if (VersaoDigisat = 'G5') then
    begin
      //if (qryDigisat.FieldByName('clienteid').AsInteger > 0) then
      begin
        with objCliente do
        begin
          CliId := qryDigisat.FieldByName('clienteid').AsInteger;

          if (qryDigisat.FieldByName('fisicaid').AsInteger > 0) then
          begin      //Pessoa física
            CliTipoPessoa := 'F';
            CliCnpjCpf    := Copy(PesquisaDocumentoPessoa(qryDigisat.FieldByName('id').AsInteger, 'Cpf'), 0, 14);
            CliIeRg       := Copy(PesquisaDocumentoPessoa(qryDigisat.FieldByName('id').AsInteger, 'Rm'), 0, 18);
          end
          else       //Pessoa jurídica
          //if (qryDigisat.FieldByName('juridicaid').AsInteger > 0) then
          begin
            CliTipoPessoa := 'J';
            CliCnpjCpf    := Copy(PesquisaDocumentoPessoa(qryDigisat.FieldByName('id').AsInteger, 'Cnpj'), 0, 14);
            CliIeRg       := Copy(PesquisaDocumentoPessoa(qryDigisat.FieldByName('id').AsInteger, 'Ie'), 0, 18);
          end;

          CliRSocialNome     := UpperCase(Trim(Copy(qryDigisat.FieldByName('nome_usuario').AsString, 0, 100)));
          CliFantasiaApelido := UpperCase(Trim(Copy(qryDigisat.FieldByName('nome_usuario').AsString, 0, 100)));
          CliEndereco        := UpperCase(Trim(Copy(qryDigisat.FieldByName('logradouro').AsString, 0, 100)));
          CliNumero          := Trim(Copy(qryDigisat.FieldByName('numero').AsString, 0, 10));
          CliComplemento     := UpperCase(Trim(Copy(qryDigisat.FieldByName('complemento').AsString, 0, 20)));
          CliCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('cep').AsString), 0, 10));
          CliBairro          := UpperCase(Trim(Copy(qryDigisat.FieldByName('bairro').AsString, 0, 50)));
          objCidade.CidId    := UClassImportacaoWGestor.RetornaMeuCodigoCidade(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('codigoibge').AsString));
//          CliTelefone     := Trim(Copy(qryDigisat.FieldByName('telefone').AsString, 0, 20));
//          CliFax          := Trim(Copy(qryDigisat.FieldByName('fax').AsString, 0, 20));
//          CliCelular      := Trim(Copy(qryDigisat.FieldByName('celular').AsString, 0, 20));
          CliEmail        := Trim(Copy(qryDigisat.FieldByName('endereco').AsString, 0, 100));
          CliContato      := EmptyStr;

//          if (qryDigisat.FieldByName('data_cadastro').AsDateTime > 0) then
//            CliDtCadastro := qryDigisat.FieldByName('data_cadastro').AsDateTime
//          else
            CliDtCadastro := getNow;

          //iDtNascimento := qryDigisat.FieldByName('nascimento').AsDateTime;

//          if (qryDigisat.FieldByName('ativo').AsInteger <> 0) then
            CliStatus := 'A';
//          else
//            CliStatus := 'I';
//
//          CliLimiteCredito := qryDigisat.FieldByName('limite_credito').AsCurrency;
//          CliVendedor := qryDigisat.FieldByName('vendedor').AsInteger;
        end;
      end;
      //else
      //  qryDigisat.Next;
    end
    else
    if (VersaoDigisat = 'SIA') then
    begin
      with objCliente do
      begin
        CliId := qryDigisat.FieldByName('CODIGOCLI').AsInteger;

        if (qryDigisat.FieldByName('PESSOA').AsString = 'F') then
        begin      //Pessoa física
          CliTipoPessoa := 'F';
          CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('CPFCGC').AsString), 0, 14);
          CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('IDENINSC').AsString), 0, 18);
        end
        else       //Pessoa jurídica
        if (qryDigisat.FieldByName('PESSOA').AsString = 'J') then
        begin
          CliTipoPessoa := 'J';
          CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('CPFCGC').AsString), 0, 14);
          CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('IDENINSC').AsString), 0, 18);
        end;

        CliRSocialNome     := Trim(Copy(qryDigisat.FieldByName('NOMECLI').AsString, 0, 100));
        CliFantasiaApelido := Trim(Copy(qryDigisat.FieldByName('NOMECLI').AsString, 0, 100));
        CliEndereco        := Trim(Copy(qryDigisat.FieldByName('ENDERCLI').AsString, 0, 100));
        //CliNumero          := Trim(Copy(qryDigisat.FieldByName('numero').AsString, 0, 10));
        //CliComplemento     := Trim(Copy(qryDigisat.FieldByName('complemento').AsString, 0, 20));
        CliCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('CEPCLI').AsString), 0, 10));
        CliBairro          := Trim(Copy(qryDigisat.FieldByName('BAIRROCLI').AsString, 0, 50));
        objCidade.CidId    := UClassImportacaoWGestor.RetornaMeuCodigoCidade(qryDigisat.FieldByName('ID_CIDADE').AsString);

        if (objCidade.CidId < 1) then
          CliObservacao := 'CIDADE: ' + Trim(Copy(qryDigisat.FieldByName('CIDADECLI').AsString, 0, 100));

        CliObservacao   :=  CliObservacao + Trim(Copy(qryDigisat.FieldByName('OBSERVACAO').AsString, 0, 100));
        CliTelefone     := Trim(Copy(qryDigisat.FieldByName('FONECLI').AsString, 0, 20));
        CliFax          := Trim(Copy(qryDigisat.FieldByName('FAXCLI').AsString, 0, 20));
        //CliCelular      := Trim(Copy(qryDigisat.FieldByName('celular').AsString, 0, 20));
        CliEmail        := Trim(Copy(qryDigisat.FieldByName('EMAIL').AsString, 0, 50));
        CliContato      := EmptyStr;

//        if (qryDigisat.FieldByName('data_cadastro').AsDateTime > 0) then
//          CliDtCadastro := qryDigisat.FieldByName('data_cadastro').AsDateTime
//        else
          CliDtCadastro := getNow;

        //CliDtNascimento := qryDigisat.FieldByName('nascimento').AsDateTime;

        if (qryDigisat.FieldByName('ATIVO').AsString <> 'N') then
          CliStatus := 'A'
        else
          CliStatus := 'I';

        CliLimiteCredito := qryDigisat.FieldByName('LIMITE_CREDITO').AsCurrency;
        //CliVendedor := qryDigisat.FieldByName('vendedor').AsInteger;
      end;
    end;

    with qryCliente do
    begin
      Close;
      SQL.Clear;
      SQL.Add('update or insert into tb_cliente(cli_empresa, cli_id, cli_tipo_pessoa, cli_rsocial_nome, cli_fantasia_apelido, cli_cnpj_cpf,             ');
      SQL.Add('                                 cli_ie_rg, cli_endereco, cli_numero, cli_complemento, cli_cep, cli_bairro, cli_cidade,                  ');
      SQL.Add('                                 cli_telefone, cli_fax, cli_celular, cli_email, cli_contato, cli_observacao,                             ');
      SQL.Add('                                 cli_dt_cadastro, cli_dt_nascimento, cli_status, cli_limite_credito,                                     ');
      SQL.Add('                                 cli_nacionalidade, cli_estado_civil, cli_profissao, cli_editado, cli_prazo, cli_comprador_autorizado_1, ');
      SQL.Add('                                 cli_comprador_autorizado_2, cli_regiao, cli_regime, cli_vendedor)                                                     ');
      SQL.Add('values (:cli_empresa, :cli_id, :cli_tipo_pessoa, :cli_rsocial_nome, :cli_fantasia_apelido, :cli_cnpj_cpf, :cli_ie_rg,                    ');
      SQL.Add('        :cli_endereco, :cli_numero, :cli_complemento, :cli_cep, :cli_bairro, :cli_cidade, :cli_telefone, :cli_fax, :cli_celular,         ');
      SQL.Add('        :cli_email, :cli_contato, :cli_observacao, :cli_dt_cadastro, :cli_dt_nascimento, :cli_status, :cli_limite_credito,               ');
      SQL.Add('        :cli_nacionalidade, :cli_estado_civil, :cli_profissao, :cli_editado, :cli_prazo, :cli_comprador_autorizado_1,                    ');
      SQL.Add('        :cli_comprador_autorizado_2, :cli_regiao, :cli_regime, :cli_vendedor) ');
      SQL.Add('matching (cli_empresa, cli_id)'                                                                                                           );
      ParamByName('cli_empresa').AsInteger               := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;
      ParamByName('cli_id').AsInteger                    := objCliente.CliId; //iCodCliente;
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

      if (objCidade.CidId > 0) then
        ParamByName('cli_cidade').AsInteger              := objCidade.CidId
      else
        ParamByName('cli_cidade').IsNull;

      ParamByName('cli_telefone').AsString               := objCliente.CliTelefone;
      ParamByName('cli_fax').AsString                    := objCliente.CliFax;
      ParamByName('cli_celular').AsString                := objCliente.CliCelular;
      ParamByName('cli_email').AsString                  := objCliente.CliEmail;
      ParamByName('cli_contato').AsString                := EmptyStr;
      ParamByName('cli_dt_cadastro').AsDate              := objCliente.CliDtCadastro;
      ParamByName('cli_dt_nascimento').AsDate            := objCliente.CliDtNascimento;
      ParamByName('cli_status').AsString                 := objCliente.CliStatus;
      ParamByName('cli_limite_credito').AsCurrency       := objCliente.CliLimiteCredito;
      ParamByName('cli_nacionalidade').AsString          := EmptyStr;
      ParamByName('cli_estado_civil').AsString           := EmptyStr;
      ParamByName('cli_profissao').AsString              := EmptyStr;
      ParamByName('cli_editado').AsString                := 'S';
      ParamByName('cli_prazo').AsInteger                 := 30;
      ParamByName('cli_comprador_autorizado_1').AsString := EmptyStr;
      ParamByName('cli_comprador_autorizado_2').AsString := EmptyStr;
      ParamByName('cli_vendedor').AsInteger              := objCliente.CliVendedor;
      ParamByName('cli_regiao').IsNull;
      {'C' - Consumidor final, 'M' - Micro empreendedor, 'I' - Indústria, 'S' - Simples Nacional, 'P' - Produtor Rural, 'N' - Normal}
      ParamByName('cli_regime').AsString                 := TipoCliente;

      ExecSQL;
      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;
    end;
    qryDigisat.Next;
    inc(iCodCliente);
  end;                                                                                                     {iCodCliente -1}
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger, objCliente.CliId, 'TB_CLIENTE');

  FreeAndNil(objCliente);
  FreeAndNil(objCidade);

  with frmImportacaoWgestor do
  begin
    lblImportando.Caption := IntToStr(qryDigisat.RecordCount);
    lblStatus.Caption := 'Status : Importação de Clientes concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE CLIENTES',  mtInformation, [mbOK], 0);
end;

function PesquisaDocumentoPessoa(idPessoa : Integer; tipoDocumento : string) : string;
var
  qry : TFDQuery;
begin
  result := emptystr;
  try
    qry := TFDQuery.Create(nil);
    qry.Connection := DMImportacaoWGestor.conDigisat;
    qry.Transaction := DMImportacaoWGestor.fdtrnsImportacao;

    with qry do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select                                         ');
      SQL.Add('    documento.numero                           ');
      SQL.Add('from documento                                 ');
      SQL.Add('where                                          ');
      SQL.Add('   (                                           ');
      SQL.Add('      (documento.pessoaid = :pessoa_id)        ');
      SQL.Add('   and                                         ');
      SQL.Add('      (documento.tipo = :tipo)                 ');
      SQL.Add('   )                                           ');
      qry.ParamByName('pessoa_id').AsInteger := idPessoa;
      qry.ParamByName('tipo').AsString := tipoDocumento;
      Open;
    end;
  finally
    if (qry.RecordCount > 0) then
      Result := UClassGlobal.TGlobal.GetInstance.RemoveMascara(qry.FieldByName('numero').AsString);

    FreeAndNil(qry);
  end;
end;

procedure ImportarFornecedorDigisat(VersaoDigisat : String);
var
  qryFornecedor, qryDigisat: TFDQuery;
  dtsFornecedor : TdataSource;
  iCodFornecedor : Integer;
  cSql : string;
  objFornecedor : TFornecedor;
  objCidade : TCidade;

begin
  {Inicializando e conectando Querys}
  qryFornecedor := TFDQuery.Create(nil);
  qryFornecedor.Connection := DMBase.fdconBase;
  qryFornecedor.Transaction := DMBase.fdtrnsBase;

  qryDigisat := TFDQuery.Create(nil);
  qryDigisat.Connection := DMImportacaoWGestor.conDigisat;
  qryDigisat.Transaction := DMImportacaoWGestor.fdtrnsImportacao;

  dtsFornecedor := TDataSource.Create(nil);
  dtsFornecedor.DataSet := qryDigisat;
  {Sql}
  cSql := EmptyStr;
  {Inicializando Objeto Fornecedor (Instanciado da Calsse Fornecedor)}
  objFornecedor := TFornecedor.Create;
  objCidade  := TCidade.Create;

  if (VersaoDigisat = 'G4') then
  begin// Sql Fornecedor Geração 4
    cSql :=  'select                                                                                   ' +
             '    fornecedores.codigo,                                                                 ' +
             '    fornecedores.nome,                                                                   ' +
             '    fornecedores.fantasia,                                                               ' +
             '    fornecedores.contato,                                                                ' +
             '    fornecedores.cnpj,                                                                   ' +
             '    fornecedores.cpf,                                                                    ' +
             '    fornecedores.ie,                                                                     ' +
             '    fornecedores.rg,                                                                     ' +
             '    fornecedores.uf,                                                                     ' +
             '    fornecedores.telefone,                                                               ' +
             '    fornecedores.fax,                                                                    ' +
             '    fornecedores.celular,                                                                ' +
             '    fornecedores.dia_acerto,                                                             ' +
             '    fornecedores.ativo,                                                                  ' +
             '    fornecedores.observacoes,                                                            ' +
             '    for_adicionais.email,                                                                ' +
             '    for_adicionais.data_cadastro,                                                        ' +
             '    for_enderecos.endereco,                                                              ' +
             '    for_enderecos.complemento,                                                           ' +
             '    for_enderecos.bairro,                                                                ' +
             '    for_enderecos.numero,                                                                ' +
             '    for_enderecos.cidade,                                                                ' +
             '    for_enderecos.cep                                                                    ' +
             'from fornecedores                                                                        ' +
             '   left outer join for_adicionais on (fornecedores.codigo = for_adicionais.codigo)       ' +
             '   left outer join for_enderecos on (fornecedores.codigo = for_enderecos.codigo)         ' +
             'order by fornecedores.codigo                                                             ' ;
  end
  else
  begin
    //Sql Geração 5
    if (VersaoDigisat = 'G5') then
    begin
      cSql :=  'select                                                                        ' +
               '      pessoa.id,                                                              ' +
               '      pessoa.fisicaid,                                                        ' +
               '      pessoa.clienteid,                                                       ' +
               '      pessoa.juridicaid,                                                      ' +
               '      pessoa.fornecedorid,                                                    ' +
               '      pessoa.ativo,                                                           ' +
               '      pessoa.nome as nome_usuario,                                            ' +
               '      endereco.cep,                                                           ' +
               '      endereco.logradouro,                                                    ' +
               '      endereco.numero,                                                        ' +
               '      endereco.complemento,                                                   ' +
               '      endereco.bairro,                                                        ' +
               '      municipio.nome as nome_municipio,                                       ' +
               '      municipio.codigoibge,                                                   ' +
               '      uf.sigla,                                                               ' +
               '      uf.nome as nome_uf                                                      ' +
               '    from pessoa                                                               ' +
               '      left outer join endereco on (pessoa.id = endereco.pessoaid)             ' +
               '      left outer join municipio on (endereco.municipioid = municipio.id)      ' +
               '      left outer join uf on (municipio.ufid = uf.id)                          ' ;
//               '    where                                                                     ' +
//               '       (                                                                      ' +
//               '          (pessoa.juridicaid > 0)                                             ' +
//               '       )                                                                      ' ;
    end;
  end;

  with qryDigisat do
  begin
    Close;
    SQL.Clear;
    SQL.Text := cSql;
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacaoDigisat.DataSource := nil;
    gridImportacaoDigisat.Columns.Clear;
    qryDigisat.DisableControls;
    gridImportacaoDigisat.DataSource := dtsFornecedor;
    qryDigisat.EnableControls;
    lblImportandoDigisat.Caption := 'Importando';
  end;

  iCodFornecedor := 1;
  qryDigisat.First;

  while not qryDigisat.Eof do
  begin
    //Carregar o objeto
    if (VersaoDigisat = 'G4') then
    begin
      with objFornecedor do
      begin
        ForId := qryDigisat.FieldByName('codigo').AsInteger;

        if (qryDigisat.FieldByName('cpf').AsString <> EmptyStr) then
        begin      //Pessoa física
          ForTipoPessoa := 'F';
          ForCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('cpf').AsString), 0, 14);
          ForIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('rg').AsString), 0, 18);
        end
        else       //Pessoa jurídica
        if (qryDigisat.FieldByName('cnpj').AsString <> EmptyStr) then
        begin
          ForTipoPessoa := 'J';
          ForCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('cnpj').AsString), 0, 14);
          ForIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('ie').AsString), 0, 18);
        end;

        ForRSocialNome     := Trim(Copy(qryDigisat.FieldByName('nome').AsString, 0, 100));
        ForFantasiaApelido := Trim(Copy(qryDigisat.FieldByName('fantasia').AsString, 0, 100));
        ForEndereco        := Trim(Copy(qryDigisat.FieldByName('endereco').AsString, 0, 100));
        ForNumero          := Trim(Copy(qryDigisat.FieldByName('numero').AsString, 0, 10));
        ForComplemento     := Trim(Copy(qryDigisat.FieldByName('complemento').AsString, 0, 20));
        ForCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('cep').AsString), 0, 10));
        ForBairro          := Trim(Copy(qryDigisat.FieldByName('bairro').AsString, 0, 50));

        {Para obter o código correto da cidade}
        if (RetornaCodMunicipioDigisat(qryDigisat.FieldByName('cidade').AsString) = EmptyStr) then
        begin
          ForObservacao := Copy(qryDigisat.FieldByName('cidade').AsString, 0, 100);
        end
        else
        begin
          objCidade.CidId := UClassImportacaoWGestor.RetornaMeuCodigoCidade(RetornaCodMunicipioDigisat(qryDigisat.FieldByName('cidade').AsString));
          ForObservacao   := Trim(Copy(qryDigisat.FieldByName('observacoes').AsString, 0, 100));
        end;

        ForTelefone     := Trim(Copy(qryDigisat.FieldByName('telefone').AsString, 0, 20));
        ForFax          := Trim(Copy(qryDigisat.FieldByName('fax').AsString, 0, 20));
        ForCelular      := Trim(Copy(qryDigisat.FieldByName('celular').AsString, 0, 20));
        ForEmail        := EmptyStr;
        ForContato      := EmptyStr;

        if (qryDigisat.FieldByName('data_cadastro').AsDateTime > 0) then
          ForDtCadastro := qryDigisat.FieldByName('data_cadastro').AsDateTime
        else
          ForDtCadastro := getNow;

        if (qryDigisat.FieldByName('ativo').AsInteger <> 0) then
          ForStatus := 'A'
        else
          ForStatus := 'I';
      end;
    end
    else
    begin
      if (VersaoDigisat = 'G5') then
      begin
        //if (qryDigisat.FieldByName('juridicaid').AsInteger > 0) then
        begin
          with objFornecedor do
          begin
            ForId := qryDigisat.FieldByName('clienteid').AsInteger;

            if (qryDigisat.FieldByName('fisicaid').AsInteger > 0) then
            begin      //Pessoa física
              ForTipoPessoa := 'F';
              ForCnpjCpf    := Copy(PesquisaDocumentoPessoa(qryDigisat.FieldByName('id').AsInteger, 'Cpf'), 0, 14);
              ForIeRg       := Copy(PesquisaDocumentoPessoa(qryDigisat.FieldByName('id').AsInteger, 'Rm'), 0, 18);
            end
            else       //Pessoa jurídica
            //if (qryDigisat.FieldByName('juridicaid').AsInteger > 0) then
            begin
              ForTipoPessoa := 'J';
              ForCnpjCpf    := Copy(PesquisaDocumentoPessoa(qryDigisat.FieldByName('id').AsInteger, 'Cnpj'), 0, 14);
              ForIeRg       := Copy(PesquisaDocumentoPessoa(qryDigisat.FieldByName('id').AsInteger, 'Ie'), 0, 18);
            end;

            ForRSocialNome     := UpperCase(Trim(Copy(qryDigisat.FieldByName('nome_usuario').AsString, 0, 100)));
            ForFantasiaApelido := UpperCase(Trim(Copy(qryDigisat.FieldByName('nome_usuario').AsString, 0, 100)));
            ForEndereco        := UpperCase(Trim(Copy(qryDigisat.FieldByName('logradouro').AsString, 0, 100)));
            ForNumero          := Trim(Copy(qryDigisat.FieldByName('numero').AsString, 0, 10));
            ForComplemento     := UpperCase(Trim(Copy(qryDigisat.FieldByName('complemento').AsString, 0, 20)));
            ForCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('cep').AsString), 0, 10));
            ForBairro          := UpperCase(Trim(Copy(qryDigisat.FieldByName('bairro').AsString, 0, 50)));
            objCidade.CidId    := UClassImportacaoWGestor.RetornaMeuCodigoCidade(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryDigisat.FieldByName('codigoibge').AsString));

//            ForTelefone     := Trim(Copy(qryDigisat.FieldByName('telefone').AsString, 0, 20));
//            ForFax          := Trim(Copy(qryDigisat.FieldByName('fax').AsString, 0, 20));
//            ForCelular      := Trim(Copy(qryDigisat.FieldByName('celular').AsString, 0, 20));
            ForEmail        := EmptyStr;
            ForContato      := EmptyStr;

//            if (qryDigisat.FieldByName('data_cadastro').AsDateTime > 0) then
//              ForDtCadastro := qryDigisat.FieldByName('data_cadastro').AsDateTime
//            else
              ForDtCadastro := getNow;

//            if (qryDigisat.FieldByName('ativo').AsInteger <> 0) then
              ForStatus := 'A';
//            else
//              ForStatus := 'I';
          end;
        end;
        //else
         // qryDigisat.Next;
      end;
    end;

    with qryFornecedor do
    begin
      Close;
      SQL.Clear;
      SQL.Add('update or insert into TB_FORNECEDOR (FOR_EMPRESA, FOR_ID, FOR_TIPO_PESSOA, FOR_RSOCIAL_NOME, FOR_FANTASIA_APELIDO,    ');
      SQL.Add('                                 FOR_CNPJ_CPF, FOR_IE_RG, FOR_ENDERECO, FOR_BAIRRO,                                   ');
      SQL.Add('                                 FOR_CIDADE, FOR_CEP, FOR_TELEFONE, FOR_FAX, FOR_CELULAR, FOR_EMAIL, FOR_CONTATO,     ');
      SQL.Add('                                 FOR_OBSERVACAO, FOR_DT_CADASTRO, FOR_STATUS)                                         ');
      SQL.Add('values (:FOR_EMPRESA, :FOR_ID, :FOR_TIPO_PESSOA, :FOR_RSOCIAL_NOME, :FOR_FANTASIA_APELIDO, :FOR_CNPJ_CPF, :FOR_IE_RG, ');
      SQL.Add('        :FOR_ENDERECO,  :FOR_BAIRRO, :FOR_CIDADE, :FOR_CEP, :FOR_TELEFONE, :FOR_FAX,                                  ');
      SQL.Add('        :FOR_CELULAR, :FOR_EMAIL, :FOR_CONTATO, :FOR_OBSERVACAO, :FOR_DT_CADASTRO, :FOR_STATUS)                       ');
      SQL.Add('matching (FOR_EMPRESA, FOR_ID)'                                                                                        );
      ParamByName('FOR_EMPRESA').AsInteger         := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;
      ParamByName('FOR_ID').AsInteger              := objFornecedor.ForId; 
      ParamByName('FOR_TIPO_PESSOA').AsString      := objFornecedor.ForTipoPessoa;
      ParamByName('FOR_RSOCIAL_NOME').AsString     := objFornecedor.ForRSocialNome;
      ParamByName('FOR_FANTASIA_APELIDO').AsString := objFornecedor.ForFantasiaApelido;
      ParamByName('FOR_CNPJ_CPF').AsString         := objFornecedor.ForCnpjCpf;
      ParamByName('FOR_IE_RG').AsString            := objFornecedor.ForIeRg;
      ParamByName('FOR_ENDERECO').AsString         := objFornecedor.ForEndereco;
      ParamByName('FOR_BAIRRO').AsString           := objFornecedor.ForBairro;
      ParamByName('FOR_CEP').AsString              := objFornecedor.ForCep;
      ParamByName('FOR_TELEFONE').AsString         := objFornecedor.ForTelefone;
      ParamByName('FOR_FAX').AsString              := objFornecedor.ForFax;
      ParamByName('FOR_CELULAR').AsString          := objFornecedor.ForCelular;

      if (objCidade.CidId > 0) then
        ParamByName('FOR_CIDADE').AsInteger        := objCidade.CidId
      else
        ParamByName('FOR_CIDADE').IsNull;

      ParamByName('FOR_EMAIL').AsString            := objFornecedor.ForEmail;
      ParamByName('FOR_CONTATO').AsString          := objFornecedor.ForContato;
      ParamByName('FOR_OBSERVACAO').AsString       := objFornecedor.ForObservacao;
      ParamByName('FOR_DT_CADASTRO').AsDateTime    := objFornecedor.ForDtCadastro;
      ParamByName('FOR_STATUS').AsString           := objFornecedor.ForStatus;

      ExecSQL;
      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;
    end;

    qryDigisat.Next;
    inc(iCodFornecedor);
  end;
  AtualizaSequencial(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger, objFornecedor.ForId, 'TB_FORNECEDOR');

  FreeAndNil(objFornecedor);
  FreeAndNil(objCidade);

  with frmImportacaoWgestor do
  begin
    lblImportando.Caption := IntToStr(qryDigisat.RecordCount);
    lblStatus.Caption := 'Status : Importação de Fornecedores concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE FORNECEDORES',  mtInformation, [mbOK], 0);
end;

procedure ImportarProdutoDigisat(VersaoDigisat : String);
var
  qryProduto, qryDigisat, qryDuplicidade: TFDQuery;
  dtsProduto : TdataSource;
  vCodMarca, vSequencialBalanca, vSequencialNutricional : Integer;
  cSql : string;
  objProduto : TProduto;
  objProdutoTributo : TProdutoTributo;

begin
  {Inicializando e conectando Querys}
  qryProduto := TFDQuery.Create(nil);
  qryProduto.Connection := DMBase.fdconBase;
  qryProduto.Transaction := DMBase.fdtrnsBase;

  qryDigisat := TFDQuery.Create(nil);
  if (VersaoDigisat = 'SIA') then
  begin
    qryDigisat.Connection := DMImportacaoWGestor.conSIA;
    qryDigisat.Transaction := DMImportacaoWGestor.fdtransSIA;
  end
  else
  begin
    qryDigisat.Connection := DMImportacaoWGestor.conDigisat;
    qryDigisat.Transaction := DMImportacaoWGestor.fdtrnsImportacao;
  end;

  qryDuplicidade := TFDQuery.Create(nil);
  if (VersaoDigisat = 'SIA') then
  begin
    qryDuplicidade.Connection := DMImportacaoWGestor.conSIA;
    qryDuplicidade.Transaction := DMImportacaoWGestor.fdtransSIA;
  end
  else
  begin
    qryDuplicidade.Connection := DMImportacaoWGestor.conDigisat;
    qryDuplicidade.Transaction := DMImportacaoWGestor.fdtrnsImportacao;
  end;

  dtsProduto := TDataSource.Create(nil);
  dtsProduto.DataSet := qryDigisat;

  {Sql}
  cSql := EmptyStr;
  {Inicializando Objeto Produto (Instanciado da Calsse Produto)}
  objProduto := TProduto.Create;
  objProdutoTributo := TProdutoTributo.Create;

  vSequencialBalanca := 0;
  vSequencialNutricional := 0;

  if (VersaoDigisat = 'G4') then
  begin// Sql Produto Geração 4
    cSql :=  'select                                                                              ' +
             '    estoque.codigo,                                                                 ' +
             '    estoque.barras,                                                                 ' +
             '    estoque.nome,                                                                   ' +
             '    estoque.descricao,                                                              ' +
             '    estoque.und_v,                                                                  ' +
             '    estoque.und_c,                                                                  ' +
             '    estoque.qtd,                                                                    ' +
             '    estoque.preco_custo,                                                            ' +
             '    estoque.preco_cons,                                                             ' +
             '    estoque.ativo,                                                                  ' +
             '    estoque.obs,                                                                    ' +
             '    estoque.qtd_minimo,                                                             ' +
             '    estoque.fator,                                                                  ' +
             '    est_adicionais.ncm,                                                             ' +
             '    est_adicionais.ultima_compra,                                                   ' +
             '    est_adicionais.ultima_venda,                                                    ' +
             '    est_adicionais.data_cadastro,                                                   ' +
             '    est_adicionais.tributacao,                                                      ' +
             '    est_adicionais.st,                                                              ' +
             '    est_adicionais.ipi,                                                             ' +
             '    est_adicionais.icms_red,                                                        ' +
             '    est_adicionais.icms_sub,                                                        ' +
             '    est_adicionais.icms,                                                            ' +
             '    est_adicionais.pis_st,                                                          ' +
             '    est_adicionais.pis_base,                                                        ' +
             '    est_adicionais.pis_aliq,                                                        ' +
             '    est_adicionais.cofins_st,                                                       ' +
             '    est_adicionais.cofins_base,                                                     ' +
             '    est_adicionais.cofins_aliq,                                                     ' +
             '    est_adicionais.csosn,                                                           ' +
             '    est_adicionais.pis_st_entrada,                                                  ' +
             '    est_adicionais.pis_base_entrada,                                                ' +
             '    est_adicionais.pis_aliq_entrada,                                                ' +
             '    est_adicionais.cofins_st_entrada,                                               ' +
             '    est_adicionais.cofins_base_entrada,                                             ' +
             '    est_adicionais.cofins_aliq_entrada,                                             ' +
             '    est_adicionais.stipi                                                            ' +
             'from estoque                                                                        ' +
             '   left outer join est_adicionais on (estoque.codigo = est_adicionais.codigo)       ' +
             'order by estoque.codigo                                                             ' ;
  end
  else
  if (VersaoDigisat = 'G5') then
  begin
    //Sql Geração 5
    cSql :=  'select                                                                                                           ' +
             '    produtoempresa.quantidade,                                                                                   ' +
             '    produtoeservico.id,                                                                                          ' +
             '    produtoeservico.codigointerno,                                                                               ' +
             '    produtoeservico.descricao,                                                                                   ' +
             '    produtoeservicoempresa.precovenda,                                                                           ' +
             '    produtoeservicoempresa.precocusto,                                                                           ' +
             '    produtoeservicoempresa.precocustomedio,                                                                      ' +
             '    produto.codigobarra,                                                                                         ' +
             '    codigofiscaltributario.numero,                                                                               ' +
             '    produtoeservico.id                                                                                           ' +
             '    from produtoeservico                                                                                         ' +
             '       left outer join produtoeservicoempresa on (produtoeservico.id = produtoeservicoempresa.produtoeservicoid) ' +
             '       left outer join produto on (produtoeservico.produtoid = produto.id)                                       ' +
             '       left outer join codigofiscaltributario on (produtoeservico.ncmid = codigofiscaltributario.id)             ' +
             '       left outer join produtoempresa on (produtoempresa.id = produtoeservico.id)                                ' +
             '    order by produtoeservico.codigointerno                                                                       ' ;
  end
  else
  if (VersaoDigisat = 'SIA') then
  begin
    cSql :=  'select                                                               ' +
             '    produto.CODITEM,                                                 ' +
             '    produto.GRUPO,                                                   ' +
             '    produto.DESCRICAO,                                               ' +
             '    produto.ABREVIA,                                                 ' +
             '    produto.CUSTO,                                                   ' +
             '    produto.MVA,                                                     ' +
             '    produto.UNITARIO,                                                ' +
             '    produto.BALANCA,                                                 ' +
             '    produto.TECLA,                                                   ' +
             '    produto.ALIQUOTA,                                                ' +
             '    produto.UNIDADE,                                                 ' +
             '    produto.CST,                                                     ' +
             '    produto.CF,                                                      ' +
             '    produto.ALIQUOTAIPI,                                             ' +
             '    produto.ALIQUOTASAIDA,                                           ' +
             '    produto.ICMS,                                                    ' +
             '    produto.IPI,                                                     ' +
             '    produto.CODBARRA,                                                ' +
             '    produto.NCM,                                                     ' +
             '    produto.PISCOFINS,                                               ' +
             '    produto.ATIVO,                                                   ' +
             '    produto.CUSTOMEDIO,                                              ' +
             '    produto.PIS,                                                     ' +
             '    produto.PISVENDAS,                                               ' +
             '    produto.COFINSVENDAS,                                            ' +
             '    produto.CSTIPI,                                                  ' +
             '    produto.CSTIPIVENDAS,                                            ' +
             '    produto.COFINS,                                                  ' +
             '    produto.CSOSN,                                                   ' +
             '    produto.CEST,                                                    ' +
             '    estoques.QTD                                                     ' +
             'FROM                                                                 ' +
             '    estoques                                                         ' +
             'LEFT OUTER JOIN produto ON (estoques.ID_PRODUTO = produto.CODITEM)   ' +
             'ORDER BY                                                             ' +
             '    produto.CODITEM                                                  ' ;
  end
  else
  if (VersaoDigisat = 'DJ') then
  begin
    cSql :=  'select                          ' +
             '    produto.codproduto,         ' +
             '    produto.codbarras,          ' +
             '    produto.descricao,          ' +
             '    produto.un,                 ' +
             '    produto.preco_venda,        ' +
             '    produto.qtd_estoque         ' +
             'from produto                    ' ;
  end;


  with qryDigisat do
  begin
    Close;
    SQL.Clear;
    SQL.Text := cSql;
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacaoDigisat.DataSource := nil;
    gridImportacaoDigisat.Columns.Clear;
    qryDigisat.DisableControls;
    gridImportacaoDigisat.DataSource := dtsProduto;
    qryDigisat.EnableControls;
    lblImportandoDigisat.Caption := 'Importando';
  end;

  qryDigisat.First;

  while not qryDigisat.Eof do
  begin
    //Carregar o objeto
    if (VersaoDigisat = 'G4') then
    begin
      with objProduto do
      begin
        PrdID := qryDigisat.FieldByName('codigo').AsInteger;

        if (qryDigisat.FieldByName('ativo').AsInteger <> 0) then
          PrdStatus := 'A'
        else
          PrdStatus := 'I';

        PrdDescricao       := Trim(Copy(qryDigisat.FieldByName('nome').AsString, 0, 100));
        PrdGrupo           := 1;
        PrdMarca           := 1;
        if (qryDigisat.FieldByName('und_c').AsString <> EmptyStr) then
          PrdUNCompra      := Trim(Copy(qryDigisat.FieldByName('und_c').AsString, 0, 3))
        else
          PrdUNCompra      := 'UN';

        if (qryDigisat.FieldByName('und_v').AsString <> EmptyStr) then
          PrdUNVenda       := Trim(Copy(qryDigisat.FieldByName('und_v').AsString, 0, 3))
        else
          PrdUNVenda       := 'UN';

        PrdPrecoCusto      := qryDigisat.FieldByName('preco_custo').AsCurrency;
        PrdPrecoVenda      := qryDigisat.FieldByName('preco_cons').AsCurrency;
        PrdNCM             := Trim(Copy(qryDigisat.FieldByName('ncm').AsString, 0, 8));
        PrdCodBarras       := qryDigisat.FieldByName('barras').Asstring;
        PrdControlaEstoque := 'S';
        PrdEstoqueMinimo   := qryDigisat.FieldByName('qtd_minimo').AsCurrency;
        PrdEstoque         := qryDigisat.FieldByName('qtd').AsCurrency;

        if ((qryDigisat.FieldByName('fator').AsString <> EmptyStr)) and
           (not (qryDigisat.FieldByName('fator').IsNull)) and
           ((qryDigisat.FieldByName('fator').AsString <> 'Nulo')) and
           ((qryDigisat.FieldByName('fator').AsString <> 'NULO')) then
          PrdCaixaMaster   := StrtoCurr(UClassGlobal.TGlobal.GetInstance.RetornaNumerosString(qryDigisat.FieldByName('fator').AsString));

        PrdTipoProduto     := 'N';
        { Fazer o pesável
        if (qryDigisat.FieldByName('data_cadastro').AsDateTime > 0) then
          ForDtCadastro := qryDigisat.FieldByName('data_cadastro').AsDateTime
        else
          ForDtCadastro := getNow;}

        PrdPercentualComissao := 0;
        PrdCalculaComissao := 'S';
        PrdAplicaDesconto := 'S';
        PrdCalculaComissao := 'S';

         {Tributação}
        case (AnsiIndexStr((qryDigisat.FieldByName('st').AsString), ['000', '040','060'])) of
          0 :
          begin
            objProdutoTributo.PrdtIcmsCst := '00';
            objProdutoTributo.PrdtTributacaoECF := 'T';
            objProdutoTributo.PrdtIcmsCsosn := '102';
          end;
          1 :
          begin
            objProdutoTributo.PrdtIcmsCst := '40';
            objProdutoTributo.PrdtTributacaoECF := 'I';
            objProdutoTributo.PrdtIcmsCsosn := '103';
          end;
          2 :
          begin
            objProdutoTributo.PrdtIcmsCst := '60';
            objProdutoTributo.PrdtTributacaoECF := 'F';
            objProdutoTributo.PrdtIcmsCsosn := '500';
          end;
        end;

        objProdutoTributo.PrdtProduto        := qryDigisat.FieldByName('codigo').AsInteger;
        objProdutoTributo.PrdtTipoProduto    := '00';
        objProdutoTributo.PrdtIcmsOrigem     := '0';
        objProdutoTributo.PrdtIpiCst         := '53';
        objProdutoTributo.PrdtIpiAliq        := qryDigisat.FieldByName('ipi').AsCurrency;
        objProdutoTributo.PrdtIcmsRedBC      := qryDigisat.FieldByName('icms_red').AsCurrency;
        objProdutoTributo.PrdtIcmsStRedBC    := qryDigisat.FieldByName('icms_sub').AsCurrency;
        objProdutoTributo.PrdtIcmsAliq       := qryDigisat.FieldByName('icms').AsCurrency;
        objProdutoTributo.PrdtPisCstEnt      := qryDigisat.FieldByName('pis_st').AsString;
        objProdutoTributo.PrdtPisAliqEnt     := qryDigisat.FieldByName('pis_aliq_entrada').AsCurrency;
        objProdutoTributo.PrdtPisCstSai      := qryDigisat.FieldByName('pis_st').AsString;
        objProdutoTributo.PrdtPisAliqSai     := qryDigisat.FieldByName('pis_aliq').AsCurrency;
        objProdutoTributo.PrdtConfinsCstEnt  := qryDigisat.FieldByName('cofins_st_entrada').AsString;
        objProdutoTributo.PrdtConfinsAliqEnt := qryDigisat.FieldByName('cofins_aliq_entrada').AsCurrency;
        objProdutoTributo.PrdtConfinsCstSai  := qryDigisat.FieldByName('cofins_st').AsString;
        objProdutoTributo.PrdtConfinsAliqSai := qryDigisat.FieldByName('cofins_aliq').AsCurrency;
      end;
    end
    else
    if (VersaoDigisat = 'G5') then
    begin
      with objProduto do
      begin
        PrdID := qryDigisat.FieldByName('codigointerno').AsInteger;

          //if (qryDigisat.FieldByName('ativo').AsInteger <> 0) then
            PrdStatus := 'A';
  //          else
  //            PrdStatus := 'I';

          PrdDescricao       := UClassGlobal.TGlobal.GetInstance.SubstituirCaracterEspecial(UpperCase(Trim(Copy(qryDigisat.FieldByName('descricao').AsString, 0, 100))), False);
          PrdGrupo           := 1;
          PrdMarca           := 1;
  //          if (qryDigisat.FieldByName('und_c').AsString <> EmptyStr) then
  //            PrdUNCompra      := Trim(Copy(qryDigisat.FieldByName('und_c').AsString, 0, 3))
  //          else
            PrdUNCompra      := 'UN';

  //          if (qryDigisat.FieldByName('und_v').AsString <> EmptyStr) then
  //            PrdUNVenda       := Trim(Copy(qryDigisat.FieldByName('und_v').AsString, 0, 3))
  //          else
            PrdUNVenda       := 'UN';

          PrdPrecoCusto      := qryDigisat.FieldByName('precocusto').AsCurrency;
          PrdPrecoVenda      := qryDigisat.FieldByName('precovenda').AsCurrency;
          PrdNCM             := Trim(Copy(qryDigisat.FieldByName('numero').AsString, 0, 8));
          PrdCodBarras       := qryDigisat.FieldByName('codigointerno').Asstring;
          PrdControlaEstoque := 'S';
          PrdEstoqueMinimo   := 1; //qryDigisat.FieldByName('qtd_minimo').AsCurrency;
          PrdEstoque         := qryDigisat.FieldByName('quantidade').AsCurrency;

  //          if ((qryDigisat.FieldByName('fator').AsString <> EmptyStr)) and
  //             (not (qryDigisat.FieldByName('fator').IsNull)) and
  //             ((qryDigisat.FieldByName('fator').AsString <> 'Nulo')) and
  //             ((qryDigisat.FieldByName('fator').AsString <> 'NULO')) then
  //            PrdCaixaMaster   := StrtoCurr(UClassGlobal.TGlobal.GetInstance.RetornaNumerosString(qryDigisat.FieldByName('fator').AsString));

          PrdTipoProduto     := 'N';
          { Fazer o pesável
          if (qryDigisat.FieldByName('data_cadastro').AsDateTime > 0) then
            ForDtCadastro := qryDigisat.FieldByName('data_cadastro').AsDateTime
          else
            ForDtCadastro := getNow;}

          PrdPercentualComissao := 0;
          PrdCalculaComissao := 'S';
          PrdAplicaDesconto := 'S';
          PrdCalculaComissao := 'S';

          {Tributação}
          objProdutoTributo.PrdtIcmsCst        := '60';
          objProdutoTributo.PrdtTributacaoECF  := 'F';
          objProdutoTributo.PrdtIcmsCsosn      := '500';
          objProdutoTributo.PrdtProduto        := qryDigisat.FieldByName('codigointerno').AsInteger;
          objProdutoTributo.PrdtTipoProduto    := '00';
          objProdutoTributo.PrdtIcmsOrigem     := '0';
          objProdutoTributo.PrdtIpiCst         := '53';
          objProdutoTributo.PrdtIpiAliq        := 0;
          objProdutoTributo.PrdtIcmsRedBC      := 0;
          objProdutoTributo.PrdtIcmsStRedBC    := 0;
          objProdutoTributo.PrdtIcmsAliq       := 0;
          objProdutoTributo.PrdtPisCstEnt      := '01';
          objProdutoTributo.PrdtPisAliqEnt     := 1.65;
          objProdutoTributo.PrdtPisCstSai      := '01';
          objProdutoTributo.PrdtPisAliqSai     := 7.6;
          objProdutoTributo.PrdtConfinsCstEnt  := '01';
          objProdutoTributo.PrdtConfinsAliqEnt := 1.65;
          objProdutoTributo.PrdtConfinsCstSai  := '01';
          objProdutoTributo.PrdtConfinsAliqSai := 7.6;

      end;
    end
    else
    if (VersaoDigisat = 'SIA') then
    begin
      with objProduto do
      begin
        PrdID := qryDigisat.FieldByName('CODITEM').AsInteger;

        if (qryDigisat.FieldByName('ATIVO').AsString <> 'N') then
          PrdStatus := 'A'
        else
          PrdStatus := 'I';

        PrdDescricao       := Trim(Copy(qryDigisat.FieldByName('DESCRICAO').AsString, 0, 100));
        PrdGrupo           := qryDigisat.FieldByName('GRUPO').AsInteger;
        PrdMarca           := 1;

        if (qryDigisat.FieldByName('UNIDADE').AsString <> EmptyStr) then
        begin
          PrdUNCompra      := Trim(Copy(qryDigisat.FieldByName('UNIDADE').AsString, 0, 3));
          PrdUNVenda       := Trim(Copy(qryDigisat.FieldByName('UNIDADE').AsString, 0, 3));
        end
        else
        begin
          PrdUNCompra      := 'UN';
          PrdUNVenda      := 'UN';
        end;

        PrdPrecoCusto      := qryDigisat.FieldByName('CUSTO').AsCurrency;
        PrdPrecoVenda      := qryDigisat.FieldByName('UNITARIO').AsCurrency;
        PrdNCM             := Trim(Copy(qryDigisat.FieldByName('NCM').AsString, 0, 8));
        PrdCodBarras       := qryDigisat.FieldByName('CODBARRA').Asstring;
        PrdControlaEstoque := 'S';
        //PrdEstoqueMinimo   := qryDigisat.FieldByName('qtd_minimo').AsCurrency;
        PrdEstoque         := qryDigisat.FieldByName('QTD').AsCurrency;


        PrdTipoProduto     := 'N';
        { Fazer o pesável
        if (qryDigisat.FieldByName('data_cadastro').AsDateTime > 0) then
          ForDtCadastro := qryDigisat.FieldByName('data_cadastro').AsDateTime
        else
          ForDtCadastro := getNow;}

        PrdPercentualComissao := 0;
        PrdCalculaComissao := 'S';
        PrdAplicaDesconto := 'S';
        PrdCalculaComissao := 'S';

         {Tributação}
        case (AnsiIndexStr((qryDigisat.FieldByName('CST').AsString), ['000', '040','060'])) of
          0 :
          begin
            objProdutoTributo.PrdtIcmsCst := '00';
            objProdutoTributo.PrdtTributacaoECF := 'T';
            objProdutoTributo.PrdtIcmsCsosn := '102';
          end;
          1 :
          begin
            objProdutoTributo.PrdtIcmsCst := '40';
            objProdutoTributo.PrdtTributacaoECF := 'I';
            objProdutoTributo.PrdtIcmsCsosn := '103';
          end;
          2 :
          begin
            objProdutoTributo.PrdtIcmsCst := '60';
            objProdutoTributo.PrdtTributacaoECF := 'F';
            objProdutoTributo.PrdtIcmsCsosn := '500';
          end;
        end;

        objProdutoTributo.PrdtProduto        := qryDigisat.FieldByName('CODITEM').AsInteger;
        objProdutoTributo.PrdtTipoProduto    := '00';
        objProdutoTributo.PrdtIcmsOrigem     := '0';
        objProdutoTributo.PrdtIpiCst         := '53';
        objProdutoTributo.PrdtIpiAliq        := qryDigisat.FieldByName('ALIQUOTAIPI').AsCurrency;
        //objProdutoTributo.PrdtIcmsRedBC      := qryDigisat.FieldByName('icms_red').AsCurrency;
        //objProdutoTributo.PrdtIcmsStRedBC    := qryDigisat.FieldByName('icms_sub').AsCurrency;
        objProdutoTributo.PrdtIcmsAliq       := qryDigisat.FieldByName('ICMS').AsCurrency;
        //if () then

        objProdutoTributo.PrdtPisCstEnt      := qryDigisat.FieldByName('PIS').AsString;

        if (qryDigisat.FieldByName('PIS').AsString <> EmptyStr) then
          objProdutoTributo.PrdtPisAliqEnt     := qryDigisat.FieldByName('PIS').AsCurrency;

        objProdutoTributo.PrdtPisCstSai      := qryDigisat.FieldByName('ALIQUOTASAIDA').AsString;

        if (qryDigisat.FieldByName('PISVENDAS').AsString <> EmptyStr) then
          objProdutoTributo.PrdtPisAliqSai     := qryDigisat.FieldByName('PISVENDAS').AsCurrency;
        //objProdutoTributo.PrdtConfinsCstEnt  := qryDigisat.FieldByName('cofins_st_entrada').AsString;

        if (qryDigisat.FieldByName('COFINS').AsString <> EmptyStr) then
          objProdutoTributo.PrdtConfinsAliqEnt := qryDigisat.FieldByName('COFINS').AsCurrency;
        //objProdutoTributo.PrdtConfinsCstSai  := qryDigisat.FieldByName('cofins_st').AsString;

        if (qryDigisat.FieldByName('COFINSVENDAS').AsString <> EmptyStr) then
          objProdutoTributo.PrdtConfinsAliqSai := qryDigisat.FieldByName('COFINSVENDAS').AsCurrency;
      end;
    end
    else
    if (VersaoDigisat = 'DJ') then
    begin
      with objProduto do
      begin
        PrdID := qryDigisat.FieldByName('id').AsInteger;
        PrdStatus := 'A';
        PrdDescricao       := UClassGlobal.TGlobal.GetInstance.SubstituirCaracterEspecial(UpperCase(Trim(Copy(qryDigisat.FieldByName('descricao').AsString, 0, 100))), False);
        PrdGrupo           := 1;
        PrdMarca           := 1;
        PrdUNCompra        := 'UN';
        PrdUNVenda         := 'UN';
        PrdPrecoVenda      := qryDigisat.FieldByName('preco_venda').AsCurrency;
        PrdCodBarras       := qryDigisat.FieldByName('codbarras').Asstring;
        PrdControlaEstoque := 'S';
        PrdEstoqueMinimo   := 1; //qryDigisat.FieldByName('qtd_minimo').AsCurrency;
        PrdEstoque         := qryDigisat.FieldByName('qtd_estoque').AsCurrency;
        PrdTipoProduto        := 'N';
        PrdPercentualComissao := 0;
        PrdCalculaComissao    := 'S';
        PrdAplicaDesconto     := 'S';
        PrdCalculaComissao    := 'S';

        {Tributação}
        objProdutoTributo.PrdtIcmsCst        := '60';
        objProdutoTributo.PrdtTributacaoECF  := 'F';
        objProdutoTributo.PrdtIcmsCsosn      := '500';
        objProdutoTributo.PrdtProduto        := qryDigisat.FieldByName('id').AsInteger;
        objProdutoTributo.PrdtTipoProduto    := '00';
        objProdutoTributo.PrdtIcmsOrigem     := '0';
        objProdutoTributo.PrdtIpiCst         := '53';
        objProdutoTributo.PrdtIpiAliq        := 0;
        objProdutoTributo.PrdtIcmsRedBC      := 0;
        objProdutoTributo.PrdtIcmsStRedBC    := 0;
        objProdutoTributo.PrdtIcmsAliq       := 0;
        objProdutoTributo.PrdtPisCstEnt      := '01';
        objProdutoTributo.PrdtPisAliqEnt     := 1.65;
        objProdutoTributo.PrdtPisCstSai      := '01';
        objProdutoTributo.PrdtPisAliqSai     := 7.6;
        objProdutoTributo.PrdtConfinsCstEnt  := '01';
        objProdutoTributo.PrdtConfinsAliqEnt := 1.65;
        objProdutoTributo.PrdtConfinsCstSai  := '01';
        objProdutoTributo.PrdtConfinsAliqSai := 7.6;
      end;
    end;

    with qryProduto do
    begin
      Close;
      SQL.Clear;
      SQL.Add('update or insert into tb_produto(PRD_EMPRESA, PRD_ID, PRD_STATUS, PRD_DESCRICAO, PRD_GRUPO,                    ');
      SQL.Add('                                 PRD_MARCA, PRD_UN_COMPRA, PRD_PRECO_CUSTO, PRD_UN_VENDA, PRD_LUCRO,           ');
      SQL.Add('                                 PRD_PRECO_VENDA, PRD_NCM, PRD_PESO_LIQUIDO, PRD_PESO_BRUTO,                   ');
      SQL.Add('                                 PRD_CONTROLA_ESTOQUE, PRD_ESTOQUE_MINIMO, PRD_TIPO_PRODUTO,                   ');
      SQL.Add('                                 PRD_COMISSAO_PERC, PRD_CALCULA_COMISSAO, PRD_EDITADO, PRD_APLICA_DESCONTO,    ');
      SQL.Add('                                 PRD_ESTOQUE_MINIMO_NF, PRD_DT_CADASTRO, PRD_CAIXA_MASTER)                     ');
      SQL.Add('values (:PRD_EMPRESA, :PRD_ID, :PRD_STATUS,  :PRD_DESCRICAO, :PRD_GRUPO, :PRD_MARCA,                           ');
      SQL.Add('        :PRD_UN_COMPRA, :PRD_PRECO_CUSTO, :PRD_UN_VENDA, :PRD_LUCRO, :PRD_PRECO_VENDA, :PRD_NCM,               ');
      SQL.Add('        :PRD_PESO_LIQUIDO, :PRD_PESO_BRUTO, :PRD_CONTROLA_ESTOQUE, :PRD_ESTOQUE_MINIMO, :PRD_TIPO_PRODUTO,     ');
      SQL.Add('        :PRD_COMISSAO_PERC, :PRD_CALCULA_COMISSAO, :PRD_EDITADO, :PRD_APLICA_DESCONTO,                         ');
      SQL.Add('        :PRD_ESTOQUE_MINIMO_NF, :PRD_DT_CADASTRO, :PRD_CAIXA_MASTER)                                           ');
      SQL.Add('matching (PRD_EMPRESA, PRD_ID)'                                                                                 );
      ParamByName('PRD_EMPRESA').AsInteger            := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;
      ParamByName('PRD_ID').AsInteger                 := objProduto.PrdID;
      ParamByName('PRD_STATUS').AsString              := objProduto.PrdStatus;
      ParamByName('PRD_DESCRICAO').AsString           := objProduto.PrdDescricao;
      ParamByName('PRD_GRUPO').AsInteger              := objProduto.PrdGrupo;
      ParamByName('PRD_MARCA').AsInteger              := objProduto.PrdMarca;
      ParamByName('PRD_UN_COMPRA').AsString           := objProduto.PrdUNCompra;
      ParamByName('PRD_PRECO_CUSTO').AsCurrency       := objProduto.PrdPrecoCusto;
      ParamByName('PRD_UN_VENDA').AsString            := objProduto.PrdUNVenda;

      if (objProduto.PrdPrecoCusto > 0) then
        ParamByName('PRD_LUCRO').AsCurrency           := (Frac(objProduto.PrdPrecoVenda / objProduto.PrdPrecoCusto)) * 100
      else
        ParamByName('PRD_LUCRO').AsCurrency           := 0;

      ParamByName('PRD_PRECO_VENDA').AsCurrency       := objProduto.PrdPrecoVenda;
      ParamByName('PRD_NCM').AsString                 := objProduto.PrdNCM;
      ParamByName('PRD_PESO_LIQUIDO').IsNull;
      ParamByName('PRD_PESO_BRUTO').IsNull;
      ParamByName('PRD_CONTROLA_ESTOQUE').AsString    := objProduto.PrdControlaEstoque;
      ParamByName('PRD_ESTOQUE_MINIMO').AsCurrency    := objProduto.PrdEstoqueMinimo;
      ParamByName('PRD_CAIXA_MASTER').AsCurrency      := objProduto.PrdCaixaMaster;
      ParamByName('PRD_TIPO_PRODUTO').AsString        := objProduto.PrdTipoProduto;
      ParamByName('PRD_COMISSAO_PERC').AsCurrency     := objProduto.PrdPercentualComissao;
      ParamByName('PRD_CALCULA_COMISSAO').AsString    := objProduto.PrdCalculaComissao;
      ParamByName('PRD_EDITADO').AsString             := 'S';
      ParamByName('PRD_APLICA_DESCONTO').AsString     := 'S';
      ParamByName('PRD_ESTOQUE_MINIMO_NF').AsCurrency := 1;
      ParamByName('PRD_DT_CADASTRO').AsDateTime       := now;

      ExecSQL;
      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;
    end;

    if (VersaoDigisat = 'G5') then
    begin
      if (ObterQuantidadeRegistros(IntToStr(objProduto.PrdID)) = 1) then
      begin
        {Inclusão dos Códigos de Barras}
        if (objProduto.PrdCodBarras <> EmptyStr) then
          UClassImportacaoProduto.IncluirCodigosBarras(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger,
                                                       objProduto.PrdID, objProduto.PrdCodBarras, '1', 'S', DMBase.fdtrnsBase);
        {Inclusão da tributação}
        UClassImportacaoProduto.IncluirTributacaoProduto(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger, objProdutoTributo, DMBase.fdtrnsBase);

        {Inclusão do estoque REAL}
        UClassImportacaoProduto.IncluirMovimentacaoImportacaoProduto(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger,
                                                       objProduto.PrdID, objProduto.PrdEstoque,
                                                       'IMPORTAÇÃO DE DADOS COM INCLUSÃO DE LINHA DE INVENTÁRIO', DMBase.fdtrnsBase);

        {Inclusão do estoque FISCAL}
        UClassImportacaoProduto.IncluirMovimentacaoImportacaoProdutoNF(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger,
                                                       objProduto.PrdID, objProduto.PrdEstoque,
                                                       'IMPORTAÇÃO DE DADOS COM INCLUSÃO DE LINHA DE INVENTÁRIO', DMBase.fdtrnsBase);
      end;
    end
    else
    begin
      {Inclusão dos Códigos de Barras}
      if (objProduto.PrdCodBarras <> EmptyStr) then
        UClassImportacaoProduto.IncluirCodigosBarras(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger,
                                                     objProduto.PrdID, objProduto.PrdCodBarras, '1', 'S', DMBase.fdtrnsBase);
      {Inclusão da tributação}
      UClassImportacaoProduto.IncluirTributacaoProduto(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger, objProdutoTributo, DMBase.fdtrnsBase);

      {Inclusão do estoque REAL}
      UClassImportacaoProduto.IncluirMovimentacaoImportacaoProduto(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger,
                                                     objProduto.PrdID, objProduto.PrdEstoque,
                                                     'IMPORTAÇÃO DE DADOS COM INCLUSÃO DE LINHA DE INVENTÁRIO', DMBase.fdtrnsBase);

      {Inclusão do estoque FISCAL}
      UClassImportacaoProduto.IncluirMovimentacaoImportacaoProdutoNF(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger,
                                                     objProduto.PrdID, objProduto.PrdEstoque,
                                                     'IMPORTAÇÃO DE DADOS COM INCLUSÃO DE LINHA DE INVENTÁRIO', DMBase.fdtrnsBase);
    end;

    qryDigisat.Next;
  end;

  UClassImportacaoDados.AtualizaSequencial(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger, objProduto.PrdID, 'TB_PRODUTO');

  FreeAndNil(objProduto);
  FreeAndNil(objProdutoTributo);

  with frmImportacaoWgestor do
  begin
    lblImportando.Caption := IntToStr(qryDigisat.RecordCount);
    lblStatus.Caption := 'Status : Importação de Produtos concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE PRODUTOS',  mtInformation, [mbOK], 0);
end;

procedure ImportarGrupoSIA;
var
  qryGrupo, qryWGestor: TFDQuery;
  dtsGrupo : TdataSource;
begin
  qryGrupo := TFDQuery.Create(nil);
  qryGrupo.Connection := DMBase.fdconBase;
  qryGrupo.Transaction := DMBase.fdtrnsBase;

  qryWGestor := TFDQuery.Create(nil);
  qryWGestor.Connection := DMImportacaoWGestor.conSIA;

  dtsGrupo := TDataSource.Create(nil);
  dtsGrupo.DataSet := qryWGestor;

  with qryWGestor do
  begin
    Close;            //sql do grupo
    SQL.Clear;
    SQL.Text := 'SELECT CODGRUPO, NOMEGRUPO ' +
                'FROM GRUPO                 ' +
                'ORDER BY CODGRUPO';
    Open();
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacao.DataSource := nil;
    gridImportacao.Columns.Clear;
    qryWGestor.DisableControls;
    gridImportacao.DataSource := dtsGrupo;
    qryWGestor.EnableControls;
    lblImportando.Caption := 'Importando';
  end;

  qryWGestor.First;

  while not qryWGestor.Eof do
  begin
    with qryGrupo do
    begin
      Close;
      SQL.Clear;
      SQL.Add('update or insert into tb_prod_grupo(pgru_empresa, pgru_id, pgru_descricao)');
      SQL.Add('values (:pgru_empresa, :pgru_id, :pgru_descricao)                         ');
      SQL.Add('matching (pgru_empresa, pgru_id)'                                          );
      ParamByName('pgru_empresa').AsInteger  := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;//recebe empresa que o cadastro abriu.
      ParamByName('pgru_id').AsInteger       := qryWGestor.FieldByName('CODGRUPO').AsInteger;
      ParamByName('pgru_descricao').AsString := Trim(Copy(qryWGestor.FieldByName('NOMEGRUPO').AsString, 0, 100));
      ExecSQL;
      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;
    end;
    qryWGestor.Next;
  end;
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger, qryWGestor.FieldByName('CODGRUPO').AsInteger, 'TB_PROD_GRUPO');
  with frmImportacaoWgestor do
  begin
    lblImportando.Caption := IntToStr(qryWGestor.RecordCount);
    lblStatus.Caption := 'Status : Importação de Grupos Concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE GRUPOS DE PRODUTOS',  mtInformation, [mbOK], 0);
end;

function ObterQuantidadeRegistros(pCodigo : string) : Integer;
var
  qry : TFDQuery;
begin
  result := 0;
  try
    qry := TFDQuery.Create(nil);
    qry.Connection := DMImportacaoWGestor.conDigisat;
    qry.Transaction := DMImportacaoWGestor.fdtrnsImportacao;

    with qry do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select                                          ');
      SQL.Add('    codigointerno id,                           ');
      SQL.Add('    count(codigointerno) qtd                    ');
      SQL.Add('from produtoeservico                            ');
      SQL.Add('where                                           ');
      SQL.Add('   (                                            ');
      SQL.Add('      (produtoeservico.codigointerno = :codigo) ');
      SQL.Add('   )                                            ');
      SQL.Add('group by id                                     ');
      qry.ParamByName('codigo').AsString := pCodigo;
      Open;
    end;
  finally
    if (qry.RecordCount > 0) then
      Result := qry.FieldByName('qtd').AsInteger;

    FreeAndNil(qry);
  end;
end;

end.
