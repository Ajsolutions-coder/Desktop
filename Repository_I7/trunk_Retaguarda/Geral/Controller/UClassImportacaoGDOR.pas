unit UClassImportacaoGDOR;

interface

  uses System.SysUtils, Vcl.Dialogs, Vcl.Forms, firedac.comp.client, Data.DB, System.StrUtils, UClassProduto;

  procedure AbrirConexaoGDOR(Caminho : string);
  procedure CarregarEmpresas;
  procedure Mensagem(QtdRegistros : Integer; Tabela : string);
  function RetornaMeuCodigoCidadePorNome(NomeMunicipio : String) : integer;
  procedure ImportarClienteGDOR();
  procedure ImportarForncedorGDOR();
  procedure ImportarProdutoGDOR;
  procedure ImportarContasReceberGDOR();

implementation

uses UDMImportacaoGDOR, UDMBase, UClassCliente, UClassCidade, UManImportacaoWGestor, UClassGlobal,
  UClassImportacaoWGestor, UClassImportacaoCliente, UClassImportacaoDados, UClassImportacaoProduto, UClassFornecedor,
  UClassImportacaoFornecedor, UClassRecebimento, UClassImportacaoDATAC;

procedure AbrirConexaoGDOR(Caminho : string);
begin
  with DMImportacaoGDOR do
  begin
    try
      conGODR.Params.Values['Database'] := trim(Caminho);
      conGODR.Params.Values['Server'] := DMBase.fdconBase.Params.Values['Server'];
      Link.VendorLib := dmbase.fdlnkBase.VendorLib;
      conGODR.Connected := True;
    except
      ShowMessage('Falha ao concectao ao banco de dados GDOR.');
    end;
    if (conGODR.Connected = true) then
      ShowMessage('Base GDOR conectada com sucesso! - Pronto para iniciar importação.');
  end;
end;

procedure CarregarEmpresas;
begin
  DMImportacaoGDOR.qryEmpresa.Close;
  DMImportacaoGDOR.qryEmpresa.Open();
end;

procedure Mensagem(QtdRegistros : Integer; Tabela : string);
begin
  with frmImportacaoWgestor do
  begin
    lblImportandoGDOR.Caption := IntToStr(QtdRegistros);
    lblStatusGDOR.Caption := 'Status : Importação de ' + Tabela + ' concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE ' + Tabela + '.',  mtInformation, [mbOK], 0);
end;

procedure ImportarClienteGDOR();
var
  qryCliente : TFDQuery;
  dtsCliente : TdataSource;
  objCliente : TCliente;
  objCidade : TCidade;
