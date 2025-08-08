unit UClassImportacaoCompuFor;

interface

  uses System.SysUtils, Vcl.Dialogs, Vcl.Forms, firedac.comp.client, Data.DB, System.StrUtils, UClassProduto, System.UITypes;

  procedure AbrirConexaoCompuFor(Caminho : string);
  procedure CarregarEmpresas;
  procedure Mensagem(QtdRegistros : Integer; Tabela : string);
  function RetornaMeuCodigoCidadePorNome(NomeMunicipio : String) : integer;
  procedure ImportarProdutoCompuFor();
  procedure ImportarCodigoBarras();
  procedure ImportarClienteCompuFor();
  procedure ImportarFornecedorCompuFor();

implementation

uses UDMImportacaoCompuFor, UDMBase, UClassCliente, UClassCidade, UManImportacaoWGestor, UClassGlobal,
  UClassImportacaoWGestor, UClassImportacaoCliente, UClassImportacaoDados, UClassImportacaoProduto, UClassFornecedor,
  UClassImportacaoFornecedor, UClassRecebimento, UClassImportacaoDATAC;

procedure AbrirConexaoCompuFor(Caminho : string);
begin
  with DMImportacaoCompuFor do
  begin
    try
      conCompuFor.Params.Values['Database'] := trim(Caminho);
      conCompuFor.Params.Values['Server'] := DMBase.fdconBase.Params.Values['Server'];
      Link.VendorLib := dmbase.fdlnkBase.VendorLib;
      conCompuFor.Connected := True;
    except
      ShowMessage('Falha ao concectao ao banco de dados GDOR.');
    end;
    if (conCompuFor.Connected = true) then
      ShowMessage('Base CompuFor conectada com sucesso! - Pronto para iniciar importação.');
  end;
end;

procedure CarregarEmpresas;
begin
  DMImportacaoCompuFor.fdqryEmpresa.Close;
  DMImportacaoCompuFor.fdqryEmpresa.Open();
end;

procedure Mensagem(QtdRegistros : Integer; Tabela : string);
begin
  with frmImportacaoWgestor do
  begin
    lblImportandoCompuFor.Caption := IntToStr(QtdRegistros);
    lblStatusCompuFor.Caption := 'Status : Importação de ' + Tabela + ' concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE ' + Tabela + '.',  mtInformation, [mbOK], 0);
end;

procedure ImportarProdutoCompuFor();
var
  qryProduto : TFDQuery;
  qryBarras : TFDQuery;
  dtsProduto : TdataSource;
  objProduto : TProduto;
  objProdutoTributo : TProdutoTributo;
  vIdBarras : Integer;
  vPrincipal : string;

