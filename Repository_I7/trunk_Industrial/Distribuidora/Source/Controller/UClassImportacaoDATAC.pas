unit UClassImportacaoDATAC;

interface

  uses System.SysUtils, Vcl.Dialogs, Vcl.Forms, firedac.comp.client, Data.DB, System.StrUtils, UClassProduto;

  procedure AbrirConexaoDATAC(Caminho : string);
  procedure CarregarEmpresas;
  procedure Mensagem(QtdRegistros : Integer; Tabela : string);
  function RetornaMeuCodigoCidadePorCodIBGE(CodIBGE : String) : integer;
  procedure ImportarClienteDATAC();
  procedure ImportarProdutoDATAC;
  procedure ImportarGrupoDATAC;
  procedure ImportarVendedorDATAC;
  procedure ImportarFornecedorDATAC;

  procedure ImportarProdutoMichel;

implementation

uses UDMImportacaoDATAC, UDMBase, UManImportacaoWGestor, UClassCliente, UClassCidade, UClassGlobal,
  UClassImportacaoCliente, UClassImportacaoDados, UClassImportacaoProduto, UDMImportacaoGDOR, UClassProdGrupo,
  UClassVendedor, UClassImportacaoVendedor, UClassFornecedor, UClassImportacaoFornecedor;

procedure AbrirConexaoDATAC(Caminho : string);
begin
  with DMImportacaoDATAC do
  begin
    try
      conDATAC.Params.Values['Database'] := trim(Caminho);
      conDATAC.Params.Values['Server'] := DMBase.fdconBase.Params.Values['Server'];
      Link.VendorLib := dmbase.fdlnkBase.VendorLib;
      conDATAC.Connected := True;
    except
      ShowMessage('Falha ao concectao ao banco de dados DATAC.');
    end;
    if (conDATAC.Connected = true) then
      ShowMessage('Base DATAC conectada com sucesso! - Pronto para iniciar importação.');
  end;
end;

procedure CarregarEmpresas;
begin
  DMImportacaoDATAC.fdqryEmpresa.Close;
  DMImportacaoDATAC.fdqryEmpresa.Open();
end;

procedure Mensagem(QtdRegistros : Integer; Tabela : string);
begin
  with frmImportacaoWgestor do
  begin
    lblImportandoDATAC.Caption := IntToStr(QtdRegistros);
    lblStatusDATAC.Caption := 'Status : Importação de ' + Tabela + ' concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE ' + Tabela + '.',  mtInformation, [mbOK], 0);
end;

procedure ImportarClienteDATAC;
var
  qryCliente : TFDQuery;
  dtsCliente : TdataSource;
  objCliente : TCliente;
  objCidade : TCidade;