begin
  {Inicializando e conectando Querys}
  qryCliente := TFDQuery.Create(nil);
  qryCliente.Connection := DMImportacaoGDOR.conGODR;
  qryCliente.Transaction := DMImportacaoGDOR.fdtrnsImportacao;

  dtsCliente := TDataSource.Create(nil);
  dtsCliente.DataSet := qryCliente;

  {Inicializando Objeto Cliente (Instanciado da Classe Cliente)}
  objCliente := TCliente.Create;
  objCliente.CliCidade := TCidade.Create;

  with qryCliente do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                        ');
    SQL.Add('    cliente.codigo,                           ');
    SQL.Add('    cliente.nome,                             ');
    SQL.Add('    cliente.fantasia,                         ');
    SQL.Add('    cliente.cnpj_cnpf,                        ');
    SQL.Add('    cliente.ie_rg,                            ');
    SQL.Add('    cliente.endereco,                         ');
    SQL.Add('    cliente.numero,                           ');
    SQL.Add('    cliente.bairro,                           ');
    SQL.Add('    cliente.complemento,                      ');
    SQL.Add('    cliente.cidade,                           ');
    SQL.Add('    cliente.cep,                              ');
    SQL.Add('    cliente.telefone,                         ');
    SQL.Add('    cliente.celular,                          ');
    SQL.Add('    cliente.fax,                              ');
    SQL.Add('    cliente.email,                            ');
    SQL.Add('    cliente.limite_credito,                   ');
    SQL.Add('    cliente.cadastro,                         ');
    SQL.Add('    cliente.observacoes,                      ');
    SQL.Add('    cliente.nascimento,                       ');
    SQL.Add('    cliente.est_civil,                        ');
    SQL.Add('    cliente.situacao,                         ');
    SQL.Add('    cliente.profissao                         ');
    SQL.Add('from cliente                                  ');
    SQL.Add('order by cliente.codigo                       ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    gridGDOR.DataSource := nil;
    gridGDOR.Columns.Clear;
    qryCliente.DisableControls;
    gridGDOR.DataSource := dtsCliente;
    qryCliente.EnableControls;
    lblImportandoGDOR.Caption := lblImportandoGDOR.Caption + 'Importando';
  end;

  qryCliente.First;
  while not qryCliente.Eof do
  begin
    //Carregar o objeto
    with objCliente do
    begin
      CliId := qryCliente.FieldByName('codigo').AsInteger;

      if Length(qryCliente.FieldByName('cnpj_cnpf').AsString) <= 14 then
      begin      //Pessoa física
        CliTipoPessoa := 'F';
        CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('cnpj_cnpf').AsString), 0, 14);
        CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('ie_rg').AsString), 0, 18);
      end
      else       //Pessoa jurídica
      if Length(qryCliente.FieldByName('cnpj_cnpf').AsString) > 14 then
      begin
        CliTipoPessoa := 'J';
        CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('cnpj_cnpf').AsString), 0, 14);
        CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('ie_rg').AsString), 0, 18);
      end;

      CliRSocialNome     := Trim(Copy(qryCliente.FieldByName('nome').AsString, 0, 100));
      CliFantasiaApelido := Trim(Copy(qryCliente.FieldByName('fantasia').AsString, 0, 100));
      CliEndereco        := Trim(Copy(qryCliente.FieldByName('endereco').AsString, 0, 100));
      CliNumero          := Trim(Copy(qryCliente.FieldByName('numero').AsString, 0, 10));
      CliComplemento     := Trim(Copy(qryCliente.FieldByName('complemento').AsString, 0, 20));
      CliCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('cep').AsString), 0, 10));
      CliBairro          := Trim(Copy(qryCliente.FieldByName('bairro').AsString, 0, 50));

      {Para obter o código correto da cidade}
      if (RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('cidade').AsString)) < 1 then
      begin
        CliObservacao := 'CIDADE: ' + Copy(qryCliente.FieldByName('cidade').AsString, 0, 100) + '. OBSERVACOES: ' +
                          Trim(Copy(qryCliente.FieldByName('observacoes').AsString, 0, 100));
      end
      else
      begin
        objCliente.CliCidade.CidId := RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('cidade').AsString);
        CliObservacao   := Trim(Copy(qryCliente.FieldByName('observacoes').AsString, 0, 100));
      end;

      CliTelefone     := Trim(Copy(qryCliente.FieldByName('telefone').AsString, 0, 20));
      CliFax          := Trim(Copy(qryCliente.FieldByName('fax').AsString, 0, 20));
      CliCelular      := Trim(Copy(qryCliente.FieldByName('celular').AsString, 0, 20));
      CliEmail        := EmptyStr;
      CliContato      := EmptyStr;

      if (qryCliente.FieldByName('cadastro').AsDateTime > 0) then
        CliDtCadastro := qryCliente.FieldByName('cadastro').AsDateTime
      else
        CliDtCadastro := getNow;

      CliDtNascimento := qryCliente.FieldByName('nascimento').AsDateTime;

      if (qryCliente.FieldByName('situacao').AsString <> 'Ativo') then
        CliStatus := 'I'
      else
        CliStatus := 'A';

      CliLimiteCredito := qryCliente.FieldByName('limite_credito').AsCurrency;
//      CliVendedor := qryCliente.FieldByName('vendedor').AsInteger;
    end;

    {Incluir o Cliente}
    if (UClassImportacaoCliente.IncluirCliente(objCliente) = True) then
      qryCliente.Next
    else
    begin
      ShowMessage('Erro ao incluir Cliente na base de dados.');
      Exit;
    end;
  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoGDOR.qryEmpresa.FieldByName('EMP_ID').AsInteger, objCliente.CliId, 'TB_CLIENTE');
  // Destruir Objetos
  FreeAndNil(objCliente);
  FreeAndNil(objCidade);
  Mensagem(qryCliente.RecordCount, 'CLIENTES');
end;

procedure ImportarForncedorGDOR();
var
  qryFornecedor : TFDQuery;
  dtsForncedor : TdataSource;
  objFornecedor : TFornecedor;
  objCidade : TCidade;