begin
  {Inicializando e conectando Querys}
  qryProduto := TFDQuery.Create(nil);
  qryProduto.Connection := DMImportacaoCompuFor.conCompuFor;
  qryProduto.Transaction := DMImportacaoCompuFor.fdtrnsImportacao;

  qryBarras := TFDQuery.Create(nil);
  qryBarras.Connection := DMImportacaoCompuFor.conCompuFor;
  qryBarras.Transaction := DMImportacaoCompuFor.fdtrnsImportacao;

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
    SQL.Add(' select                                                                                   ');
    SQL.Add(' tb_estoque.id_estoque,                                                                   ');
    SQL.Add(' tb_estoque.id_grupo,                                                                     ');
    SQL.Add(' tb_estoque.descricao,                                                                    ');
    SQL.Add(' tb_estoque.status,                                                                       ');
    SQL.Add(' tb_estoque.uni_medida,                                                                   ');
    SQL.Add(' tb_estoque.dt_cadast,                                                                    ');
    SQL.Add(' tb_estoque.prc_venda,                                                                    ');
    SQL.Add(' tb_estoque.prc_custo,                                                                    ');
    SQL.Add(' tb_estoque.id_cti,                                                                       ');
    SQL.Add(' tb_est_produto.cod_barra,                                                                ');
    SQL.Add(' tb_est_produto.cod_ncm,                                                                  ');
    SQL.Add(' tb_est_produto.qtd_atual,                                                                ');
    SQL.Add(' tb_est_produto.cod_cest                                                                  ');
    SQL.Add(' from tb_est_produto                                                                      ');
    SQL.Add(' right outer join tb_estoque on (tb_est_produto.id_identificador = tb_estoque.id_estoque) ');
    SQL.Add(' order by tb_estoque.id_estoque                                                           ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdCompuFor.DataSource := nil;
    dbgrdCompuFor.Columns.Clear;
    qryProduto.DisableControls;
    dbgrdCompuFor.DataSource := dtsProduto;
    qryProduto.EnableControls;
    lblImportandoCompuFor.Caption := lblImportandoCompuFor.Caption + 'Importando';
  end;

  qryProduto.First;
  while not qryProduto.Eof do
  begin
    //Carregar o objeto
    with objProduto do
    begin

      PrdID := qryProduto.FieldByName('id_estoque').AsInteger;

      if (qryProduto.FieldByName('status').AsString <> 'I') then
         PrdStatus := 'A'
      else
         PrdStatus := 'I';

      PrdDescricao       := Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(Copy(qryProduto.FieldByName('descricao').AsString, 0, 100), True));
      PrdGrupo           := 1;  // qryProduto.FieldByName('grupo').AsInteger;;
      PrdMarca           := 1;  // qryProduto.FieldByName('marca').AsInteger;;

      if (qryProduto.FieldByName('uni_medida').AsString <> EmptyStr) then
         begin
            PrdUNCompra      := Trim(Copy(qryProduto.FieldByName('uni_medida').AsString, 0, 3));
            PrdUNVenda       := Trim(Copy(qryProduto.FieldByName('uni_medida').AsString, 0, 3))
         end
      else
         begin
            PrdUNCompra      := 'UN';
            PrdUNVenda       := 'UN';
         end;

      PrdPrecoCusto      := qryProduto.FieldByName('prc_custo').AsCurrency;
      PrdPrecoVenda      := qryProduto.FieldByName('prc_venda').AsCurrency;

      PrdNCM             := Trim(Copy(qryProduto.FieldByName('cod_ncm').AsString, 0, 8));
      PrdCodBarras       := qryProduto.FieldByName('cod_barra').AsString;
      PrdControlaEstoque := 'S';
      PrdEstoqueMinimo   := 1;
      PrdEstoque         := qryProduto.FieldByName('qtd_atual').AsCurrency;
      PrdCaixaMaster     := 1;
      PrdTipoProduto     := 'N';
      PrdPercentualComissao := 0;  //qryProduto.FieldByName('comissao').AsCurrency;
      PrdCalculaComissao := 'S';
      PrdAplicaDesconto := 'S';
      PrdCalculaComissao := 'S';

      if (qryProduto.FieldByName('id_cti').AsString = '018') then
         begin
            objProdutoTributo.PrdtIcmsCst := '00';
            objProdutoTributo.PrdtTributacaoECF := 'T';
            objProdutoTributo.PrdtIcmsCsosn := '102';
         end
      else
         begin
            objProdutoTributo.PrdtIcmsCst := '60';
            objProdutoTributo.PrdtTributacaoECF := 'F';
            objProdutoTributo.PrdtIcmsCsosn := '500';
         end;

      objProdutoTributo.PrdtProduto        := objProduto.PrdID;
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
      objProdutoTributo.PrdtPisAliqSai     := 1.65;
      objProdutoTributo.PrdtConfinsCstEnt  := '01';
      objProdutoTributo.PrdtConfinsAliqEnt := 7.6;
      objProdutoTributo.PrdtConfinsCstSai  := '01';
      objProdutoTributo.PrdtConfinsAliqSai := 7.6;

   end;

    {Incluir o Produto}
    if (UClassImportacaoProduto.IncluirProduto(objProduto, objProdutoTributo) = True) then
    begin
       qryProduto.Next;
    end
    else
    begin
      ShowMessage('Erro ao incluir Produto na base de dados.');
      Exit;
    end;

  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoCompuFor.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objProduto.PrdID, 'PRODUTOS');
  // Destruir Objetos
  FreeAndNil(objProduto);
  FreeAndNil(objProdutoTributo);
  Mensagem(qryProduto.RecordCount, 'TB_ESTOQUE');
