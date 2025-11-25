unit UClassImportacaoChipII;

interface

  uses System.SysUtils, Vcl.Dialogs, Vcl.Forms, firedac.comp.client, Data.DB, System.StrUtils, UClassProduto, System.UITypes;

  procedure AbrirConexaoChipII(Caminho : string);
  procedure CarregarEmpresas;
  procedure Mensagem(QtdRegistros : Integer; Tabela : string);
  function RetornaMeuCodigoCidadePorNome(NomeMunicipio : String) : integer;
  procedure ImportarClienteChipII();
  procedure ImportarForncedorChipII();
  procedure ImportarProdutoChipII();
  procedure ImportarCodigoBarras();

implementation

uses UDMImportacaoChipII, UDMBase, UClassCliente, UClassCidade, UManImportacaoWGestor, UClassGlobal,
  UClassImportacaoWGestor, UClassImportacaoCliente, UClassImportacaoDados, UClassImportacaoProduto, UClassFornecedor,
  UClassImportacaoFornecedor, UClassRecebimento, UClassImportacaoDATAC;

procedure AbrirConexaoChipII(Caminho : string);
begin
  with DMImportacaoChipII do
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
      ShowMessage('Base ChipII conectada com sucesso! - Pronto para iniciar importação.');
  end;
end;

procedure CarregarEmpresas;
begin
  DMImportacaoChipII.qryEmpresa.Close;
  DMImportacaoChipII.qryEmpresa.Open();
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

procedure ImportarClienteChipII();
var
  qryCliente : TFDQuery;
  dtsCliente : TdataSource;
  objCliente : TCliente;
  objCidade  : TCidade;
  vContador  : Integer;
  vCodCli    : Integer;
begin
  {Inicializando e conectando Querys}
  qryCliente := TFDQuery.Create(nil);
  qryCliente.Connection := DMImportacaoChipII.conGODR;
  qryCliente.Transaction := DMImportacaoChipII.fdtrnsImportacao;

  dtsCliente := TDataSource.Create(nil);
  dtsCliente.DataSet := qryCliente;

  {Inicializando Objeto Cliente (Instanciado da Classe Cliente)}
  objCliente := TCliente.Create;
  objCliente.CliCidade := TCidade.Create;

  vContador := 450;

  with qryCliente do
  begin
    Close;
    SQL.Clear;