begin
  {Inicializando e conectando Querys}
  qryFornecedor := TFDQuery.Create(nil);
  qryFornecedor.Connection := DMImportacaoGDOR.conGODR;
  qryFornecedor.Transaction := DMImportacaoGDOR.fdtrnsImportacao;

  dtsForncedor := TDataSource.Create(nil);
  dtsForncedor.DataSet := qryFornecedor;

  {Inicializando Objeto Fornecedor (Instanciado da Calsse Fornecedor)}
  objFornecedor := TFornecedor.Create;
  objFornecedor.ForCidade := TCidade.Create;

  with qryFornecedor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                        ');
    SQL.Add('    fornecedor.codigo,                        ');
    SQL.Add('    fornecedor.nome,                          ');
    SQL.Add('    fornecedor.fantasia,                      ');
    SQL.Add('    fornecedor.contato,                       ');
    SQL.Add('    fornecedor.cnpj_cnpf,                     ');
    SQL.Add('    fornecedor.ie_rg,                         ');
    SQL.Add('    fornecedor.im,                            ');
    SQL.Add('    fornecedor.endereco,                      ');
    SQL.Add('    fornecedor.numero,                        ');
    SQL.Add('    fornecedor.complemento,                   ');
    SQL.Add('    fornecedor.bairro,                        ');
    SQL.Add('    fornecedor.cidade,                        ');
    SQL.Add('    fornecedor.uf,                            ');
    SQL.Add('    fornecedor.cep,                           ');
    SQL.Add('    fornecedor.telefone,                      ');
    SQL.Add('    fornecedor.celular,                       ');
    SQL.Add('    fornecedor.fax,                           ');
    SQL.Add('    fornecedor.pais_bacen,                    ');
    SQL.Add('    fornecedor.pais_nome,                     ');
    SQL.Add('    fornecedor.situacao,                      ');
    SQL.Add('    fornecedor.personal1,                     ');
    SQL.Add('    fornecedor.personal2,                     ');
    SQL.Add('    fornecedor.personal3,                     ');
    SQL.Add('    fornecedor.personal4,                     ');
    SQL.Add('    fornecedor.personal5,                     ');
    SQL.Add('    fornecedor.personal6,                     ');
    SQL.Add('    fornecedor.email,                         ');
    SQL.Add('    fornecedor.observacoes                    ');
    SQL.Add('from fornecedor                               ');
    SQL.Add('order by fornecedor.codigo                    ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    gridGDOR.DataSource := nil;
    gridGDOR.Columns.Clear;
    qryFornecedor.DisableControls;
    gridGDOR.DataSource := dtsForncedor;
    qryFornecedor.EnableControls;
    lblImportandoGDOR.Caption := lblImportandoGDOR.Caption + 'Importando';
  end;

  qryFornecedor.First;
  while not qryFornecedor.Eof do
  begin
    //Carregar o objeto
    with objFornecedor do
    begin
      ForId := qryFornecedor.FieldByName('codigo').AsInteger;

      if (Length(qryFornecedor.FieldByName('cnpj_cnpf').AsString) <= 14) then
      begin      //Pessoa física
        ForTipoPessoa := 'F';
        ForCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('cnpj_cnpf').AsString), 0, 14);
        ForIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('ie_rg').AsString), 0, 18);
      end
      else       //Pessoa jurídica
      if (Length(qryFornecedor.FieldByName('cnpj_cnpf').AsString) > 14) then
      begin
        ForTipoPessoa := 'J';
        ForCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('cnpj_cnpf').AsString), 0, 14);
        ForIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('ie_rg').AsString), 0, 18);
      end;

      ForRSocialNome     := Trim(Copy(qryFornecedor.FieldByName('nome').AsString, 0, 100));
      ForFantasiaApelido := Trim(Copy(qryFornecedor.FieldByName('fantasia').AsString, 0, 100));
      ForEndereco        := Trim(Copy(qryFornecedor.FieldByName('endereco').AsString, 0, 100));
      ForNumero          := Trim(Copy(qryFornecedor.FieldByName('numero').AsString, 0, 10));
      ForComplemento     := Trim(Copy(qryFornecedor.FieldByName('complemento').AsString, 0, 20));
      ForCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('cep').AsString), 0, 10));
      ForBairro          := Trim(Copy(qryFornecedor.FieldByName('bairro').AsString, 0, 50));

      {Para obter o código correto da cidade}
      if (RetornaMeuCodigoCidadePorNome(qryFornecedor.FieldByName('cidade').AsString)) < 1 then
      begin
        ForObservacao := 'CIDADE: ' + Copy(qryFornecedor.FieldByName('cidade').AsString, 0, 100) + '. OBSERVACOES: ' +
                          Trim(Copy(qryFornecedor.FieldByName('observacoes').AsString, 0, 100));
      end
      else
      begin
        objFornecedor.ForCidade.CidId := RetornaMeuCodigoCidadePorNome(qryFornecedor.FieldByName('cidade').AsString);
        ForObservacao   := Trim(Copy(qryFornecedor.FieldByName('observacoes').AsString, 0, 100));
      end;

      ForTelefone     := Trim(Copy(qryFornecedor.FieldByName('telefone').AsString, 0, 20));
      ForFax          := Trim(Copy(qryFornecedor.FieldByName('fax').AsString, 0, 20));
      ForCelular      := Trim(Copy(qryFornecedor.FieldByName('celular').AsString, 0, 20));
      ForEmail        := EmptyStr;
      ForContato      := EmptyStr;
      ForDtCadastro   := getNow;

      if (qryFornecedor.FieldByName('situacao').AsString <> 'Ativo') then
        ForStatus := 'I'
      else
        ForStatus := 'A';
    end;

    {Incluir o Cliente}
    if (UClassImportacaoFornecedor.IncluirFornecedor(objFornecedor) = True) then
      qryFornecedor.Next
    else
    begin
      ShowMessage('Erro ao incluir Fornecedor na base de dados.');
      Exit;
    end;
  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoGDOR.qryEmpresa.FieldByName('EMP_ID').AsInteger, objFornecedor.ForId, 'TB_FORNECEDOR');
  // Destruir Objetos
  FreeAndNil(objFornecedor);
  FreeAndNil(objCidade);
  Mensagem(qryFornecedor.RecordCount, 'FORNECEDORES');