end;

procedure ImportarCodigoBarras();
var
  qryCodBarras : TFDQuery;
  dtsCodBarras : TdataSource;
  objCodBarras : TProdutoCodBarras;

begin
  {Inicializando e conectando Querys}
  qryCodBarras := TFDQuery.Create(nil);
  qryCodBarras.Connection := DMImportacaoCompuFor.conCompuFor;
  qryCodBarras.Transaction := DMImportacaoCompuFor.fdtrnsImportacao;

  dtsCodBarras := TDataSource.Create(nil);
  dtsCodBarras.DataSet := qryCodBarras;

  {Inicializando Objeto Produto (Instanciado da Calsse Produto)}
  objCodBarras := TProdutoCodBarras.Create;

  with qryCodBarras do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' select                                                                               ');
    SQL.Add(' tb_estoque.id_estoque,                                                               ');
    SQL.Add(' produtos.descricao,                                                                  ');
    SQL.Add(' tb_est_produto.cod_barra                                                             ');
    SQL.Add(' from tb_estoque                                                                      ');
    SQL.Add(' right outer join tb_est_produto on (tb_estoque.id = tb_est_produto.id_identificador) ');
    SQL.Add(' order by tb_estoque.id                                                               ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdCompuFor.DataSource := nil;
    dbgrdCompuFor.Columns.Clear;
    qryCodBarras.DisableControls;
    dbgrdCompuFor.DataSource := dtsCodBarras;
    qryCodBarras.EnableControls;
    lblImportandoCompuFor.Caption := lblImportandoCompuFor.Caption + 'Importando Codigo de barras';
  end;

  qryCodBarras.First;
  while not qryCodBarras.Eof do
  begin
    //Carregar o objeto
    with objCodBarras do
    begin
       PrdcProduto   := qryCodBarras.FieldByName('prdc_produto').AsInteger;
       PrdcSequencia := qryCodBarras.FieldByName('prdc_sequencia').AsInteger;
       PrdcCodBarras := qryCodBarras.FieldByName('prdc_cod_barras').AsString;
       PrdcPrincipal := qryCodBarras.FieldByName('prdc_principal').AsString;
       PrdcConversao := qryCodBarras.FieldByName('prdc_conversao').AsString;
    end;

    {Incluir o Barras}
//    if (UClassImportacaoProduto.IncluirCodigosBarras(1, objCodBarras.PrdcProduto, qryCodBarras.FieldByName('prdc_cod_barras').AsString, qryCodBarras.FieldByName('prdc_sequencia').AsString, qryCodBarras.FieldByName('prdc_principal').AsString, qryCodBarras.FieldByName('prdc_conversao').AsString, pTransacao, TFDTransaction) = True) then
//
//         //    procedure IncluirCodigosBarras(Empresa, IdProduto: Integer; CodBarras, Sequencia, Principal : string; pTransacao: TFDTransaction);
//
//      qryCodBarras.Next
//    else
//    begin
//      ShowMessage('Erro ao incluir Codigo de Barras na base de dados.');
//      Exit;
//    end;

  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoCompuFor.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objCodBarras.PrdcProduto, 'TB_PROD_CODIGO_BARRAS');
  // Destruir Objetos
  FreeAndNil(objCodBarras);
  Mensagem(qryCodBarras.RecordCount, 'EANS');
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