begin
  {Inicializando e conectando Querys}
  qryCliente := TFDQuery.Create(nil);
  qryCliente.Connection := DMImportacaoDATAC.conDATAC;
  qryCliente.Transaction := DMImportacaoDATAC.fdtrnsImportacao;

  dtsCliente := TDataSource.Create(nil);
  dtsCliente.DataSet := qryCliente;

  {Inicializando Objeto Cliente (Instanciado da Classe Cliente)}
  objCliente := TCliente.Create;
  objCliente.CliCidade := TCidade.Create;

  with qryCliente do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                                                                                        ');
    SQL.Add('    pessoa.codigo,                                                                                            ');
    SQL.Add('    pessoa.cnpjcpf,                                                                                           ');
    SQL.Add('    pessoa.ie,                                                                                                ');
    SQL.Add('    pessoa.identidade,                                                                                        ');
    SQL.Add('    pessoa.nome,                                                                                              ');
    SQL.Add('    pessoa.usual,                                                                                             ');
    SQL.Add('    pessoa.endereco,                                                                                          ');
    SQL.Add('    pessoa.numero,                                                                                            ');
    SQL.Add('    pessoa.complemento,                                                                                       ');
    SQL.Add('    pessoa.bairro,                                                                                            ');
    SQL.Add('    pessoa.cidade,                                                                                            ');
    SQL.Add('    pessoa.cep,                                                                                               ');
    SQL.Add('    pessoa.contato,                                                                                           ');
    SQL.Add('    pessoa.cadastro,                                                                                          ');
    SQL.Add('    pessoa.tipo,                                                                                              ');
    SQL.Add('    pessoa.ativo,                                                                                             ');
    SQL.Add('    pessoa.observacao,                                                                                        ');
    SQL.Add('    pessoa.ddd,                                                                                               ');
    SQL.Add('    pessoa.telefone,                                                                                          ');
    SQL.Add('    pessoa.email,                                                                                             ');
    SQL.Add('    pessoa.faxddd,                                                                                            ');
    SQL.Add('    pessoa.fax,                                                                                               ');
    SQL.Add('    pessoa.grupo,                                                                                             ');
    SQL.Add('    cliente.limitecredito,                                                                                    ');
    SQL.Add('    cliente.vendedor,                                                                                         ');
    SQL.Add('    cidade.codigoibge                                                                                         ');
    SQL.Add('from pessoa                                                                                                   ');
    SQL.Add('   left outer join cliente on (pessoa.codigo = cliente.pessoa)                                                ');
    SQL.Add('   left outer join cidade on (pessoa.cidade = cidade.codigo)                                                  ');
    SQL.Add('where                                                                                                         ');
    SQL.Add('   (                                                                                                          ');
    SQL.Add('      (pessoa.ativo <> 0)                                                                                     ');
    SQL.Add('   )                                                                                                          ');
    SQL.Add('order by pessoa.codigo                                                                                        ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdDATAC.DataSource := nil;
    dbgrdDATAC.Columns.Clear;
    qryCliente.DisableControls;
    dbgrdDATAC.DataSource := dtsCliente;
    qryCliente.EnableControls;
    lblImportandoDATAC.Caption := lblImportandoDATAC.Caption + 'Importando';
  end;

  qryCliente.First;
  while not qryCliente.Eof do
  begin
    //Carregar o objeto
    with objCliente do
    begin
      CliId := qryCliente.FieldByName('codigo').AsInteger;

      if Length(qryCliente.FieldByName('cnpjcpf').AsString) <= 11 then
      begin      //Pessoa física
        CliTipoPessoa := 'F';
        CliCnpjCpf    := qryCliente.FieldByName('cnpjcpf').AsString;
        CliIeRg       := qryCliente.FieldByName('identidade').AsString;
      end
      else       //Pessoa jurídica
      if Length(qryCliente.FieldByName('cnpjcpf').AsString) > 11 then
      begin
        CliTipoPessoa := 'J';
        CliCnpjCpf    := qryCliente.FieldByName('cnpjcpf').AsString;
        CliIeRg       := qryCliente.FieldByName('ie').AsString;
      end;

      CliRSocialNome     := Trim(Copy(qryCliente.FieldByName('nome').AsString, 0, 100));
      CliFantasiaApelido := Trim(Copy(qryCliente.FieldByName('usual').AsString, 0, 100));
      CliEndereco        := Trim(Copy(qryCliente.FieldByName('endereco').AsString, 0, 100));
      CliNumero          := Trim(Copy(qryCliente.FieldByName('numero').AsString, 0, 10));
      CliComplemento     := Trim(Copy(qryCliente.FieldByName('complemento').AsString, 0, 20));
      CliCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('cep').AsString), 0, 10));
      CliBairro          := Trim(Copy(qryCliente.FieldByName('bairro').AsString, 0, 50));

      {Para obter o código correto da cidade}
      if (RetornaMeuCodigoCidadePorCodIBGE(qryCliente.FieldByName('codigoibge').AsString)) < 1 then
      begin
        CliObservacao := 'CIDADE: ' + Copy(qryCliente.FieldByName('cidade').AsString, 0, 100) + '. OBSERVACOES: ' +
                          Trim(Copy(qryCliente.FieldByName('observacao').AsString, 0, 100));
      end
      else
      begin
        objCliente.CliCidade.CidId := RetornaMeuCodigoCidadePorCodIBGE(qryCliente.FieldByName('codigoibge').AsString);
        CliObservacao   := Trim(Copy(qryCliente.FieldByName('observacao').AsString, 0, 100));
      end;

      CliTelefone     := Trim(Copy(qryCliente.FieldByName('ddd').AsString + qryCliente.FieldByName('telefone').AsString, 0, 20));
      CliFax          := Trim(Copy(qryCliente.FieldByName('faxddd').AsString + qryCliente.FieldByName('fax').AsString, 0, 20));
      CliEmail        := Trim(Copy(qryCliente.FieldByName('email').AsString, 0, 50));

      if (qryCliente.FieldByName('cadastro').AsDateTime > 0) then
        CliDtCadastro := qryCliente.FieldByName('cadastro').AsDateTime
      else
        CliDtCadastro := getNow;

      CliStatus := 'A';
      CliLimiteCredito := qryCliente.FieldByName('limitecredito').AsCurrency;
      CliVendedor      := qryCliente.FieldByName('vendedor').AsInteger;

      if (qryCliente.FieldByName('grupo').AsInteger <> 0) or not (qryCliente.FieldByName('grupo').IsNull) then
        CliGrupo       := qryCliente.FieldByName('grupo').AsInteger;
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
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoDATAC.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objCliente.CliId, 'TB_CLIENTE');
  // Destruir Objetos
  FreeAndNil(objCliente);
  FreeAndNil(objCidade);
  Mensagem(qryCliente.RecordCount, 'CLIENTES');
end;

function RetornaMeuCodigoCidadePorCodIBGE(CodIBGE : String) : integer;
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
        SQL.Add('select');
        SQL.Add('    tb_cidade.cid_id,');
        SQL.Add('    tb_cidade.cid_codigo_municipio');
        SQL.Add('from tb_cidade');
        SQL.Add('where');
        SQL.Add('(');
        SQL.Add('      (tb_cidade.cid_codigo_municipio = :cod_municipio)');
        SQL.Add(')');
        ParamByName('cod_municipio').AsString := CodIBGE;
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

procedure ImportarProdutoDATAC;
var
  qryProduto, qryBarras : TFDQuery;
  dtsProduto : TdataSource;
  objProduto : TProduto;
  objProdutoTributo : TProdutoTributo;
  vIdBarras : Integer;