end;

procedure ImportarProdutoGDOR;
var
  qryProduto : TFDQuery;
  dtsProduto : TdataSource;
  objProduto : TProduto;
  objProdutoTributo : TProdutoTributo;

begin
  {Inicializando e conectando Querys}
  qryProduto := TFDQuery.Create(nil);
  qryProduto.Connection := DMImportacaoGDOR.conGODR;
  qryProduto.Transaction := DMImportacaoGDOR.fdtrnsImportacao;

  dtsProduto := TDataSource.Create(nil);
  dtsProduto.DataSet := qryProduto;

  {Inicializando Objeto Produto (Instanciado da Calsse Produto)}
  objProduto := TProduto.Create;

  {Inicializando Objeto Produto Tributo(Instanciado da Calsse Produto)}
  objProdutoTributo := TProdutoTributo.Create;

  with qryProduto do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                                                         ');
    SQL.Add('    estoque.codigo,                                                            ');
    SQL.Add('    estoque.barras,                                                            ');
    SQL.Add('    estoque.descricao,                                                         ');
    SQL.Add('    estoque.und,                                                               ');
    SQL.Add('    estoque.und_compra,                                                        ');
    SQL.Add('    estoque.fat_conv,                                                          ');
    SQL.Add('    estoque.fat_conv_ref,                                                      ');
    SQL.Add('    estoque.familia,                                                           ');
    SQL.Add('    estoque.grupo,                                                             ');
    SQL.Add('    estoque.caracteristicas,                                                   ');
    SQL.Add('    estoque.fornecedor,                                                        ');
    SQL.Add('    estoque.tamanho,                                                           ');
    SQL.Add('    estoque.cor,                                                               ');
    SQL.Add('    estoque.peso,                                                              ');
    SQL.Add('    estoque.qtd,                                                               ');
    SQL.Add('    estoque.grade_qua,                                                         ');
    SQL.Add('    estoque.grade_dis,                                                         ');
    SQL.Add('    estoque.qtd_pedcom,                                                        ');
    SQL.Add('    estoque.grade_qtd_pedcom,                                                  ');
    SQL.Add('    estoque.grade_dis_pedcom,                                                  ');
    SQL.Add('    estoque.qtd_pedven,                                                        ');
    SQL.Add('    estoque.grade_qtd_pedven,                                                  ');
    SQL.Add('    estoque.grade_dis_pedven,                                                  ');
    SQL.Add('    estoque.qtd_ideal,                                                         ');
    SQL.Add('    estoque.qtd_saldo,                                                         ');
    SQL.Add('    estoque.qtd_inspro,                                                        ');
    SQL.Add('    estoque.grade_qua_ideal,                                                   ');
    SQL.Add('    estoque.grade_dis_ideal,                                                   ');
    SQL.Add('    estoque.custo_medio,                                                       ');
    SQL.Add('    estoque.preco_custo,                                                       ');
    SQL.Add('    estoque.margem_lucro,                                                      ');
    SQL.Add('    estoque.preco_venda,                                                       ');
    SQL.Add('    estoque.preco_atacado,                                                     ');
    SQL.Add('    estoque.preco_dolar,                                                       ');
    SQL.Add('    estoque.comissao,                                                          ');
    SQL.Add('    estoque.ost,                                                               ');
    SQL.Add('    estoque.st,                                                                ');
    SQL.Add('    estoque.elo,                                                               ');
    SQL.Add('    estoque.cf,                                                                ');
    SQL.Add('    estoque.aliq_ipi,                                                          ');
    SQL.Add('    estoque.aliq_ipi_venda,                                                    ');
    SQL.Add('    estoque.val_ipi_uni,                                                       ');
    SQL.Add('    estoque.ipi_codigo,                                                        ');
    SQL.Add('    estoque.ipi_codigo_venda,                                                  ');
    SQL.Add('    estoque.pis_codigo,                                                        ');
    SQL.Add('    estoque.pis_base_nor,                                                      ');
    SQL.Add('    estoque.pis_aliq_nor,                                                      ');
    SQL.Add('    estoque.pis_base_sub,                                                      ');
    SQL.Add('    estoque.pis_aliq_sub,                                                      ');
    SQL.Add('    estoque.cofins_codigo,                                                     ');
    SQL.Add('    estoque.cofins_base_nor,                                                   ');
    SQL.Add('    estoque.cofins_aliq_nor,                                                   ');
    SQL.Add('    estoque.cofins_base_sub,                                                   ');
    SQL.Add('    estoque.cofins_aliq_sub,                                                   ');
    SQL.Add('    estoque.pise_codigo,                                                       ');
    SQL.Add('    estoque.pise_base_nor,                                                     ');
    SQL.Add('    estoque.pise_aliq_nor,                                                     ');
    SQL.Add('    estoque.pise_base_sub,                                                     ');
    SQL.Add('    estoque.pise_aliq_sub,                                                     ');
    SQL.Add('    estoque.cofinse_codigo,                                                    ');
    SQL.Add('    estoque.cofinse_base_nor,                                                  ');
    SQL.Add('    estoque.cofinse_aliq_nor,                                                  ');
    SQL.Add('    estoque.cofinse_base_sub,                                                  ');
    SQL.Add('    estoque.cofinse_aliq_sub,                                                  ');
    SQL.Add('    estoque.alteracao_preco,                                                   ');
    SQL.Add('    estoque.ultima_compra,                                                     ');
    SQL.Add('    estoque.ultima_venda,                                                      ');
    SQL.Add('    estoque.data_cadastro,                                                     ');
    SQL.Add('    estoque.cod_fabricante,                                                    ');
    SQL.Add('    estoque.cod_ncm,                                                           ');
    SQL.Add('    estoque.cod_anp,                                                           ');
    SQL.Add('    estoque.vida_util,                                                         ');
    SQL.Add('    estoque.validade_dias,                                                     ');
    SQL.Add('    estoque.foto,                                                              ');
    SQL.Add('    estoque.situacao,                                                          ');
    SQL.Add('    estoque.con_fed_pico,                                                      ');
    SQL.Add('    estoque.serie,                                                             ');
    SQL.Add('    estoque.ippt,                                                              ');
    SQL.Add('    estoque.cod_fci,                                                           ');
    SQL.Add('    estoque.tipo_item,                                                         ');
    SQL.Add('    estoque.personal1,                                                         ');
    SQL.Add('    estoque.personal2,                                                         ');
    SQL.Add('    estoque.personal3,                                                         ');
    SQL.Add('    estoque.personal4,                                                         ');
    SQL.Add('    estoque.personal5,                                                         ');
    SQL.Add('    estoque.personal6,                                                         ');
    SQL.Add('    estoque.observacoes,                                                       ');
    SQL.Add('    estoque.trabalho_1,                                                        ');
    SQL.Add('    estoque.trabalho_2,                                                        ');
    SQL.Add('    estoque.trabalho_3,                                                        ');
    SQL.Add('    estoque.chave,                                                             ');
    SQL.Add('    estoque.cod_cest,                                                          ');
    SQL.Add('    estoque.validade,                                                          ');
    SQL.Add('    estoque.fcp,                                                               ');
    SQL.Add('    estoque.conexao_txt                                                        ');
    SQL.Add('from estoque                                                                   ');
    SQL.Add('order by estoque.codigo                                                        ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    gridGDOR.DataSource := nil;
    gridGDOR.Columns.Clear;
    qryProduto.DisableControls;
    gridGDOR.DataSource := dtsProduto;
    qryProduto.EnableControls;
    lblImportandoGDOR.Caption := lblImportandoGDOR.Caption + 'Importando';
  end;

  qryProduto.First;
  while not qryProduto.Eof do
  begin
    //Carregar o objeto
    with objProduto do
    begin
      PrdID := qryProduto.FieldByName('codigo').AsInteger;

      if (qryProduto.FieldByName('situacao').AsString <> 'Inativo') then
        PrdStatus := 'A'
      else
        PrdStatus := 'I';

      PrdDescricao       := Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(Copy(qryProduto.FieldByName('descricao').AsString, 0, 100), True));
      PrdGrupo           := 1;
      PrdMarca           := 1;
      if (qryProduto.FieldByName('und_compra').AsString <> EmptyStr) then
        PrdUNCompra      := Trim(Copy(qryProduto.FieldByName('und_compra').AsString, 0, 3))
      else
        PrdUNCompra      := 'UN';

      if (qryProduto.FieldByName('und').AsString <> EmptyStr) then
        PrdUNVenda       := Trim(Copy(qryProduto.FieldByName('und').AsString, 0, 3))
      else
        PrdUNVenda       := 'UN';

      PrdPrecoCusto      := qryProduto.FieldByName('preco_custo').AsCurrency;
      PrdPrecoVenda      := qryProduto.FieldByName('preco_venda').AsCurrency;
       PrdNCM             := Trim(Copy(qryProduto.FieldByName('cod_ncm').AsString, 0, 8));
      PrdCodBarras       := qryProduto.FieldByName('barras').AsString;
      PrdControlaEstoque := 'S';
      PrdEstoqueMinimo   := 1;
      PrdEstoque         := qryProduto.FieldByName('qtd').AsCurrency;

