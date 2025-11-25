unit UClassImportacaoPadUbaense;

interface

  uses System.SysUtils, Vcl.Dialogs, Vcl.Forms, firedac.comp.client, Data.DB, System.StrUtils, UClassProduto;

  procedure AbrirConexaoPadUbaense(Caminho : string);
  procedure CarregarEmpresas;
  procedure Mensagem(QtdRegistros : Integer; Tabela : string);
  function RetornaMeuCodigoCidadePorCodIBGE(CodIBGE : String) : integer;
  procedure ImportarClientePadUbaense();
  procedure ImportarProdutoPadUbaense;
  procedure ImportarGrupoPadUbaense;
  procedure ImportarVendedorPadUbaense;
  procedure ImportarFornecedorPadUbaense;

implementation

uses UDMBase, UManImportacaoWGestor, UClassCliente, UClassCidade, UClassGlobal,
  UClassImportacaoCliente, UClassImportacaoDados, UClassImportacaoProduto, UDMImportacaoGDOR, UClassProdGrupo,
  UClassVendedor, UClassImportacaoVendedor, UClassFornecedor, UClassImportacaoFornecedor,
  UClassImportacaoWGestor, UDMImportacaoWGestor, UDMImportacaoPadUbaense;

procedure AbrirConexaoPadUbaense(Caminho : string);
begin
  with DMImportacaoPadUbaense do
  begin
    try
      conPadUbaense.Params.Values['Database'] := trim(Caminho);
      conPadUbaense.Params.Values['Server'] := DMBase.fdconBase.Params.Values['Server'];
      Link.VendorLib := dmbase.fdlnkBase.VendorLib;
                    //Link.VendorLib := ExtractFilePath(Application.ExeName) + 'fbclient.dll';
                    //  'C:\Dados Clientes\Padaria Ubaense\fbclient.dll';
      conPadUbaense.Connected := True;
    except
      ShowMessage('Falha ao concectao ao banco de dados PadUbaense.');
    end;
    if (conPadUbaense.Connected = true) then
      ShowMessage('Base Padaria Ubaense conectada com sucesso! - Pronto para iniciar importação.');
  end;
end;

procedure CarregarEmpresas;
begin
  DMImportacaoPadUbaense.fdqryEmpresa.Close;
  DMImportacaoPadUbaense.fdqryEmpresa.Open();
end;
procedure Mensagem(QtdRegistros : Integer; Tabela : string);
begin
  with frmImportacaoWgestor do
  begin
    lblImportandoPadUbaense.Caption := IntToStr(QtdRegistros);
    lblStatusPadUbaense.Caption := 'Status : Importação de ' + Tabela + ' concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE ' + Tabela + '.',  mtInformation, [mbOK], 0);
end;

procedure ImportarClientePadUbaense;
var
  qryCliente : TFDQuery;
  dtsCliente : TdataSource;
  objCliente : TCliente;              // Jorginho
  objCidade : TCidade;