begin
  {Inicializando e conectando Querys}
  qryProduto := TFDQuery.Create(nil);
  qryProduto.Connection := DMImportacaoDATAC.conDATAC;
  qryProduto.Transaction := DMImportacaoDATAC.fdtrnsImportacao;

  {Inicializando e conectando Querys}
  qryBarras := TFDQuery.Create(nil);
  qryBarras.Connection := DMImportacaoDATAC.conDATAC;
  qryBarras.Transaction := DMImportacaoDATAC.fdtrnsImportacao;

  dtsProduto := TDataSource.Create(nil);
  dtsProduto.DataSet := qryProduto;

  {Inicializando Objeto Produto (Instanciado da Calsse Produto)}
  objProduto := TProduto.Create;

  {Inicializando Objeto Produto Tributo(Instanciado da Calsse Produto)}
  objProdutoTributo := TProdutoTributo.Create;

  with qryProduto do
  begin
    Close;
    SQL.Clear;     //colocar codigo no lugar de codigoint
    SQL.Add('select                                                                                                                                                         ');
    SQL.Add('    produto.codigo,                                                                                                                                            ');
    SQL.Add('    produto.nome,                                                                                                                                              ');
    SQL.Add('    produto.grupo,                                                                                                                                             ');
    SQL.Add('    produto.unidade,                                                                                                                                           ');
    SQL.Add('    produto.fatorunidade,                                                                                                                                      ');
    SQL.Add('    produto.precovenda,                                                                                                                                        ');
    SQL.Add('    produto.custodireto,                                                                                                                                       ');
    SQL.Add('    produto.pesoliquido,                                                                                                                                       ');
    SQL.Add('    produto.pesobruto,                                                                                                                                         ');
    SQL.Add('    produto.posicao,                                                                                                                                           ');
    SQL.Add('    produto.cst,                                                                                                                                               ');
    SQL.Add('    produto.cstf,                                                                                                                                              ');
    SQL.Add('    produto.ativo,                                                                                                                                             ');
    SQL.Add('    produto.estoqueminimo,                                                                                                                                     ');
    SQL.Add('    produto.pcomissao,                                                                                                                                         ');
    SQL.Add('    produto.descricao,                                                                                                                                         ');
    SQL.Add('    produto.observacao,                                                                                                                                        ');
    SQL.Add('    produto.picm,                                                                                                                                              ');
    SQL.Add('    produto.cstipi,                                                                                                                                            ');
    SQL.Add('    produto.cstpis,                                                                                                                                            ');
    SQL.Add('    produto.cstcofins,                                                                                                                                         ');
    SQL.Add('    produto.ppis,                                                                                                                                              ');
    SQL.Add('    produto.pcofins,                                                                                                                                           ');
    SQL.Add('    produto.ecfst,                                                                                                                                             ');
    SQL.Add('    produto.qtdeembalagem,                                                                                                                                     ');
    SQL.Add('    produto.csosn,                                                                                                                                             ');
    SQL.Add('    produto.ent_csticms,                                                                                                                                       ');
    SQL.Add('    produto.ent_cstcofins,                                                                                                                                     ');
    SQL.Add('    produto.ent_cstpis,                                                                                                                                        ');
    SQL.Add('    produto.ent_cstipi,                                                                                                                                        ');
    SQL.Add('    produto.codigobarraembalagem,                                                                                                                              ');
    SQL.Add('    produto.codigobarra,                                                                                                                                       ');
    SQL.Add('    produto.ent_pcofins,                                                                                                                                       ');
    SQL.Add('    produto.ent_ppis,                                                                                                                                          ');
    SQL.Add('    produtoest.estoque,                                                                                                                                        ');
    SQL.Add('    cstcofins.codigo,                                                                                                                                          ');
    SQL.Add('    cstipi.codigo,                                                                                                                                             ');
    SQL.Add('    cstpis.codigo,                                                                                                                                             ');
    SQL.Add('    cst.codigo                                                                                                                                                 ');
    SQL.Add('from produto                                                                                                                                                   ');
    SQL.Add('   left outer join produtoest on (produto.codigo = produtoest.produto)                                                                                         ');
    SQL.Add('   left outer join cst on (produto.csosn = cst.codigo) and (produto.cst = cst.codigo) and (produto.cstf = cst.codigo) and (produto.ent_csticms = cst.codigo)   ');
    SQL.Add('   left outer join cstcofins on (produto.cstcofins = cstcofins.codigo) and (produto.ent_cstcofins = cstcofins.codigo)                                          ');
    SQL.Add('   left outer join cstipi on (produto.cstipi = cstipi.codigo) and (produto.ent_cstipi = cstipi.codigo)                                                         ');
    SQL.Add('   left outer join cstpis on (produto.cstpis = cstpis.codigo) and (produto.ent_cstpis = cstpis.codigo)                                                         ');
    SQL.Add('where                                                                                                                                                          ');
    SQL.Add('   (                                                                                                                                                           ');
    SQL.Add('      (produto.ativo <> 0)                                                                                                                                     ');
    SQL.Add('   )                                                                                                                                                           ');
    SQL.Add('order by produto.codigo                                                                                                                                        ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdDATAC.DataSource := nil;
    dbgrdDATAC.Columns.Clear;
    qryProduto.DisableControls;
    dbgrdDATAC.DataSource := dtsProduto;
    qryProduto.EnableControls;
    lblImportandoDATAC.Caption := lblImportandoGDOR.Caption + 'Importando';
  end;

  qryProduto.First;
  while not qryProduto.Eof do
  begin
    //Carregar o objeto
    try
      with objProduto do
      begin
        PrdID := qryProduto.FieldByName('codigo').AsInteger;
        PrdStatus := 'A';
        PrdDescricao       := Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(Copy(qryProduto.FieldByName('nome').AsString, 0, 100), True));
        PrdGrupo           := qryProduto.FieldByName('grupo').AsInteger;
        PrdMarca           := 1; //Diversos
        if (qryProduto.FieldByName('unidade').AsString <> EmptyStr) then
          PrdUNCompra      := Trim(Copy(qryProduto.FieldByName('unidade').AsString, 0, 3))
        else
          PrdUNCompra      := 'UN';

        if (qryProduto.FieldByName('unidade').AsString <> EmptyStr) then
          PrdUNVenda       := Trim(Copy(qryProduto.FieldByName('unidade').AsString, 0, 3))
        else
          PrdUNVenda       := 'UN';

        PrdPrecoCusto      := qryProduto.FieldByName('custodireto').AsCurrency;
        PrdPrecoVenda      := qryProduto.FieldByName('precovenda').AsCurrency;
        PrdNCM             := Trim(Copy(qryProduto.FieldByName('posicao').AsString, 0, 8));
        PrdCodBarras       := qryProduto.FieldByName('codigobarra').AsString;//emptystr;//
        PrdControlaEstoque := 'S';
        PrdEstoqueMinimo   := 1;
        {O estoque do data c não deve ser importado deste campo, pois é calculado pela tabela ESTOQUE, e não por este campo.}
        PrdEstoque         := qryProduto.FieldByName('estoque').AsCurrency;

  //      if ((qryProduto.FieldByName('fator').AsString <> EmptyStr)) and
  //         (not (qryProduto.FieldByName('fator').IsNull)) and
  //         ((qryProduto.FieldByName('fator').AsString <> 'Nulo')) and
  //         ((qryProduto.FieldByName('fator').AsString <> 'NULO')) then
          PrdCaixaMaster   := qryProduto.FieldByName('qtdeembalagem').AsCurrency;

        PrdTipoProduto     := 'N';
        PrdPercentualComissao := qryProduto.FieldByName('pcomissao').AsCurrency;
        PrdCalculaComissao := 'S';
        PrdAplicaDesconto := 'S';
        PrdCalculaComissao := 'S';

        {Tributação}
        case (AnsiIndexStr((qryProduto.FieldByName('cst').AsString), ['000', '040','060'])) of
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

        if (DMImportacaoDATAC.fdqryEmpresa.FieldByName('EMP_CRT').AsInteger <> 3) then
        begin
          objProdutoTributo.PrdtProduto        := qryProduto.FieldByName('codigoint').AsInteger;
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
          objProdutoTributo.PrdtProduto        := qryProduto.FieldByName('codigo').AsInteger;
          objProdutoTributo.PrdtTipoProduto    := '00';
          objProdutoTributo.PrdtIcmsOrigem     := '0';
          objProdutoTributo.PrdtIpiCst         := '53';

          if not (qryProduto.FieldByName('cstipi').IsNull) then
            objProdutoTributo.PrdtIpiAliq      := qryProduto.FieldByName('cstipi').AsCurrency;

          objProdutoTributo.PrdtIcmsRedBC      := 0;//qryProduto.FieldByName('icms_red').AsCurrency;
          objProdutoTributo.PrdtIcmsStRedBC    := 0;//qryProduto.FieldByName('icms_sub').AsCurrency;

          if not (qryProduto.FieldByName('picm').IsNull) then
            objProdutoTributo.PrdtIcmsAliq     := qryProduto.FieldByName('picm').AsCurrency;

          if not (qryProduto.FieldByName('ent_cstpis').IsNull) then
            objProdutoTributo.PrdtPisCstEnt    := qryProduto.FieldByName('ent_cstpis').AsString;

          if not (qryProduto.FieldByName('ent_ppis').IsNull) then
            objProdutoTributo.PrdtPisAliqEnt   := qryProduto.FieldByName('ent_ppis').AsCurrency;

          if not (qryProduto.FieldByName('cstpis').IsNull) then
            objProdutoTributo.PrdtPisCstSai    := qryProduto.FieldByName('cstpis').AsString;

          if not (qryProduto.FieldByName('ppis').IsNull) then
            objProdutoTributo.PrdtPisAliqSai     := qryProduto.FieldByName('ppis').AsCurrency;

          if not (qryProduto.FieldByName('ent_cstcofins').IsNull) then
            objProdutoTributo.PrdtConfinsCstEnt  := qryProduto.FieldByName('ent_cstcofins').AsString;

          if not (qryProduto.FieldByName('ent_pcofins').IsNull) then
            objProdutoTributo.PrdtConfinsAliqEnt := qryProduto.FieldByName('ent_pcofins').AsCurrency;

          if not (qryProduto.FieldByName('cstcofins').IsNull) then
          objProdutoTributo.PrdtConfinsCstSai  := qryProduto.FieldByName('cstcofins').AsString;

          if not (qryProduto.FieldByName('pcofins').IsNull) then
          objProdutoTributo.PrdtConfinsAliqSai := qryProduto.FieldByName('pcofins').AsCurrency;
        end;
      end;

      {Incluir o Produto}
      if (UClassImportacaoProduto.IncluirProduto(objProduto, objProdutoTributo) = True) then
      begin