//    // Aqui quando puxei somente cliente sem extensões.
//    SQL.Add('select                                        ');
//    SQL.Add('    cliente.codigo,                           ');
//    SQL.Add('    cliente.nome,                             ');
//    SQL.Add('    cliente.fantasia,                         ');
//    SQL.Add('    cliente.cnpj_cnpf,                        ');
//    SQL.Add('    cliente.ie_rg,                            ');
//    SQL.Add('    cliente.endereco,                         ');
//    SQL.Add('    cliente.numero,                           ');
//    SQL.Add('    cliente.bairro,                           ');
//    SQL.Add('    cliente.complemento,                      ');
//    SQL.Add('    cliente.cidade,                           ');
//    SQL.Add('    cliente.cep,                              ');
//    SQL.Add('    cliente.telefone,                         ');
//    SQL.Add('    cliente.celular,                          ');
//    SQL.Add('    cliente.fax,                              ');
//    SQL.Add('    cliente.email,                            ');
//    SQL.Add('    cliente.limite_credito,                   ');
//    SQL.Add('    cliente.cadastro,                         ');
//    SQL.Add('    cliente.observacoes,                      ');
//    SQL.Add('    cliente.nascimento,                       ');
//    SQL.Add('    cliente.est_civil,                        ');
//    SQL.Add('    cliente.situacao,                         ');
//    SQL.Add('    cliente.profissao                         ');
//    SQL.Add('from cliente                                  ');
//    SQL.Add('order by cliente.codigo                       ');
    // Aqui vou puxar com extensões em outras tabelas.
    SQL.Add(' select                                                       ');
    SQL.Add(' agentes.id,                                                  ');
    SQL.Add(' agentes.nome,                                                ');
    SQL.Add(' agentes.fantasia,                                            ');
    SQL.Add(' agentes.tipo,                                                ');
    SQL.Add(' agentes.doc,                                                 ');
    SQL.Add(' enderecos.logradouro,                                        ');
    SQL.Add(' enderecos.numero,                                            ');
    SQL.Add(' enderecos.complemento,                                       ');
    SQL.Add(' enderecos.bairro,                                            ');
    SQL.Add(' cidades.cidade,                                              ');
    SQL.Add(' enderecos.cep,                                               ');
    SQL.Add(' clientes.limite,                                             ');
    SQL.Add(' coalesce(clientes.codigo, 0) as codigo,                      ');
    SQL.Add(' clientes.cadastro                                            ');
    SQL.Add(' from agentes                                                 ');
    SQL.Add(' left outer join clientes on (agentes.id = clientes.id)       ');
    SQL.Add(' left outer join enderecos on (agentes.id = enderecos.agente) ');
    SQL.Add(' left outer join cidades on (enderecos.cidade = cidades.id)   ');
    SQL.Add(' order by agentes.id                                          ');

    Open;
  end;
  with frmImportacaoWgestor do
  begin
    gridChipII.DataSource := nil;
    gridChipII.Columns.Clear;
    qryCliente.DisableControls;
    gridChipII.DataSource := dtsCliente;
    qryCliente.EnableControls;
    lblImportandoChipII.Caption := lblImportandoChipII.Caption + 'Importando';
  end;

  qryCliente.First;
  while not qryCliente.Eof do
  begin
    //Carregar o objeto
    with objCliente do
    begin

      if (qryCliente.FieldByName('codigo').AsInteger > 0) then
         begin
            CliId := qryCliente.FieldByName('codigo').AsInteger;
         end
      else
      begin
        vContador := vContador + 1;
        CliId := vContador;
      end;

      if qryCliente.FieldByName('tipo').AsString = 'F' then   // Length(qryCliente.FieldByName('doc').AsString) <= 14 then
      begin      //Pessoa física
        CliTipoPessoa := 'F';
        CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('doc').AsString), 0, 14);
        CliIeRg       := ' '; //Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('ie_rg').AsString), 0, 18);
      end                                          //   config
      else       //Pessoa jurídica
      //if Length(qryCliente.FieldByName('doc').AsString) > 14 then
      begin
        CliTipoPessoa := 'J';
        CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('doc').AsString), 0, 14);
        CliIeRg       := 'ISENTO'; //Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('ie_rg').AsString), 0, 18);
      end;

      CliRSocialNome     := Trim(Copy(qryCliente.FieldByName('nome').AsString, 0, 100));
      CliFantasiaApelido := Trim(Copy(qryCliente.FieldByName('fantasia').AsString, 0, 100));
      CliEndereco        := Trim(Copy(qryCliente.FieldByName('logradouro').AsString, 0, 100));
      CliNumero          := Trim(Copy(qryCliente.FieldByName('numero').AsString, 0, 10));
      CliComplemento     := Trim(Copy(qryCliente.FieldByName('complemento').AsString, 0, 20));
      CliCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('cep').AsString), 0, 10));
      CliBairro          := Trim(Copy(qryCliente.FieldByName('bairro').AsString, 0, 50));

//      {Para obter o código correto da cidade}
      if (RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('cidade').AsString)) < 1 then
      begin
        CliObservacao := 'CIDADE: ' + Copy(qryCliente.FieldByName('cidade').AsString, 0, 100);
      end
      else
      begin
        objCliente.CliCidade.CidId := RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('cidade').AsString);
        CliObservacao   := ' ';   //Trim(Copy(qryCliente.FieldByName('observacoes').AsString, 0, 100));
      end;



      CliTelefone     := ' '; // Trim(Copy(qryCliente.FieldByName('telefone').AsString, 0, 20));
      CliFax          := ' '; //Trim(Copy(qryCliente.FieldByName('fax').AsString, 0, 20));
      CliCelular      := ' '; //Trim(Copy(qryCliente.FieldByName('celular').AsString, 0, 20));
      CliEmail        := EmptyStr;
      CliContato      := EmptyStr;

      if (qryCliente.FieldByName('cadastro').AsDateTime > 0) then
        CliDtCadastro := qryCliente.FieldByName('cadastro').AsDateTime
      else
        CliDtCadastro := getNow;

      CliDtNascimento := getNow; //qryCliente.FieldByName('nascimento').AsDateTime;

//      if (qryCliente.FieldByName('situacao').AsString <> 'Ativo') then
//        CliStatus := 'I'
//      else
        CliStatus := 'A';

      CliLimiteCredito := qryCliente.FieldByName('limite').AsCurrency;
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
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoChipII.qryEmpresa.FieldByName('EMP_ID').AsInteger, objCliente.CliId, 'TB_CLIENTE');
  // Destruir Objetos
  FreeAndNil(objCliente);
  FreeAndNil(objCidade);
  Mensagem(qryCliente.RecordCount, 'CLIENTES');
end;

procedure ImportarForncedorChipII();
var
  qryFornecedor : TFDQuery;
  dtsForncedor : TdataSource;
  objFornecedor : TFornecedor;
  objCidade : TCidade;