procedure ImportarClienteCompuFor;
var
  qryCliente : TFDQuery;
  dtsCliente : TdataSource;
  objCliente : TCliente;
  objClienteEndereco : TClienteEndereco;
  objCidade : TCidade;
begin
  qryCliente := TFDQuery.Create(nil);
  qryCliente.Connection := DMImportacaoCompuFor.conCompuFor;
  qryCliente.Transaction := DMImportacaoCompuFor.fdtrnsImportacao;

  dtsCliente := TDataSource.Create(nil);
  dtsCliente.DataSet := qryCliente;

  objCliente := TCliente.Create;
  objCliente.CliCidade := TCidade.Create;
  objClienteEndereco := TClienteEndereco.Create;

  with qryCliente do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' select                                                                            ');
    SQL.Add(' tb_cliente.id_cliente,                                                            ');
    SQL.Add(' tb_cliente.nome,                                                                  ');
    SQL.Add(' tb_cli_pj.cnpj,                                                                   ');
    SQL.Add(' tb_cli_pf.cpf,                                                                    ');
    SQL.Add(' tb_cli_pf.identidade,                                                             ');
    SQL.Add(' tb_cli_pj.insc_estad,                                                             ');
    SQL.Add(' tb_cliente.end_tipo,                                                              ');
    SQL.Add(' tb_cliente.end_lograd,                                                            ');
    SQL.Add(' tb_cliente.end_numero,                                                            ');
    SQL.Add(' tb_cliente.end_comple,                                                            ');
    SQL.Add(' tb_cliente.end_bairro,                                                            ');
    SQL.Add(' tb_cliente.id_cidade,                                                             ');
    SQL.Add(' tb_cliente.end_cep,                                                               ');
    SQL.Add(' tb_cliente.ddd_comer,                                                             ');
    SQL.Add(' tb_cliente.fone_comer,                                                            ');
    SQL.Add(' tb_cliente.observacao,                                                            ');
    SQL.Add(' tb_cliente.email_nfe,                                                             ');
    SQL.Add(' tb_cliente.limite,                                                                ');
    SQL.Add(' tb_cliente.dt_cadastro,                                                           ');
    SQL.Add(' tb_cliente.status,                                                                ');
    SQL.Add(' tb_cidade_sis.id_cidade,                                                          ');
    SQL.Add(' tb_cliente.id_tipo,                                                               ');
    SQL.Add(' tb_cli_pf.identidade,                                                             ');
    SQL.Add(' tb_cli_pj.nome_fanta,                                                             ');
    SQL.Add(' tb_cidade_sis.nome as nome_cidade                                                 ');
    SQL.Add(' from tb_cliente                                                                   ');
    SQL.Add(' left outer join tb_cli_pf on (tb_cliente.id_cliente = tb_cli_pf.id_cliente)       ');
    SQL.Add(' left outer join tb_cli_pj on (tb_cliente.id_cliente = tb_cli_pj.id_cliente)       ');
    SQL.Add(' left outer join tb_cidade_sis on (tb_cliente.id_cidade = tb_cidade_sis.id_cidade) ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdCompuFor.DataSource := nil;
    dbgrdCompuFor.Columns.Clear;
    qryCliente.DisableControls;
    dbgrdCompuFor.DataSource := dtsCliente;
    qryCliente.EnableControls;
    lblImportandoCompuFor.Caption := lblImportandoCompuFor.Caption + 'Importando';
  end;

  qryCliente.First;
  while not qryCliente.Eof do
  begin
    //Carregar o objeto
    with objCliente do
    begin
      CliId := qryCliente.FieldByName('id_cliente').AsInteger;

      if Length(qryCliente.FieldByName('cpf').AsString) > 0 then
      begin      //Pessoa física
        CliTipoPessoa := 'F';
        CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('cpf').AsString), 0, 14);
        CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('identidade').AsString), 0, 18);
      end
      else       //Pessoa jurídica
      if Length(qryCliente.FieldByName('cnpj').AsString) > 0 then
      begin
        CliTipoPessoa := 'J';
        CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('cnpj').AsString), 0, 14);
        CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('insc_estad').AsString), 0, 18);
      end;

      CliRSocialNome     := Trim(Copy(qryCliente.FieldByName('nome').AsString, 0, 100));
      CliFantasiaApelido := Trim(Copy(qryCliente.FieldByName('nome_fanta').AsString, 0, 100));
      CliEndereco        := qryCliente.FieldByName('end_tipo').AsString + ' ' + Trim(Copy(qryCliente.FieldByName('end_lograd').AsString, 0, 100));
      CliNumero          := Trim(Copy(qryCliente.FieldByName('end_numero').AsString, 0, 10));
      CliComplemento     := Trim(Copy(qryCliente.FieldByName('end_comple').AsString, 0, 20));
      CliCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('end_cep').AsString), 0, 10));
      CliBairro          := Trim(Copy(qryCliente.FieldByName('end_bairro').AsString, 0, 50));

      {Para obter o código correto da cidade}
      if (RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('nome_cidade').AsString)) < 1 then
      begin
        CliObservacao := 'CIDADE: ' + Copy(qryCliente.FieldByName('nome_cidade').AsString, 0, 100) + #13 + ' ' +
                         'OBSERVACOES: ' + Trim(Copy(qryCliente.FieldByName('observacao').AsString, 0, 500));
      end
      else
      begin
        objCliente.CliCidade.CidId := RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('nome_cidade').AsString);
        CliObservacao := 'OBSERVACOES: ' + Trim(Copy(qryCliente.FieldByName('observacao').AsString, 0, 500));
      end;

      //CliLimiteCredito := qryCliente.FieldByName('limcredito_cli').AsCurrency;
      CliTelefone      := Trim(qryCliente.FieldByName('ddd_comer').AsString) + Trim(qryCliente.FieldByName('fone_comer').AsString);
      //CliFax           := Trim(qryCliente.FieldByName('FAX_CLI').AsString);
      CliEmail         := Trim(Copy(qryCliente.FieldByName('email_nfe').AsString, 0, 50));

      //CliMsgAlerta     := Trim(Copy(qryCliente.FieldByName('outrasinf_cli').AsString, 0, 2000));