//        UNIBELLE
//        with qryBarras do
//        begin
//          Close;
//          SQL.Clear;
//          SQL.Add('select codigobarra from produtoean where produto = :produto');
//          ParamByName('produto').AsInteger := objProduto.PrdID;
//          Open;
//
//          vIdBarras := 1;
//
//          First;
//          while not Eof do
//          begin
//            UClassImportacaoProduto.IncluirCodigosBarras(TGlobal.GetInstance.EmpId,
//                                                         objProduto.PrdID,
//                                                         objProduto.PrdCodBarras,  //ESTE FOI USADO NA UNIBELLE: qryBarras.FieldByName('codigobarra').AsString,
//                                                         IntToStr(vIdBarras),
//                                                         'S',
//                                                         DMBase.fdtrnsBase);
//            Inc(vIdBarras);
//            Next;
//          end;
//        end;
        qryProduto.Next;
      end
      else
      begin
        MessageDlg('Erro ao incluir Produto', mtWarning, [mbOK], 0);
        Exit;
      end;

    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, qryProduto), mtWarning, [mbOK], 0);
        Exit;
      end;
    end;
  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoDATAC.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objProduto.PrdID, 'TB_PRODUTO');
  // Destruir Objetos
  FreeAndNil(objProduto);
  FreeAndNil(objProdutoTributo);
  Mensagem(qryProduto.RecordCount, 'PRODUTOS');