//      if ((qryProduto.FieldByName('fator').AsString <> EmptyStr)) and
//         (not (qryProduto.FieldByName('fator').IsNull)) and
//         ((qryProduto.FieldByName('fator').AsString <> 'Nulo')) and
//         ((qryProduto.FieldByName('fator').AsString <> 'NULO')) then
        PrdCaixaMaster   := 1;

      PrdTipoProduto     := 'N';
      PrdPercentualComissao := qryProduto.FieldByName('comissao').AsCurrency;
      PrdCalculaComissao := 'S';
      PrdAplicaDesconto := 'S';
      PrdCalculaComissao := 'S';

      {Tributação}
//      qryProduto.FieldByName('st').AsString := '000'; //Todos os produtos da Casa Nova Enxovais são 18%.
//      case (AnsiIndexStr((qryProduto.FieldByName('st').AsString), ['000', '040','060'])) of
//        0 :
        begin
          objProdutoTributo.PrdtIcmsCst := '00';
          objProdutoTributo.PrdtTributacaoECF := 'T';
          objProdutoTributo.PrdtIcmsCsosn := '102';
        end;
//        1 :
//        begin
//          objProdutoTributo.PrdtIcmsCst := '40';
//          objProdutoTributo.PrdtTributacaoECF := 'I';
//          objProdutoTributo.PrdtIcmsCsosn := '103';
//        end;
//        2 :
//        begin
//          objProdutoTributo.PrdtIcmsCst := '60';
//          objProdutoTributo.PrdtTributacaoECF := 'F';
//          objProdutoTributo.PrdtIcmsCsosn := '500';
//        end;
//      end;

      if (DMImportacaoGDOR.qryEmpresa.FieldByName('EMP_CRT').AsInteger = 3) then
      begin
        objProdutoTributo.PrdtProduto        := qryProduto.FieldByName('codigo').AsInteger;
        objProdutoTributo.PrdtTipoProduto    := '00';
        objProdutoTributo.PrdtIcmsOrigem     := '0';
        objProdutoTributo.PrdtIpiCst         := '53';
        objProdutoTributo.PrdtIpiAliq        := 0;
        objProdutoTributo.PrdtIcmsRedBC      := 0;
        objProdutoTributo.PrdtIcmsStRedBC    := 0;
        objProdutoTributo.PrdtIcmsAliq       := 18; //Anderson Casa Nova.
        objProdutoTributo.PrdtPisCstEnt      := '01';
        objProdutoTributo.PrdtPisAliqEnt     := 1.65;
        objProdutoTributo.PrdtPisCstSai      := '01';
        objProdutoTributo.PrdtPisAliqSai     := 1.65;
        objProdutoTributo.PrdtConfinsCstEnt  := '01';
        objProdutoTributo.PrdtConfinsAliqEnt := 7.6;
        objProdutoTributo.PrdtConfinsCstSai  := '01';
        objProdutoTributo.PrdtConfinsAliqSai := 7.6;
      end
      else
      begin