//      if (qryCliente.FieldByName('ATUALIZACAO_CADASTRO_CLI').AsDateTime > 0) then
//        CliDtCadastro := qryCliente.FieldByName('ATUALIZACAO_CADASTRO_CLI').AsDateTime
//      else
//        CliDtCadastro := getNow;

      CliStatus := 'A';
      //CliLimiteCredito := qryCliente.FieldByName('limitecredito').AsCurrency;
      //CliVendedor      := qryCliente.FieldByName('vendedor').AsInteger;

//      if (qryCliente.FieldByName('grupo').AsInteger <> 0) or not (qryCliente.FieldByName('grupo').IsNull) then
//        CliGrupo       := qryCliente.FieldByName('grupo').AsInteger;

//      //Endereços
//      if (PesquisarEnderecoCobrancaCliente(objCliente.CliId) < 1) then
//      begin
//        objClienteEndereco.CobCiente      := objCliente.CliId;
//        objClienteEndereco.CobEndereco    := qryCliente.FieldByName('pagto_endereco_cli').AsString;
//        objClienteEndereco.CobBairro      := qryCliente.FieldByName('pagto_bairro_cli').AsString;
//
//        if (RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('pagto_cidade_cli').AsString) > 0) then
//          objClienteEndereco.CobCidade := RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('pagto_cidade_cli').AsString);
//
//        objClienteEndereco.CobCep         := qryCliente.FieldByName('pagto_cep_cli').AsString;
//      end;
//
//      if (PesquisarEnderecoEntregaCliente(objCliente.CliId) < 1) then
//      begin
//        objClienteEndereco.EntCiente      := objCliente.CliId;
//        objClienteEndereco.EntEndereco    := qryCliente.FieldByName('entrega_endereco_cli').AsString;
//        objClienteEndereco.EntBairro      := qryCliente.FieldByName('entrega_bairro_cli').AsString;
//
//        if (RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('entrega_cidade_cli').AsString) > 0) then
//          objClienteEndereco.EntCidade := RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('entrega_cidade_cli').AsString);
//
//        objClienteEndereco.EntCep         := qryCliente.FieldByName('entrega_cep_cli').AsString;
//      end;
    end;

    {Incluir o Cliente}
    if (UClassImportacaoCliente.IncluirCliente(objCliente) = True) then
    begin
      //if ((PesquisarEnderecoCobrancaCliente(objCliente.CliId) < 1) or (PesquisarEnderecoEntregaCliente(objCliente.CliId) < 1)) then
      //  UClassImportacaoCliente.IncluirEnderecoCliente(objClienteEndereco);

      qryCliente.Next;
    end
    else
    begin
      ShowMessage('Erro ao incluir Cliente na base de dados.');
      Exit;
    end;
  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoCompuFor.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objCliente.CliId, 'TB_CLIENTE');
  // Destruir Objetos
  FreeAndNil(objCliente);
  FreeAndNil(objCidade);
  Mensagem(qryCliente.RecordCount, 'CLIENTES');