end;

procedure ImportarGrupoDATAC;
var
  qryGrupo : TFDQuery;
  dtsGrupo : TdataSource;
  objGrupo : TProdGrupo;

begin
  {Inicializando e conectando Querys}
  qryGrupo := TFDQuery.Create(nil);
  qryGrupo.Connection := DMImportacaoDATAC.conDATAC;
  qryGrupo.Transaction := DMImportacaoDATAC.fdtrnsImportacao;

  dtsGrupo := TDataSource.Create(nil);
  dtsGrupo.DataSet := qryGrupo;

  {Inicializando Objeto Grupo (Instanciado da Classe ProtudoGrupo)}
  objGrupo := TProdGrupo.Create;

  with qryGrupo do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select CODIGO, NOME from PRODUTOGRP order by CODIGO  ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdDATAC.DataSource := nil;
    dbgrdDATAC.Columns.Clear;
    qryGrupo.DisableControls;
    dbgrdDATAC.DataSource := dtsGrupo;
    qryGrupo.EnableControls;
    lblImportandoDATAC.Caption := lblImportandoDATAC.Caption + 'Importando';
  end;

  qryGrupo.First;
  while not qryGrupo.Eof do
  begin
    //Carregar o objeto
    try
      with objGrupo do
      begin
        PGruId        := qryGrupo.FieldByName('codigo').AsInteger;
        PGruDescricao := Trim(Copy(qryGrupo.FieldByName('nome').AsString, 0, 100));
      end;

      {Incluir o Grupo}
      UClassImportacaoProduto.IncluirProdutoGrupo(TGlobal.GetInstance.EmpId, objGrupo, dmbase.fdtrnsBase);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, qryGrupo), mtWarning, [mbOK], 0);
        Exit;
      end;
    end;
    qryGrupo.Next;
  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoDATAC.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objGrupo.PGruId, 'TB_PROD_GRUPO');
  // Destruir Objetos
  FreeAndNil(objGrupo);
  Mensagem(qryGrupo.RecordCount, 'GRUPOS DE PRODUTOS.');
end;

procedure ImportarVendedorDATAC;
var
  qryVendedor : TFDQuery;
  dtsVendedor : TdataSource;
  objVendedor : TVendedor;