//        objProdutoTributo.PrdtProduto        := qryProduto.FieldByName('codigo').AsInteger;
//        objProdutoTributo.PrdtTipoProduto    := '00';
//        objProdutoTributo.PrdtIcmsOrigem     := '0';
//        objProdutoTributo.PrdtIpiCst         := '53';
//        objProdutoTributo.PrdtIpiAliq        := qryProduto.FieldByName('ipi').AsCurrency;
//        objProdutoTributo.PrdtIcmsRedBC      := qryProduto.FieldByName('icms_red').AsCurrency;
//        objProdutoTributo.PrdtIcmsStRedBC    := qryProduto.FieldByName('icms_sub').AsCurrency;
//        objProdutoTributo.PrdtIcmsAliq       := qryProduto.FieldByName('icms').AsCurrency;
//        objProdutoTributo.PrdtPisCstEnt      := qryProduto.FieldByName('pis_st').AsString;
//        objProdutoTributo.PrdtPisAliqEnt     := qryProduto.FieldByName('pis_aliq_entrada').AsCurrency;
//        objProdutoTributo.PrdtPisCstSai      := qryProduto.FieldByName('pis_st').AsString;
//        objProdutoTributo.PrdtPisAliqSai     := qryProduto.FieldByName('pis_aliq').AsCurrency;
//        objProdutoTributo.PrdtConfinsCstEnt  := qryProduto.FieldByName('cofins_st_entrada').AsString;
//        objProdutoTributo.PrdtConfinsAliqEnt := qryProduto.FieldByName('cofins_aliq_entrada').AsCurrency;
//        objProdutoTributo.PrdtConfinsCstSai  := qryProduto.FieldByName('cofins_st').AsString;
//        objProdutoTributo.PrdtConfinsAliqSai := qryProduto.FieldByName('cofins_aliq').AsCurrency;
      end;
    end;

    {Incluir o Cliente}
    if (UClassImportacaoProduto.IncluirProduto(objProduto, objProdutoTributo) = True) then
      qryProduto.Next
    else
    begin
      ShowMessage('Erro ao incluir Produto na base de dados.');
      Exit;
    end;
  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoGDOR.qryEmpresa.FieldByName('EMP_ID').AsInteger, objProduto.PrdID, 'TB_PRODUTO');
  // Destruir Objetos
  FreeAndNil(objProduto);
  FreeAndNil(objProdutoTributo);
  Mensagem(qryProduto.RecordCount, 'PRODUTOS');