begin
  {Inicializando e conectando Querys}
  qryFornecedor := TFDQuery.Create(nil);
  qryFornecedor.Connection := DMImportacaoChipII.conGODR;
  qryFornecedor.Transaction := DMImportacaoChipII.fdtrnsImportacao;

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
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoChipII.qryEmpresa.FieldByName('EMP_ID').AsInteger, objFornecedor.ForId, 'TB_FORNECEDOR');
  // Destruir Objetos
  FreeAndNil(objFornecedor);
  FreeAndNil(objCidade);
  Mensagem(qryFornecedor.RecordCount, 'FORNECEDORES');
end;

procedure ImportarProdutoChipII();
var
  qryProduto : TFDQuery;
  qryBarras : TFDQuery;
  dtsProduto : TdataSource;
  objProduto : TProduto;
  objProdutoTributo : TProdutoTributo;
  vIdBarras : Integer;
  vIdBancoOrigem : Integer;
  vMeuId : integer;
  vPrincipal : string;

begin
  {Inicializando e conectando Querys}
  qryProduto := TFDQuery.Create(nil);
  qryProduto.Connection := DMImportacaoChipII.conGODR;
  qryProduto.Transaction := DMImportacaoChipII.fdtrnsImportacao;

  qryBarras := TFDQuery.Create(nil);
  qryBarras.Connection := DMImportacaoChipII.conGODR;
  qryBarras.Transaction := DMImportacaoChipII.fdtrnsImportacao;

  dtsProduto := TDataSource.Create(nil);
  dtsProduto.DataSet := qryProduto;

  {Inicializando Objeto Produto (Instanciado da Calsse Produto)}
  objProduto := TProduto.Create;

  {Inicializando Objeto Produto Tributo(Instanciado da Calsse Produto)}
  objProdutoTributo := TProdutoTributo.Create;

  vIdBancoOrigem := 0;
  vMeuId := 1;

  with qryProduto do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' select                                                                 ');
    SQL.Add(' produtos.id,                                                           ');
    SQL.Add(' produtos.unidade,                                                      ');
    SQL.Add(' produtos.secao,                                                        ');
    SQL.Add(' produtos.grupo,                                                        ');
    SQL.Add(' produtos.marca,                                                        ');
    SQL.Add(' produtos.trib,                                                         ');
    SQL.Add(' produtos.tamanho,                                                      ');
    SQL.Add(' produtos.descricao,                                                    ');
    SQL.Add(' produtos.datacadastro,                                                 ');
    SQL.Add(' ec_expt_produto.vcusto,                                                ');
    SQL.Add(' ec_expt_produto.vpreco,                                                ');
    SQL.Add(' ec_expt_produto.ncm_codigoncmpadrao,                                   ');
    SQL.Add(' ec_expt_produto.cest_cod,                                              ');
    SQL.Add(' ec_expt_produto.tipotrib                                               ');
    SQL.Add('   from produtos                                                        ');
    SQL.Add(' left outer join ec_expt_produto on (produtos.id = ec_expt_produto.id)  ');
    SQL.Add(' order by produtos.id                                                   ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    gridChipII.DataSource := nil;
    gridChipII.Columns.Clear;
    qryProduto.DisableControls;
    gridChipII.DataSource := dtsProduto;
    qryProduto.EnableControls;
    lblImportandoChipII.Caption := lblImportandoChipII.Caption + 'Importando';
  end;

  qryProduto.First;
  while not qryProduto.Eof do
  begin
    //Carregar o objeto
    with objProduto do
    begin
      vIdBancoOrigem := qryProduto.FieldByName('id').AsInteger;

      PrdID := vMeuId;

      //if (qryProduto.FieldByName('situacao').AsString <> 'Inativo') then
        PrdStatus := 'A';
      //else
      //  PrdStatus := 'I';

      PrdDescricao       := Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(Copy(qryProduto.FieldByName('descricao').AsString, 0, 100), True));
      PrdGrupo           := qryProduto.FieldByName('grupo').AsInteger;;
      PrdMarca           := qryProduto.FieldByName('marca').AsInteger;;

      if (qryProduto.FieldByName('unidade').AsString <> EmptyStr) then
         begin
            PrdUNCompra      := Trim(Copy(qryProduto.FieldByName('unidade').AsString, 0, 3));
            PrdUNVenda       := Trim(Copy(qryProduto.FieldByName('unidade').AsString, 0, 3))
         end
      else
         begin
            PrdUNCompra      := 'UN';
            PrdUNVenda      := 'UN';
         end;

      PrdPrecoCusto      := qryProduto.FieldByName('vcusto').AsCurrency;
      PrdPrecoVenda      := qryProduto.FieldByName('vpreco').AsCurrency;
      PrdNCM             := Trim(Copy(qryProduto.FieldByName('ncm_codigoncmpadrao').AsString, 0, 8));
      // PrdCodBarras       := qryProduto.FieldByName('ean').AsString;
      PrdControlaEstoque := 'S';
      PrdEstoqueMinimo   := 1;
      PrdEstoque         := 0;     //qryProduto.FieldByName('qtd').AsCurrency;
      PrdCaixaMaster     := 1;
      PrdTipoProduto     := 'N';
      PrdPercentualComissao := 0;  //qryProduto.FieldByName('comissao').AsCurrency;
      PrdCalculaComissao := 'S';
      PrdAplicaDesconto := 'S';
      PrdCalculaComissao := 'S';

      objProdutoTributo.PrdtIcmsCst := '00';
      objProdutoTributo.PrdtTributacaoECF := 'T';
      objProdutoTributo.PrdtIcmsCsosn := '102';

      case (AnsiIndexStr((qryProduto.FieldByName('tipotrib').AsString), ['I', 'F','T07', 'T18', 'T25'])) of

        0: begin
              objProdutoTributo.PrdtIcmsCst := '40';
              objProdutoTributo.PrdtTributacaoECF := 'I';
              objProdutoTributo.PrdtIcmsCsosn := '103';
           end;
        1: begin
              objProdutoTributo.PrdtIcmsCst := '60';
              objProdutoTributo.PrdtTributacaoECF := 'F';
              objProdutoTributo.PrdtIcmsCsosn := '500';
            end;

      end;

      objProdutoTributo.PrdtProduto        := objProduto.PrdID;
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

   end;

    {Incluir o Produto}
    if (UClassImportacaoProduto.IncluirProduto(objProduto, objProdutoTributo) = True) then
    begin
       //Inclusão dos Códigos de Barras do produto nas referidas tabelas
        with qryBarras do
        begin
          Close;
          SQL.Clear;
          SQL.Add('select ean from eans where produto = :produto');
          ParamByName('produto').AsInteger := vIdBancoOrigem;
          Open;

          vIdBarras := 1;
          vPrincipal := 'S';

          First;
          while not Eof do
          begin
            if vIdBarras > 1 then
              vPrincipal := 'N';


            UClassImportacaoProduto.IncluirCodigosBarras(TGlobal.GetInstance.EmpId,
                                                         objProduto.PrdID,
                                                         qryBarras.FieldByName('ean').AsString, //objProduto.PrdCodBarras,
                                                         IntToStr(vIdBarras),
                                                         vPrincipal,
                                                         DMBase.fdtrnsBase);
            Inc(vIdBarras);
            Next;
          end;
        end;

       qryProduto.Next;
       Inc(vMeuId);
    end
    else
    begin
      ShowMessage('Erro ao incluir Produto na base de dados.');
      Exit;
    end;

  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoChipII.qryEmpresa.FieldByName('EMP_ID').AsInteger, objProduto.PrdID, 'PRODUTOS');
  // Destruir Objetos
  FreeAndNil(objProduto);
  FreeAndNil(objProdutoTributo);
  Mensagem(qryProduto.RecordCount, 'PRODUTOS');