begin
  {Inicializando e conectando Querys}
  qryVendedor := TFDQuery.Create(nil);
  qryVendedor.Connection := DMImportacaoDATAC.conDATAC;
  qryVendedor.Transaction := DMImportacaoDATAC.fdtrnsImportacao;

  dtsVendedor := TDataSource.Create(nil);
  dtsVendedor.DataSet := qryVendedor;

  {Inicializando Objeto Vendedor (Instanciado da Classe Vendedor)}
  objVendedor := TVendedor.Create;

  with qryVendedor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                                                     ');
    SQL.Add('    pessoa.codigo,                                                         ');
    SQL.Add('    pessoa.cnpjcpf,                                                        ');
    SQL.Add('    pessoa.ie,                                                             ');
    SQL.Add('    pessoa.nome,                                                           ');
    SQL.Add('    pessoa.usual,                                                          ');
    SQL.Add('    pessoa.endereco,                                                       ');
    SQL.Add('    pessoa.numero,                                                         ');
    SQL.Add('    pessoa.complemento,                                                    ');
    SQL.Add('    pessoa.bairro,                                                         ');
    SQL.Add('    pessoa.cidade,                                                         ');
    SQL.Add('    pessoa.cep,                                                            ');
    SQL.Add('    pessoa.ativo,                                                          ');
    SQL.Add('    pessoa.observacao,                                                     ');
    SQL.Add('    pessoa.identidade,                                                     ');
    SQL.Add('    vendedor.pcomissao,                                                    ');
    SQL.Add('    cidade.codigoibge,                                                     ');
    SQL.Add('    pessoa.email,                                                          ');
    SQL.Add('    pessoa.faxddd,                                                         ');
    SQL.Add('    pessoa.fax,                                                            ');
    SQL.Add('    pessoa.ddd,                                                            ');
    SQL.Add('    pessoa.telefone                                                        ');
    SQL.Add('from vendedor                                                              ');
    SQL.Add('   left outer join pessoa on (vendedor.pessoa = pessoa.codigo)             ');
    SQL.Add('   left outer join cidade on (pessoa.cidade = cidade.codigo)               ');
    SQL.Add('order by pessoa.codigo                                                     ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdDATAC.DataSource := nil;
    dbgrdDATAC.Columns.Clear;
    qryVendedor.DisableControls;
    dbgrdDATAC.DataSource := dtsVendedor;
    qryVendedor.EnableControls;
    lblImportandoDATAC.Caption := lblImportandoDATAC.Caption + 'Importando';
  end;

  qryVendedor.First;
  while not qryVendedor.Eof do
  begin
    //Carregar o objeto
    try
      with objVendedor do
      begin
        VdrId := qryVendedor.FieldByName('codigo').AsInteger;

        if Length(qryVendedor.FieldByName('cnpjcpf').AsString) <= 11 then
        begin      //Pessoa física
          VdrTipoPessoa := 'F';
          VdrCnpjCpf    := qryVendedor.FieldByName('cnpjcpf').AsString;
          VdrIERG       := qryVendedor.FieldByName('identidade').AsString;
        end
        else       //Pessoa jurídica
        if Length(qryVendedor.FieldByName('cnpjcpf').AsString) > 11 then
        begin
          VdrTipoPessoa := 'J';
          VdrCnpjCpf    := qryVendedor.FieldByName('cnpjcpf').AsString;
          VdrIERG       := qryVendedor.FieldByName('ie').AsString;
        end;

        VdrRSocialNome    := Trim(Copy(qryVendedor.FieldByName('nome').AsString, 0, 100));
        VdrApelido        := Trim(Copy(qryVendedor.FieldByName('usual').AsString, 0, 100));
        VdrEndereco       := Trim(Copy(qryVendedor.FieldByName('endereco').AsString, 0, 100));
        VdrComplemento    := Trim(Copy(qryVendedor.FieldByName('complemento').AsString, 0, 20));
        VdrNumero         := Trim(Copy(qryVendedor.FieldByName('numero').AsString, 0, 10));
        VdrBairro         := Trim(Copy(qryVendedor.FieldByName('bairro').AsString, 0, 50));

        {Para obter o código correto da cidade}
        if (RetornaMeuCodigoCidadePorCodIBGE(qryVendedor.FieldByName('codigoibge').AsString)) < 1 then
        begin
          VdrObservacao := 'CIDADE: ' + Copy(qryVendedor.FieldByName('cidade').AsString, 0, 100) + '. OBSERVACOES: ' +
                            Trim(Copy(qryVendedor.FieldByName('observacao').AsString, 0, 100));
        end
        else
        begin
          objVendedor.VdrCidade     := RetornaMeuCodigoCidadePorCodIBGE(qryVendedor.FieldByName('codigoibge').AsString);
          objVendedor.VdrObservacao := Trim(Copy(qryVendedor.FieldByName('observacao').AsString, 0, 100));
        end;

        VdrCep            := Trim(Copy(qryVendedor.FieldByName('cep').AsString, 0, 10));
        VdrTelefone       := qryVendedor.FieldByName('ddd').AsString + qryVendedor.FieldByName('telefone').AsString;
        VdrFax            := qryVendedor.FieldByName('faxddd').AsString + qryVendedor.FieldByName('fax').AsString;
        VdrEmail          := Trim(Copy(qryVendedor.FieldByName('email').AsString, 0, 50));
        if (qryVendedor.FieldByName('ativo').AsInteger <> 0) then
          VdrStatus       := 'A'
        else
          VdrStatus       := 'I';

        VdrComissao       := qryVendedor.FieldByName('pcomissao').AsCurrency;
      end;

      {Incluir o Vendedor}
      UClassImportacaoVendedor.IncluirVendedor(objVendedor);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, qryVendedor), mtWarning, [mbOK], 0);
        Exit;
      end;
    end;
    qryVendedor.Next;
  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoDATAC.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objVendedor.VdrId, 'TB_VENDEDOR');
  // Destruir Objetos
  FreeAndNil(objVendedor);
  Mensagem(qryVendedor.RecordCount, 'VENDEDORES.');
end;

procedure ImportarFornecedorDATAC;
var
  qryFornecedor : TFDQuery;
  dtsFornecedor : TdataSource;
  objFornecedor : TFornecedor;
  objCidade : TCidade;