end;

function RetornaMeuCodigoCidadePorNome(NomeMunicipio : String) : integer;
var
  qryCidade : TFDQuery;
begin
  qryCidade := TFDQuery.Create(nil);
  qryCidade.Connection := DMBase.fdconBase;
  qryCidade.Transaction := DMBase.fdtrnsBase;
  try
    with qryCidade do
    begin
      try
        Close;
        SQL.Clear;
        SQL.Add('select oTexto from a_converte_caracter(:nome_municipio)');
        ParamByName('nome_municipio').AsString := NomeMunicipio;
        Open;
        NomeMunicipio := FieldByName('oTexto').AsString;

        Close;
        SQL.Clear;
        SQL.Add('select');
        SQL.Add('    tb_cidade.cid_id,');
        SQL.Add('    tb_cidade.cid_codigo_municipio');
        SQL.Add('from tb_cidade');
        SQL.Add('where');
        SQL.Add('(');
        SQL.Add('      (tb_cidade.cid_nome = :nome_municipio)');
        SQL.Add(')');
        ParamByName('nome_municipio').AsString := NomeMunicipio;
        Open;
      except
        Result := 0;
        Exit;
      end;
    end;
  finally
    Result := qryCidade.FieldByName('CID_ID').AsInteger; //se ele não encontrar vai retornar zero.
    qryCidade.Destroy;
  end;
end;

procedure ImportarContasReceberGDOR();
var
  qryFinanceiro : TFDQuery;
  dtsFinanceiro : TdataSource;
  objRecebimento : TRecebimento;