begin
  {Inicializando e conectando Querys}
  qryCliente := TFDQuery.Create(nil);
  qryCliente.Connection := DMImportacaoPadUbaense.conPadUbaense;
  qryCliente.Transaction := DMImportacaoPadUbaense.fdtrnsImportacao;

  dtsCliente := TDataSource.Create(nil);
  dtsCliente.DataSet := qryCliente;

  {Inicializando Objeto Cliente (Instanciado da Classe Cliente)}
  objCliente := TCliente.Create;
  objCliente.CliCidade := TCidade.Create;

  with qryCliente do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' select                                        ');
    SQL.Add(' parceiros.parceiros_controle,                 ');
    SQL.Add(' parceiros.parceiros_nome,                     ');
    SQL.Add(' parceiros.parceiros_fantasia,                 ');
    SQL.Add(' parceiros.parceiros_tipopessoa,               ');
    SQL.Add(' parceiros.parceiros_cnpj_cpf,                 ');
    SQL.Add(' parceiros.parceiros_iestadual,                ');
    SQL.Add(' parceiros.parceiros_endereco,                 ');
    SQL.Add(' parceiros.parceiros_endereco_numero,          ');
    SQL.Add(' parceiros.bairros_nome,                       ');
    SQL.Add(' parceiros.cidades_controle,                   ');
    SQL.Add(' parceiros.parceiros_cep,                      ');
    SQL.Add(' parceiros.parceiros_telefone1,                ');
    SQL.Add(' parceiros.parceiros_observacao_geral          ');
    SQL.Add(' from parceiros                                ');
    SQL.Add(' order by parceiros.parceiros_observacao_geral ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdPadUbaense.DataSource := nil;
    dbgrdPadUbaense.Columns.Clear;
    qryCliente.DisableControls;
    dbgrdPadUbaense.DataSource := dtsCliente;
    qryCliente.EnableControls;
    lblImportandoPadUbaense.Caption := lblImportandoPadUbaense.Caption + 'Importando';
  end;

  qryCliente.First;
  while not qryCliente.Eof do
  begin
    //Carregar o objeto
    with objCliente do
    begin
      CliId := qryCliente.FieldByName('parceiros_controle').AsInteger;

      if Length(qryCliente.FieldByName('parceiros_cnpj_cpf').AsString) <= 14 then
      begin      //Pessoa física
        CliTipoPessoa := 'F';
        CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('parceiros_cnpj_cpf').AsString), 0, 14);
        CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('parceiros_iestadual').AsString), 0, 18);
      end
      else       //Pessoa jurídica
      if Length(qryCliente.FieldByName('parceiros_cnpj_cpf').AsString) > 14 then
      begin
        CliTipoPessoa := 'J';
        CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('cnpj_cnpf').AsString), 0, 14);
        CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('ie_rg').AsString), 0, 18);
      end;

      CliRSocialNome     := Trim(Copy(qryCliente.FieldByName('parceiros_nome').AsString, 0, 100));
      CliFantasiaApelido := Trim(Copy(qryCliente.FieldByName('parceiros_fantasia').AsString, 0, 100));
      CliEndereco        := Trim(Copy(qryCliente.FieldByName('parceiros_endereco').AsString, 0, 100));
      CliNumero          := Trim(Copy(qryCliente.FieldByName('parceiros_endereco_numero').AsString, 0, 10));
      //CliComplemento     := Trim(Copy(qryCliente.FieldByName('complemento').AsString, 0, 20));
      CliCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('parceiros_cep').AsString), 0, 10));
      CliBairro          := Trim(Copy(qryCliente.FieldByName('bairros_nome').AsString, 0, 50));
      CliTelefone     := Trim(Copy(qryCliente.FieldByName('parceiros_telefone1').AsString, 0, 20));
      CliStatus := 'A';
      CliLimiteCredito := 200;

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
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoPadUbaense.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objCliente.CliId, 'TB_CLIENTE');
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

procedure ImportarProdutoPadUbaense;
var
  qryProduto, qryBarras : TFDQuery;
  dtsProduto : TdataSource;
  objProduto : TProduto;
  objProdutoTributo : TProdutoTributo;
  vIdBarras : Integer;