begin
  {Inicializando e conectando Querys}
  qryFornecedor := TFDQuery.Create(nil);
  qryFornecedor.Connection := DMImportacaoDATAC.conDATAC;
  qryFornecedor.Transaction := DMImportacaoDATAC.fdtrnsImportacao;

  dtsFornecedor := TDataSource.Create(nil);
  dtsFornecedor.DataSet := qryFornecedor;

  {Inicializando Objeto Fornecedor (Instanciado da Classe Fornecedor)}
  objFornecedor := TFornecedor.Create;
  objFornecedor.ForCidade := TCidade.Create;

  with qryFornecedor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                                                                                        ');
    SQL.Add('    pessoa.codigo,                                                                                            ');
    SQL.Add('    pessoa.cnpjcpf,                                                                                           ');
    SQL.Add('    pessoa.ie,                                                                                                ');
    SQL.Add('    pessoa.identidade,                                                                                        ');
    SQL.Add('    pessoa.nome,                                                                                              ');
    SQL.Add('    pessoa.usual,                                                                                             ');
    SQL.Add('    pessoa.endereco,                                                                                          ');
    SQL.Add('    pessoa.numero,                                                                                            ');
    SQL.Add('    pessoa.complemento,                                                                                       ');
    SQL.Add('    pessoa.bairro,                                                                                            ');
    SQL.Add('    pessoa.cidade,                                                                                            ');
    SQL.Add('    pessoa.cep,                                                                                               ');
    SQL.Add('    pessoa.contato,                                                                                           ');
    SQL.Add('    pessoa.cadastro,                                                                                          ');
    SQL.Add('    pessoa.tipo,                                                                                              ');
    SQL.Add('    pessoa.ativo,                                                                                             ');
    SQL.Add('    pessoa.observacao,                                                                                        ');
    SQL.Add('    pessoa.ddd,                                                                                               ');
    SQL.Add('    pessoa.telefone,                                                                                          ');
    SQL.Add('    pessoa.email,                                                                                             ');
    SQL.Add('    pessoa.faxddd,                                                                                            ');
    SQL.Add('    pessoa.fax,                                                                                               ');
    SQL.Add('    cidade.codigoibge                                                                                         ');
    SQL.Add('from fornecedor                                                                                               ');
    SQL.Add('   left outer join pessoa on (fornecedor.pessoa = pessoa.codigo)                                              ');
    SQL.Add('   left outer join cidade on (pessoa.cidade = cidade.codigo)                                                  ');
    SQL.Add('where                                                                                                         ');
    SQL.Add('   (                                                                                                          ');
    SQL.Add('      (pessoa.ativo <> 0)                                                                                     ');
    SQL.Add('   )                                                                                                          ');
    SQL.Add('order by pessoa.codigo                                                                                        ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdDATAC.DataSource := nil;
    dbgrdDATAC.Columns.Clear;
    qryFornecedor.DisableControls;
    dbgrdDATAC.DataSource := dtsFornecedor;
    qryFornecedor.EnableControls;
    lblImportandoDATAC.Caption := lblImportandoDATAC.Caption + 'Importando';
  end;

  qryFornecedor.First;
  while not qryFornecedor.Eof do
  begin
    //Carregar o objeto
    with objFornecedor do
    begin
      ForId := qryFornecedor.FieldByName('codigo').AsInteger;

      if Length(qryFornecedor.FieldByName('cnpjcpf').AsString) <= 11 then
      begin      //Pessoa física
        ForTipoPessoa := 'F';
        ForCnpjCpf    := qryFornecedor.FieldByName('cnpjcpf').AsString;
        ForIeRg       := qryFornecedor.FieldByName('identidade').AsString;
      end
      else       //Pessoa jurídica
      if Length(qryFornecedor.FieldByName('cnpjcpf').AsString) > 11 then
      begin
        ForTipoPessoa := 'J';
        ForCnpjCpf    := qryFornecedor.FieldByName('cnpjcpf').AsString;
        ForIeRg       := qryFornecedor.FieldByName('ie').AsString;
      end;

      ForRSocialNome     := Trim(Copy(qryFornecedor.FieldByName('nome').AsString, 0, 100));
      ForFantasiaApelido := Trim(Copy(qryFornecedor.FieldByName('usual').AsString, 0, 100));
      ForEndereco        := Trim(Copy(qryFornecedor.FieldByName('endereco').AsString, 0, 100));
      ForNumero          := Trim(Copy(qryFornecedor.FieldByName('numero').AsString, 0, 10));
      ForComplemento     := Trim(Copy(qryFornecedor.FieldByName('complemento').AsString, 0, 20));
      ForCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('cep').AsString), 0, 10));
      ForBairro          := Trim(Copy(qryFornecedor.FieldByName('bairro').AsString, 0, 50));

      {Para obter o código correto da cidade}
      if (RetornaMeuCodigoCidadePorCodIBGE(qryFornecedor.FieldByName('codigoibge').AsString)) < 1 then
      begin
        ForObservacao := 'CIDADE: ' + Copy(qryFornecedor.FieldByName('cidade').AsString, 0, 100) + '. OBSERVACOES: ' +
                          Trim(Copy(qryFornecedor.FieldByName('observacao').AsString, 0, 100));
      end
      else
      begin
        objFornecedor.ForCidade.CidId := RetornaMeuCodigoCidadePorCodIBGE(qryFornecedor.FieldByName('codigoibge').AsString);
        ForObservacao   := Trim(Copy(qryFornecedor.FieldByName('observacao').AsString, 0, 100));
      end;

      ForTelefone     := Trim(Copy(qryFornecedor.FieldByName('ddd').AsString + qryFornecedor.FieldByName('telefone').AsString, 0, 20));
      ForFax          := Trim(Copy(qryFornecedor.FieldByName('faxddd').AsString + qryFornecedor.FieldByName('fax').AsString, 0, 20));
      ForEmail        := Trim(Copy(qryFornecedor.FieldByName('email').AsString, 0, 50));

      if (qryFornecedor.FieldByName('cadastro').AsDateTime > 0) then
        ForDtCadastro := qryFornecedor.FieldByName('cadastro').AsDateTime
      else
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
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoDATAC.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objFornecedor.ForId, 'TB_FORNECEDOR');
  // Destruir Objetos
  FreeAndNil(objFornecedor);
  FreeAndNil(objCidade);
  Mensagem(qryFornecedor.RecordCount, 'FORNECEDORES');
end;

procedure ImportarProdutoMichel;
var
  qryProduto, qryBarras : TFDQuery;
  dtsProduto : TdataSource;
  objProduto : TProduto;
  objProdutoTributo : TProdutoTributo;
  vIdBarras : Integer;