begin
  {Inicializando e conectando Querys}
  qryFinanceiro := TFDQuery.Create(nil);
  qryFinanceiro.Connection := DMImportacaoGDOR.conGODR;
  qryFinanceiro.Transaction := DMImportacaoGDOR.fdtrnsImportacao;

  dtsFinanceiro := TDataSource.Create(nil);
  dtsFinanceiro.DataSet := qryFinanceiro;

  {Inicializando Objeto Financeiro (Instanciado da Calsse Recebimento)}
  objRecebimento := TRecebimento.Create;

  with qryFinanceiro do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                        ');
    SQL.Add('    receber.documento,                        ');
    SQL.Add('    receber.historico,                        ');
    SQL.Add('    receber.cod_cliente,                      ');
    SQL.Add('    receber.nom_cliente,                      ');
    SQL.Add('    receber.emissao,                          ');
    SQL.Add('    receber.vencimento,                       ');
    SQL.Add('    receber.valor_dup,                        ');
    SQL.Add('    receber.recebimento,                      ');
    SQL.Add('    receber.valor_rec,                        ');
    SQL.Add('    receber.valor_jur,                        ');
    SQL.Add('    receber.valor_des,                        ');
    SQL.Add('    receber.especie,                          ');
    SQL.Add('    receber.num_conta,                        ');
    SQL.Add('    receber.cto_custo,                        ');
    SQL.Add('    receber.portador,                         ');
    SQL.Add('    receber.tipo_doc,                         ');
    SQL.Add('    receber.comp,                             ');
    SQL.Add('    receber.banco,                            ');
    SQL.Add('    receber.agencia,                          ');
    SQL.Add('    receber.conta,                            ');
    SQL.Add('    receber.cheque,                           ');
    SQL.Add('    receber.observacoes,                      ');
    SQL.Add('    receber.nosso_num,                        ');
    SQL.Add('    receber.num_parcela,                      ');
    SQL.Add('    receber.novo_doc,                         ');
    SQL.Add('    receber.conexao_txt                       ');
    SQL.Add('from receber                                  ');
    SQL.Add('order by receber.documento                    ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    gridGDOR.DataSource := nil;
    gridGDOR.Columns.Clear;
    qryFinanceiro.DisableControls;
    gridGDOR.DataSource := dtsFinanceiro;
    qryFinanceiro.EnableControls;
    lblImportandoGDOR.Caption := lblImportandoGDOR.Caption + 'Importando';
  end;

  qryFinanceiro.First;
  while not qryFinanceiro.Eof do
  begin
    //Carregar o objeto
    try
      with objRecebimento do
      begin
        RecUsuario := 1;
        RecTipo    := 'DP';

        if (qryFinanceiro.FieldByName('recebimento').AsDateTime <> 0) then
        begin
          RecStatus := 'BX';
          RecAberto := 'N';
        end
        else
        begin
          RecStatus := 'AB';
          RecAberto := 'S';
        end;

        RecCliente       := qryFinanceiro.FieldByName('cod_cliente').AsInteger;
        RecDtEmissao     := qryFinanceiro.FieldByName('emissao').AsDateTime;
        RecDtVencimento  := qryFinanceiro.FieldByName('vencimento').AsDateTime;
        RecDtLancamento  := Now;
        RecDocumento     := qryFinanceiro.FieldByName('documento').AsString;
        RecValor         := qryFinanceiro.FieldByName('valor_dup').AsCurrency;
        RecValorDesconto := qryFinanceiro.FieldByName('valor_des').AsCurrency;
        RecObservacao    := Copy(qryFinanceiro.FieldByName('observacoes').AsString, 0, 79);
        RecOrigem        := 'IMPORTACAO DE DADOS';
        RecValorTotal    := qryFinanceiro.FieldByName('valor_dup').AsCurrency;
        RecCobrarJuros   := 'S';
      end;
      {Incluir o Recebimento}
      UClassRecebimento.IncluirRecebimento(objRecebimento, dmbase.fdtrnsBase);
    except
      on E : Exception do
      begin
        //ShowMessage('Erro ao incluir Recebimento na base de dados.');
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, qryFinanceiro), mtWarning, [mbOK], 0);
        Exit;
      end;
    end;
    qryFinanceiro.Next;
  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoGDOR.qryEmpresa.FieldByName('EMP_ID').AsInteger, objRecebimento.RecId, 'TB_RECEBIMENTO');
  // Destruir Objetos
  FreeAndNil(objRecebimento);
  Mensagem(qryFinanceiro.RecordCount, 'RECEBIMENTOS');
end;


end.