begin
  {Inicializando e conectando Querys}
  qryProduto := TFDQuery.Create(nil);
  qryProduto.Connection := DMImportacaoPadUbaense.conPadUbaense;
  qryProduto.Transaction := DMImportacaoPadUbaense.fdtrnsImportacao;

  {Inicializando e conectando Querys}
  //qryBarras := TFDQuery.Create(nil);
  //qryBarras.Connection := DMImportacaoPadUbaense.conPadUbaense;
  //qryBarras.Transaction := DMImportacaoPadUbaense.fdtrnsImportacao;

  dtsProduto := TDataSource.Create(nil);
  dtsProduto.DataSet := qryProduto;

  {Inicializando Objeto Produto (Instanciado da Calsse Produto)}
  objProduto := TProduto.Create;

  {Inicializando Objeto Produto Tributo(Instanciado da Calsse Produto)}
  objProdutoTributo := TProdutoTributo.Create;

  with qryProduto do
  begin
    Close;
    SQL.Clear;     //colocar codigo no lugar de codigoint                                                                                                                                                            ');
    SQL.Add('select                                                           ');
    SQL.Add('   itemserv.itemserv_codigo,                                     ');
    SQL.Add('   itemserv.itemserv_nome,                                       ');
    SQL.Add('   itemserv.embalagem_controle,                                  ');
    SQL.Add('   itemserv.grupoitens_controle,                                 ');
    SQL.Add('   itemserv.itemserv_codbarras,                                  ');
    SQL.Add('   itemserv.itemserv_vlr_pr_custo_unit,                          ');
    SQL.Add('   itemserv.itemserv_vlr_pr_unit,                                ');
    SQL.Add('   itemserv.ncm_codigo,                                          ');
    SQL.Add('   itemserv.csticms_codigo,                                      ');
    SQL.Add('   itemserv.aliqicms_ecf,                                        ');
    SQL.Add('   itemserv.itemserv_balanca                                     ');
    SQL.Add('from itemserv                                                    ');
    SQL.Add('order by itemserv.itemserv_codigo                                ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdPadUbaense.DataSource := nil;
    dbgrdPadUbaense.Columns.Clear;
    qryProduto.DisableControls;
    dbgrdPadUbaense.DataSource := dtsProduto;
    qryProduto.EnableControls;
    lblImportandoPadUbaense.Caption := lblImportandoPadUbaense.Caption + 'Importando';
  end;

  qryProduto.First;
  while not qryProduto.Eof do
  begin
    //Carregar o objeto
    try
      with objProduto do
      begin
        PrdID := qryProduto.FieldByName('itemserv_codigo').AsInteger;
        PrdStatus := 'A';
        PrdDescricao       := Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(Copy(qryProduto.FieldByName('itemserv_nome').AsString, 0, 100), True));
        PrdGrupo           := qryProduto.FieldByName('grupoitens_controle').AsInteger;
        PrdMarca           := 1; //Diversos
        PrdUNCompra        := 'UN';
        PrdUNVenda         := 'UN';
        PrdPrecoCusto      := qryProduto.FieldByName('itemserv_vlr_pr_custo_unit').AsCurrency;
        PrdPrecoVenda      := qryProduto.FieldByName('itemserv_vlr_pr_unit').AsCurrency;
        PrdNCM             := Trim(Copy(qryProduto.FieldByName('ncm_codigo').AsString, 0, 8));
        PrdCodBarras       := qryProduto.FieldByName('itemserv_codbarras').AsString;//emptystr;//
        PrdControlaEstoque := 'S';
        PrdEstoqueMinimo   := 1;
        PrdEstoque         := 0;       //qryProduto.FieldByName('estoque').AsCurrency;
        PrdCaixaMaster   := 0;         //qryProduto.FieldByName('qtdeembalagem').AsCurrency;
        PrdTipoProduto     := 'N';
        PrdPercentualComissao := 0;    //qryProduto.FieldByName('pcomissao').AsCurrency;
        PrdCalculaComissao := 'S';
        PrdAplicaDesconto := 'S';
        PrdCalculaComissao := 'S';

        {Tributação}
        case (AnsiIndexStr((qryProduto.FieldByName('csticms_codigo').AsString), ['00', '40','60'])) of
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

        objProdutoTributo.PrdtProduto        := qryProduto.FieldByName('itemserv_codigo').AsInteger;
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
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoPadUbaense.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objProduto.PrdID, 'TB_PRODUTO');
  // Destruir Objetos
  FreeAndNil(objProduto);
  FreeAndNil(objProdutoTributo);
  Mensagem(qryProduto.RecordCount, 'PRODUTOS');
end;

procedure ImportarGrupoPadUbaense;
begin

end;

procedure ImportarVendedorPadUbaense;
begin

end;

procedure ImportarFornecedorPadUbaense;
begin

end;

end.


