begin
  {Inicializando e conectando Querys}
  qryProduto := TFDQuery.Create(nil);
  qryProduto.Connection := DMImportacaoDATAC.conDATAC;
  qryProduto.Transaction := DMImportacaoDATAC.fdtrnsImportacao;

  {Inicializando e conectando Querys}
  qryBarras := TFDQuery.Create(nil);
  qryBarras.Connection := DMImportacaoDATAC.conDATAC;
  qryBarras.Transaction := DMImportacaoDATAC.fdtrnsImportacao;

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
    SQL.Add('select                                              ');
    SQL.Add('    c000025.codigo,                                 ');
    SQL.Add('    c000025.codbarra,                               ');
    SQL.Add('    c000025.produto,                                ');
    SQL.Add('    c000025.unidade,                                ');
    SQL.Add('    c000025.data_cadastro,                          ');
    SQL.Add('    c000025.precocusto,                             ');
    SQL.Add('    c000025.precovenda,                             ');
    SQL.Add('    c000025.estoque,                                ');
    SQL.Add('    c000025.estoqueminimo                           ');
    SQL.Add('from c000025                                        ');
    SQL.Add('order by c000025.codigo                             ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdDATAC.DataSource := nil;
    dbgrdDATAC.Columns.Clear;
    qryProduto.DisableControls;
    dbgrdDATAC.DataSource := dtsProduto;
    qryProduto.EnableControls;
    lblImportandoDATAC.Caption := lblImportandoGDOR.Caption + 'Importando';
  end;

  qryProduto.First;
  while not qryProduto.Eof do
  begin
    //Carregar o objeto
    try
      with objProduto do
      begin
        PrdID := qryProduto.FieldByName('codigo').AsInteger;
        PrdStatus := 'A';
        PrdDescricao       := Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(Copy(qryProduto.FieldByName('produto').AsString, 0, 100), True));
        PrdGrupo           := 1;//qryProduto.FieldByName('grupo').AsInteger;
        PrdMarca           := 1; //Diversos
        if (qryProduto.FieldByName('unidade').AsString <> EmptyStr) then
          PrdUNCompra      := Trim(Copy(qryProduto.FieldByName('unidade').AsString, 0, 2))
        else
          PrdUNCompra      := 'UN';

        if (qryProduto.FieldByName('unidade').AsString <> EmptyStr) then
          PrdUNVenda       := Trim(Copy(qryProduto.FieldByName('unidade').AsString, 0, 2))
        else
          PrdUNVenda       := 'UN';

        PrdPrecoCusto      := qryProduto.FieldByName('precocusto').AsCurrency;
        PrdPrecoVenda      := qryProduto.FieldByName('precovenda').AsCurrency;
        //PrdNCM             := Trim(Copy(qryProduto.FieldByName('posicao').AsString, 0, 8));
        PrdCodBarras       := qryProduto.FieldByName('codbarra').AsString;//emptystr;//
        PrdControlaEstoque := 'S';
        PrdEstoqueMinimo   := qryProduto.FieldByName('estoqueminimo').AsCurrency;
        PrdEstoque         := qryProduto.FieldByName('estoque').AsCurrency;
        PrdCaixaMaster     := 0;
        PrdTipoProduto     := 'N';
        PrdPercentualComissao := 0;
        PrdCalculaComissao := 'S';
        PrdAplicaDesconto := 'S';
        PrdCalculaComissao := 'S';

        {Tributação}
        objProdutoTributo.PrdtIcmsCst        := '60';
        objProdutoTributo.PrdtTributacaoECF  := 'F';
        objProdutoTributo.PrdtIcmsCsosn      := '500';
        objProdutoTributo.PrdtProduto        := qryProduto.FieldByName('codigo').AsInteger;
        objProdutoTributo.PrdtTipoProduto    := '00';
        objProdutoTributo.PrdtIcmsOrigem     := '0';
        objProdutoTributo.PrdtIpiCst         := '53';
        objProdutoTributo.PrdtIpiAliq        := 0;
        objProdutoTributo.PrdtIcmsRedBC      := 0;
        objProdutoTributo.PrdtIcmsStRedBC    := 0;
        objProdutoTributo.PrdtIcmsAliq       := 18;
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
        if (objProduto.PrdCodBarras <> EmptyStr) then
          UClassImportacaoProduto.IncluirCodigosBarras(DMImportacaoDATAC.fdqryEmpresaEMP_ID.AsInteger,
                                                       objProduto.PrdID, objProduto.PrdCodBarras, '1', 'S', DMBase.fdtrnsBase);
        {Inclusão da tributação}
        UClassImportacaoProduto.IncluirTributacaoProduto(DMImportacaoDATAC.fdqryEmpresaEMP_ID.AsInteger, objProdutoTributo, DMBase.fdtrnsBase);

        {Inclusão do estoque REAL}
        UClassImportacaoProduto.IncluirMovimentacaoImportacaoProduto(DMImportacaoDATAC.fdqryEmpresaEMP_ID.AsInteger,
                                                       objProduto.PrdID, objProduto.PrdEstoque,
                                                       'IMPORTAÇÃO DE DADOS COM INCLUSÃO DE LINHA DE INVENTÁRIO', DMBase.fdtrnsBase);

        {Inclusão do estoque FISCAL}
        UClassImportacaoProduto.IncluirMovimentacaoImportacaoProdutoNF(DMImportacaoDATAC.fdqryEmpresaEMP_ID.AsInteger,
                                                       objProduto.PrdID, objProduto.PrdEstoque,
                                                       'IMPORTAÇÃO DE DADOS COM INCLUSÃO DE LINHA DE INVENTÁRIO', DMBase.fdtrnsBase);
        qryProduto.Next;
      end
      else
      begin
        MessageDlg('Erro ao incluir Produto', mtWarning, [mbOK], 0);
        Exit;
      end;

    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, qryProduto), mtWarning, [mbOK], 0);
        Exit;
      end;
    end;
  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoDATAC.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objProduto.PrdID, 'TB_PRODUTO');
  // Destruir Objetos
  FreeAndNil(objProduto);
  FreeAndNil(objProdutoTributo);
  Mensagem(qryProduto.RecordCount, 'PRODUTOS');
end;
end.