end;

procedure ImportarCodigoBarras();
var
  qryCodBarras : TFDQuery;
  dtsCodBarras : TdataSource;
  objCodBarras : TProdutoCodBarras;

begin
  {Inicializando e conectando Querys}
  qryCodBarras := TFDQuery.Create(nil);
  qryCodBarras.Connection := DMImportacaoChipII.conGODR;
  qryCodBarras.Transaction := DMImportacaoChipII.fdtrnsImportacao;

  dtsCodBarras := TDataSource.Create(nil);
  dtsCodBarras.DataSet := qryCodBarras;

  {Inicializando Objeto Produto (Instanciado da Calsse Produto)}
  objCodBarras := TProdutoCodBarras.Create;

  with qryCodBarras do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' select                                                ');
    SQL.Add(' produtos.id,                                          ');
    SQL.Add(' produtos.descricao,                                   ');
    SQL.Add(' eans.produto                                          ');
    SQL.Add(' from produtos                                         ');
    SQL.Add(' right outer join eans on (produtos.id = eans.produto) ');
    SQL.Add(' order by produtos.id                                  ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    gridChipII.DataSource := nil;
    gridChipII.Columns.Clear;
    qryCodBarras.DisableControls;
    gridChipII.DataSource := dtsCodBarras;
    qryCodBarras.EnableControls;
    lblImportandoChipII.Caption := lblImportandoChipII.Caption + 'Importando Codigo de barras';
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
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoChipII.qryEmpresa.FieldByName('EMP_ID').AsInteger, objCodBarras.PrdcProduto, 'TB_PROD_CODIGO_BARRAS');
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

end.