end;

procedure ImportarFornecedorCompuFor;
var
  qryFornecedor : TFDQuery;
  dtsFornecedor : TdataSource;
  objFornecedor : TFornecedor;
  objCidade : TCidade;
begin
  {Inicializando e conectando Querys}
  qryFornecedor := TFDQuery.Create(nil);
  qryFornecedor.Connection := DMImportacaoCompuFor.conCompuFor;
  qryFornecedor.Transaction := DMImportacaoCompuFor.fdtrnsImportacao;

  dtsFornecedor := TDataSource.Create(nil);
  dtsFornecedor.DataSet := qryFornecedor;

  objFornecedor := TFornecedor.Create;
  objFornecedor.ForCidade := TCidade.Create;

  with qryFornecedor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                                                              ');
    SQL.Add('    tb_fornecedor.id_fornec,                                                        ');
    SQL.Add('    tb_fornecedor.nome,                                                             ');
    SQL.Add('    tb_fornecedor.nome_fanta,                                                       ');
    SQL.Add('    tb_fornecedor.cnpj,                                                             ');
    SQL.Add('    tb_fornecedor.insc_estad,                                                       ');
    SQL.Add('    tb_fornecedor.end_lograd,                                                       ');
    SQL.Add('    tb_fornecedor.end_numero,                                                       ');
    SQL.Add('    tb_fornecedor.end_comple,                                                       ');
    SQL.Add('    tb_fornecedor.end_bairro,                                                       ');
    SQL.Add('    tb_fornecedor.id_cidade,                                                        ');
    SQL.Add('    tb_fornecedor.end_cep,                                                          ');
    SQL.Add('    tb_fornecedor.end_tipo,                                                         ');
    SQL.Add('    tb_fornecedor.fone_comer,                                                       ');
    SQL.Add('    tb_fornecedor.ddd_comer,                                                        ');
    SQL.Add('    tb_fornecedor.observacao,                                                       ');
    SQL.Add('    tb_fornecedor.email_nfe,                                                        ');
    SQL.Add('    tb_cidade_sis.id_cidade,                                                        ');
    SQL.Add('    tb_cidade_sis.nome as nome_cidade                                               ');
    SQL.Add('from tb_fornecedor                                                                  ');
    SQL.Add('left outer join tb_cidade_sis on (tb_fornecedor.id_cidade = tb_cidade_sis.id_cidade)');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdCompuFor.DataSource := nil;
    dbgrdCompuFor.Columns.Clear;
    qryFornecedor.DisableControls;
    dbgrdCompuFor.DataSource := dtsFornecedor;
    qryFornecedor.EnableControls;
    lblImportandoCompuFor.Caption := lblImportandoCompuFor.Caption + 'Importando';
  end;

  qryFornecedor.First;
  while not qryFornecedor.Eof do
  begin
    //Carregar o objeto
    with objFornecedor do
    begin

      ForId := qryFornecedor.FieldByName('id_fornec').AsInteger;

      if Length(qryFornecedor.FieldByName('cnpj').AsString) > 0 then
      begin
        ForTipoPessoa := 'J';
        ForCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('cnpj').AsString), 0, 14);
        ForIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('insc_estad').AsString), 0, 18);
      end;

      ForRSocialNome     := Trim(Copy(qryFornecedor.FieldByName('nome').AsString, 0, 100));
      ForFantasiaApelido := Trim(Copy(qryFornecedor.FieldByName('nome_fanta').AsString, 0, 100));
      ForEndereco        := Trim(Copy(qryFornecedor.FieldByName('end_lograd').AsString, 0, 100));
      ForNumero          := Trim(Copy(qryFornecedor.FieldByName('end_numero').AsString, 0, 10));
      ForComplemento     := Trim(Copy(qryFornecedor.FieldByName('end_comple').AsString, 0, 20));
      ForCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('end_cep').AsString), 0, 10));
      ForBairro          := Trim(Copy(qryFornecedor.FieldByName('end_bairro').AsString, 0, 50));

      {Para obter o código correto da cidade}

      if (RetornaMeuCodigoCidadePorNome(qryFornecedor.FieldByName('nome_cidade').AsString)) < 1 then
      begin
        ForObservacao := 'CIDADE: ' + Copy(qryFornecedor.FieldByName('nome_cidade').AsString, 0, 100) + #13 + ' ' +
                         'OBSERVACOES: ' + Trim(Copy(qryFornecedor.FieldByName('observacao').AsString, 0, 500)) + #13;
      end
      else
      begin
        objFornecedor.ForCidade.CidId := RetornaMeuCodigoCidadePorNome(AnsiUpperCase(qryFornecedor.FieldByName('nome_cidade').AsString));
        ForObservacao   := 'OBSERVACOES: ' + Trim(Copy(qryFornecedor.FieldByName('observacao').AsString, 0, 500)) + #13;
      end;

      ForTelefone     := Trim(qryFornecedor.FieldByName('ddd_comer').AsString) + Trim(qryFornecedor.FieldByName('fone_comer').AsString);
      //ForFax          := Trim(qryFornecedor.FieldByName('FAX_CLI').AsString);
      ForEmail        := Trim(Copy(qryFornecedor.FieldByName('email_nfe').AsString, 0, 50));

//      if (qryFornecedor.FieldByName('ATUALIZACAO_CADASTRO_CLI').AsDateTime > 0) then
//        ForDtCadastro := qryFornecedor.FieldByName('ATUALIZACAO_CADASTRO_CLI').AsDateTime
//      else
        ForDtCadastro := getNow;

      ForStatus := 'A';
    end;

    {Incluir o Fornecedor}
    if (UClassImportacaoFornecedor.IncluirFornecedor(objFornecedor) = True) then
      qryFornecedor.Next
    else
    begin
      ShowMessage('Erro ao incluir Fornecedor na base de dados.');
      Exit;
    end;
  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoCompuFor.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objFornecedor.ForId, 'TB_FORNECEDOR');
  // Destruir Objetos
  FreeAndNil(objFornecedor);
  FreeAndNil(objCidade);
  Mensagem(qryFornecedor.RecordCount, 'FORNECEDORES');
end;

end.

