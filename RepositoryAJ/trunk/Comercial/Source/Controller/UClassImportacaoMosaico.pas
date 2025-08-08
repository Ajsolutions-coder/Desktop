unit UClassImportacaoMosaico;

interface

  uses System.SysUtils, Vcl.Dialogs, Vcl.Forms, firedac.comp.client, Data.DB, System.StrUtils, UClassProduto;

  procedure AbrirConexaoMosaico(Servidor, Banco : string);
  procedure CarregarEmpresas;
  procedure Mensagem(QtdRegistros : Integer; Tabela : string);
  function ObterUltimoIDCliente: Integer;
  procedure ImportarClienteMOSAICO;
  function RetornaMeuCodigoCidadePorNome(NomeMunicipio : String) : integer;
  procedure ImportarFornecedorMOSAICO;
  procedure ImportarVendedorMOSAICO;
  procedure ImportarGrupoMOSAICO;
  procedure ImportarMarcaMOSAICO;
  procedure ImportarProdutoMOSAICO;


implementation

uses UDMImportacaoMosaico, UDMBase, UManImportacaoWGestor, UClassCliente, UClassCidade, UClassGlobal,
  UClassImportacaoCliente, UClassImportacaoDados, UClassFornecedor, UClassImportacaoFornecedor, UClassVendedor,
  UClassImportacaoVendedor, UClassProdGrupo, UClassImportacaoProduto, UClassProdMarca;

procedure AbrirConexaoMosaico(Servidor, Banco : string);
begin
  with DMImportacaoMOSAICO do
  begin
    try
      conMOSAICO.Params.Values['DriverID'] := 'MSSQL';
      conMOSAICO.Params.Values['Server'] := Trim(Servidor);
      conMOSAICO.Params.Values['Database'] := trim(Banco);
      conMOSAICO.Params.Values['OSAuthent'] := 'Yes';
      conMOSAICO.Params.Values['MARS'] := 'no';
      conMOSAICO.Connected := True;
    except
      ShowMessage('Falha ao concectao ao banco de dados ' + Trim(Banco) + '.' );
    end;
    if (conMOSAICO.Connected = true) then
      ShowMessage('Base ' + Trim(Banco) + ' conectada com sucesso! - Pronto para iniciar importação.');
  end;
end;

procedure CarregarEmpresas;
begin
  DMImportacaoMOSAICO.fdqryEmpresa.Close;
  DMImportacaoMOSAICO.fdqryEmpresa.Open;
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

procedure Mensagem(QtdRegistros : Integer; Tabela : string);
begin
  with frmImportacaoWgestor do
  begin
    lblImportandoDATAC.Caption := IntToStr(QtdRegistros);
    lblStatusDATAC.Caption := 'Status : Importação de ' + Tabela + ' concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE ' + Tabela + '.',  mtInformation, [mbOK], 0);
end;

function ObterUltimoIDCliente: Integer;
var
  qry : TFDQuery;
begin
  Result := 0;

  qry := tfdquery.create(nil);
  qry.Connection := DMBase.fdconBase;
  qry.Transaction := DMBase.fdtrnsBase;

  with qry do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select tb_cliente.cli_id from tb_cliente                                     ');
    SQL.Add('where tb_cliente.cli_id = (select max(tb_cliente.cli_id) from tb_cliente)    ');
    SQL.Add('      and tb_cliente.cli_empresa = 1                                         ');
    Open;
  end;
  Result := qry.FieldByName('CLI_ID').AsInteger;
end;

procedure ImportarClienteMOSAICO;
var
  qryCliente : TFDQuery;
  dtsCliente : TdataSource;
  objCliente : TCliente;
  objCidade : TCidade;
  IdCliente : Integer;
begin
  {Inicializando e conectando Querys}
  qryCliente := TFDQuery.Create(nil);
  qryCliente.Connection := DMImportacaoMOSAICO.conMOSAICO;
  qryCliente.Transaction := DMImportacaoMOSAICO.fdtrnsImportacao;

  dtsCliente := TDataSource.Create(nil);
  dtsCliente.DataSet := qryCliente;

  {Inicializando Objeto Cliente (Instanciado da Classe Cliente)}
  objCliente := TCliente.Create;
  objCliente.CliCidade := TCidade.Create;

  with qryCliente do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                            ');
    SQL.Add('    Clientes.Codigo_cliente,                      ');
    SQL.Add('    Clientes.Nome_cliente,                        ');
    SQL.Add('    Clientes.Fantasia,                            ');
    SQL.Add('    Clientes.Cnpj,                                ');
    SQL.Add('    Clientes.Cpf,                                 ');
    SQL.Add('    Clientes.Tipo_pessoa,                         ');
    SQL.Add('    Clientes.Insc_estadual,                       ');
    SQL.Add('    Clientes.Identidade,                          ');
    SQL.Add('    Clientes.Status,                              ');
    SQL.Add('    Clientes.Endereco,                            ');
    SQL.Add('    Clientes.Numero,                              ');
    SQL.Add('    Clientes.Compl,                               ');
    SQL.Add('    Clientes.Bairro,                              ');
    SQL.Add('    Clientes.Codigo_cidade,                       ');
    SQL.Add('    Clientes.Nome_cidade,                         ');
    SQL.Add('    Clientes.Cep,                                 ');
    SQL.Add('    Clientes.Uf,                                  ');
    SQL.Add('    Clientes.Endereco_entrega,                    ');
    SQL.Add('    Clientes.Numero_entrega,                      ');
    SQL.Add('    Clientes.Compl_entrega,                       ');
    SQL.Add('    Clientes.Bairro_entrega,                      ');
    SQL.Add('    Clientes.Codigo_cidade_entrega,               ');
    SQL.Add('    Clientes.Nome_cidade_entrega,                 ');
    SQL.Add('    Clientes.Cep_entrega,                         ');
    SQL.Add('    Clientes.Uf_entrega,                          ');
    SQL.Add('    Clientes.Telefone,                            ');
    SQL.Add('    Clientes.Telefone_2,                          ');
    SQL.Add('    Clientes.Celular,                             ');
    SQL.Add('    Clientes.Fax,                                 ');
    SQL.Add('    Clientes.Email,                               ');
    SQL.Add('    Clientes.Limitar_credito,                     ');
    SQL.Add('    Clientes.Codigo_vendedor,                     ');
    SQL.Add('    Clientes.Valor_limite,                        ');
    SQL.Add('    Clientes.Observacao,                          ');
    SQL.Add('    Clientes.Especial                             ');
    SQL.Add('from Clientes                                     ');
    SQL.Add('order by Clientes.Codigo_cliente                  ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdMosaico.DataSource := nil;
    dbgrdMosaico.Columns.Clear;
    qryCliente.DisableControls;
    dbgrdMosaico.DataSource := dtsCliente;
    qryCliente.EnableControls;
    lblImportandoMosaico.Caption := lblImportandoMosaico.Caption + 'Importando';
  end;

  IdCliente := 0;

  qryCliente.First;

  IdCliente := ObterUltimoIDCliente;
  Inc(IdCliente);

  if (IdCliente <> 0) then
  begin
    while not qryCliente.Eof do
    begin
      try
        //Carregar o objeto
        with objCliente do
        begin
          CliId := IdCliente;  //qryCliente.FieldByName('Codigo_cliente').AsInteger;

          if Length(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('Cnpj').AsString), 0, 14)) <= 11 then
          begin      //Pessoa física
            CliTipoPessoa := 'F';
            CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('Cpf').AsString), 0, 14);
            CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('Identidade').AsString), 0, 18);
          end
          else       //Pessoa jurídica
          if Length(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('Cnpj').AsString), 0, 14)) > 11 then
          begin
            CliTipoPessoa := 'J';
            CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('Cnpj').AsString), 0, 14);
            CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('Insc_estadual').AsString), 0, 18);
          end;

          CliRSocialNome     := Trim(Copy(qryCliente.FieldByName('Nome_cliente').AsString, 0, 100));
          CliFantasiaApelido := Trim(Copy(qryCliente.FieldByName('Fantasia').AsString, 0, 100));
          CliEndereco        := Trim(Copy(qryCliente.FieldByName('Endereco').AsString, 0, 100));
          CliNumero          := Trim(Copy(qryCliente.FieldByName('Numero').AsString, 0, 10));
          CliComplemento     := Trim(Copy(qryCliente.FieldByName('Compl').AsString, 0, 20));
          CliCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('Cep').AsString), 0, 10));
          CliBairro          := Trim(Copy(qryCliente.FieldByName('Bairro').AsString, 0, 50));

          {Para obter o código correto da cidade}
          if (RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('Nome_cidade').AsString)) < 1 then
          begin
            CliObservacao := 'CIDADE: ' + Copy(qryCliente.FieldByName('Nome_cidade').AsString, 0, 100) + '. OBSERVACOES: ' +
                              Trim(Copy(qryCliente.FieldByName('Observacao').AsString, 0, 100));
          end
          else
          begin
            objCliente.CliCidade.CidId := RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('Nome_cidade').AsString);
            CliObservacao   := Trim(Copy(qryCliente.FieldByName('Observacao').AsString, 0, 100));
          end;

          CliTelefone     := Trim(Copy(qryCliente.FieldByName('Telefone').AsString, 0, 20));
          CliFax          := Trim(Copy(qryCliente.FieldByName('Fax').AsString, 0, 20));
          CliEmail        := Trim(Copy(qryCliente.FieldByName('Email').AsString, 0, 50));

          if (qryCliente.FieldByName('Status').AsInteger <> 0) then
            CliStatus := 'I'
          else
            CliStatus := 'A';

          CliDtCadastro    := getNow;
          CliLimiteCredito := qryCliente.FieldByName('Valor_limite').AsCurrency;

          if (qryCliente.FieldByName('Codigo_vendedor').AsInteger > 0) and (not(qryCliente.FieldByName('Codigo_vendedor').IsNull)) then
            CliVendedor := qryCliente.FieldByName('Codigo_vendedor').AsInteger;

          CliAjustar := 'S';

          if (qryCliente.FieldByName('Especial').AsString <> 'SIM') then
            CliAjuste := 50
          else
            CliAjuste := 100;
        end;
        {Incluir o Cliente}
        UClassImportacaoCliente.IncluirCliente(objCliente);
      except
        on E : Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, qryCliente), mtWarning, [mbOK], 0);
          Exit;
        end;
      end;
      Inc(IdCliente);
      qryCliente.Next;
    end;
  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoMOSAICO.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objCliente.CliId, 'TB_CLIENTE');
  // Destruir Objetos
  FreeAndNil(objCliente);
  FreeAndNil(objCidade);
  Mensagem(qryCliente.RecordCount, 'CLIENTES');
end;

procedure ImportarFornecedorMOSAICO;
var
  qryFornecedor : TFDQuery;
  dtsFornecedor : TdataSource;
  objFornecedor : TFornecedor;
  objCidade : TCidade;
begin
  {Inicializando e conectando Querys}
  qryFornecedor := TFDQuery.Create(nil);
  qryFornecedor.Connection := DMImportacaoMOSAICO.conMOSAICO;
  qryFornecedor.Transaction := DMImportacaoMOSAICO.fdtrnsImportacao;

  dtsFornecedor := TDataSource.Create(nil);
  dtsFornecedor.DataSet := qryFornecedor;

  {Inicializando Objeto Fornecedor (Instanciado da Classe Fornecedor)}
  objFornecedor := TFornecedor.Create;
  objFornecedor.ForCidade := TCidade.Create;

  with qryFornecedor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                            ');
    SQL.Add('    Fornecedor.Codigo_fornecedor,                 ');
    SQL.Add('    Fornecedor.Nome_fornecedor,                   ');
    SQL.Add('    Fornecedor.Fantasia,                          ');
    SQL.Add('    Fornecedor.Tipo_pessoa,                       ');
    SQL.Add('    Fornecedor.Cnpj,                              ');
    SQL.Add('    Fornecedor.Cpf,                               ');
    SQL.Add('    Fornecedor.Insc_estadual,                     ');
    SQL.Add('    Fornecedor.Identidade,                        ');
    SQL.Add('    Fornecedor.Endereco,                          ');
    SQL.Add('    Fornecedor.Numero,                            ');
    SQL.Add('    Fornecedor.Bairro,                            ');
    SQL.Add('    Fornecedor.Codigo_cidade,                     ');
    SQL.Add('    Fornecedor.Nome_cidade,                       ');
    SQL.Add('    Fornecedor.Cep,                               ');
    SQL.Add('    Fornecedor.Uf,                                ');
    SQL.Add('    Fornecedor.Telefone,                          ');
    SQL.Add('    Fornecedor.Fax,                               ');
    SQL.Add('    Fornecedor.Email,                             ');
    SQL.Add('    Fornecedor.Observacao                         ');
    SQL.Add('from Fornecedor                                   ');
    SQL.Add('order by Fornecedor.Codigo_fornecedor             ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdMosaico.DataSource := nil;
    dbgrdMosaico.Columns.Clear;
    qryFornecedor.DisableControls;
    dbgrdMosaico.DataSource := dtsFornecedor;
    qryFornecedor.EnableControls;
    lblImportandoMosaico.Caption := lblImportandoMosaico.Caption + 'Importando';
  end;

  qryFornecedor.First;
  while not qryFornecedor.Eof do
  begin
    try
      //Carregar o objeto
      with objFornecedor do
      begin
        ForId := qryFornecedor.FieldByName('Codigo_fornecedor').AsInteger;

        if Length(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('Cnpj').AsString), 0, 14)) <= 11 then
        begin      //Pessoa física
          ForTipoPessoa := 'F';
          ForCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('Cpf').AsString), 0, 14);
          ForIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('Identidade').AsString), 0, 18);
        end
        else       //Pessoa jurídica
        if Length(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('Cnpj').AsString), 0, 14)) > 11 then
        begin
          ForTipoPessoa := 'J';
          ForCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('Cnpj').AsString), 0, 14);
          ForIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('Insc_estadual').AsString), 0, 18);
        end;

        ForRSocialNome     := Trim(Copy(qryFornecedor.FieldByName('Nome_fornecedor').AsString, 0, 100));
        ForFantasiaApelido := Trim(Copy(qryFornecedor.FieldByName('Fantasia').AsString, 0, 100));
        ForEndereco        := Trim(Copy(qryFornecedor.FieldByName('Endereco').AsString, 0, 100));
        ForNumero          := Trim(Copy(qryFornecedor.FieldByName('Numero').AsString, 0, 10));
        ForCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('Cep').AsString), 0, 10));
        ForBairro          := Trim(Copy(qryFornecedor.FieldByName('Bairro').AsString, 0, 50));

        {Para obter o código correto da cidade}
        if (RetornaMeuCodigoCidadePorNome(qryFornecedor.FieldByName('Nome_cidade').AsString)) < 1 then
        begin
          ForObservacao := 'CIDADE: ' + Copy(qryFornecedor.FieldByName('Nome_cidade').AsString, 0, 100) + '. OBSERVACOES: ' +
                            Trim(Copy(qryFornecedor.FieldByName('Observacao').AsString, 0, 100));
        end
        else
        begin
          objFornecedor.ForCidade.CidId := RetornaMeuCodigoCidadePorNome(qryFornecedor.FieldByName('Nome_cidade').AsString);
          ForObservacao   := Trim(Copy(qryFornecedor.FieldByName('Observacao').AsString, 0, 100));
        end;

        ForTelefone     := Trim(Copy(qryFornecedor.FieldByName('Telefone').AsString, 0, 20));
        ForFax          := Trim(Copy(qryFornecedor.FieldByName('Fax').AsString, 0, 20));
        ForEmail        := Trim(Copy(qryFornecedor.FieldByName('Email').AsString, 0, 50));
        ForStatus       := 'A';
      end;

      {Incluir o Fornecedor}
      UClassImportacaoFornecedor.IncluirFornecedor(objFornecedor);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, qryFornecedor), mtWarning, [mbOK], 0);
        Exit;
      end;
    end;
    qryFornecedor.Next;
  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoMOSAICO.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objFornecedor.ForId, 'TB_FORNECEDOR');
  // Destruir Objetos
  FreeAndNil(objFornecedor);
  FreeAndNil(objCidade);
  Mensagem(qryFornecedor.RecordCount, 'FORNECEDORES');
end;

procedure ImportarVendedorMOSAICO;
var
  qryVendedor : TFDQuery;
  dtsVendedor : TdataSource;
  objVendedor : TVendedor;

begin
  {Inicializando e conectando Querys}
  qryVendedor := TFDQuery.Create(nil);
  qryVendedor.Connection := DMImportacaoMOSAICO.conMOSAICO;
  qryVendedor.Transaction := DMImportacaoMOSAICO.fdtrnsImportacao;

  dtsVendedor := TDataSource.Create(nil);
  dtsVendedor.DataSet := qryVendedor;

  {Inicializando Objeto Vendedor (Instanciado da Classe Vendedor)}
  objVendedor := TVendedor.Create;

  with qryVendedor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                      ');
    SQL.Add('    Vendedor.Codigo_vendedor,               ');
    SQL.Add('    Vendedor.Nome_vendedor,                 ');
    SQL.Add('    Vendedor.Identidade,                    ');
    SQL.Add('    Vendedor.Cpf,                           ');
    SQL.Add('    Vendedor.Endereco,                      ');
    SQL.Add('    Vendedor.Numero,                        ');
    SQL.Add('    Vendedor.Bairro,                        ');
    SQL.Add('    Vendedor.Cep,                           ');
    SQL.Add('    Vendedor.Uf,                            ');
    SQL.Add('    Vendedor.Telefone,                      ');
    SQL.Add('    Vendedor.Celular,                       ');
    SQL.Add('    Vendedor.Observacao,                    ');
    SQL.Add('    Vendedor.Comissao,                      ');
    SQL.Add('    Vendedor.Compl,                         ');
    SQL.Add('    vendedor.Nome_reduzido                  ');
    SQL.Add('from vendedor                               ');
    SQL.Add('order by Vendedor.Codigo_vendedor           ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdMosaico.DataSource := nil;
    dbgrdMosaico.Columns.Clear;
    qryVendedor.DisableControls;
    dbgrdMosaico.DataSource := dtsVendedor;
    qryVendedor.EnableControls;
    lblImportandoMosaico.Caption := lblImportandoMosaico.Caption + 'Importando';
  end;

  qryVendedor.First;
  while not qryVendedor.Eof do
  begin
    //Carregar o objeto
    try
      with objVendedor do
      begin
        VdrId          := qryVendedor.FieldByName('Codigo_vendedor').AsInteger;
        VdrTipoPessoa  := 'F';
        VdrCnpjCpf     := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryVendedor.FieldByName('Cpf').AsString), 0, 14);
        VdrIERG        := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryVendedor.FieldByName('Identidade').AsString), 0, 18);
        VdrRSocialNome := Trim(Copy(qryVendedor.FieldByName('Nome_vendedor').AsString, 0, 100));
        VdrApelido     := Trim(Copy(qryVendedor.FieldByName('Nome_reduzido').AsString, 0, 100));
        VdrEndereco    := Trim(Copy(qryVendedor.FieldByName('Endereco').AsString, 0, 100));
        VdrComplemento := Trim(Copy(qryVendedor.FieldByName('Compl').AsString, 0, 20));
        VdrNumero      := Trim(Copy(qryVendedor.FieldByName('Numero').AsString, 0, 10));
        VdrBairro      := Trim(Copy(qryVendedor.FieldByName('Bairro').AsString, 0, 50));
        VdrObservacao  := Trim(Copy(qryVendedor.FieldByName('Observacao').AsString, 0, 100));
        VdrCep         := Trim(Copy(qryVendedor.FieldByName('Cep').AsString, 0, 10));
        VdrTelefone    := qryVendedor.FieldByName('Telefone').AsString;
        VdrCelular     := qryVendedor.FieldByName('Celular').AsString;
        VdrStatus      := 'A';
        VdrComissao    := qryVendedor.FieldByName('Comissao').AsCurrency;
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
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoMOSAICO.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objVendedor.VdrId, 'TB_VENDEDOR');
  // Destruir Objetos
  FreeAndNil(objVendedor);
  Mensagem(qryVendedor.RecordCount, 'VENDEDORES.');
end;

procedure ImportarGrupoMOSAICO;
var
  qryGrupo : TFDQuery;
  dtsGrupo : TdataSource;
  objGrupo : TProdGrupo;

begin
  {Inicializando e conectando Querys}
  qryGrupo := TFDQuery.Create(nil);
  qryGrupo.Connection := DMImportacaoMOSAICO.conMOSAICO;
  qryGrupo.Transaction := DMImportacaoMOSAICO.fdtrnsImportacao;

  dtsGrupo := TDataSource.Create(nil);
  dtsGrupo.DataSet := qryGrupo;

  {Inicializando Objeto Grupo (Instanciado da Classe Vendedor)}
  objGrupo := TProdGrupo.Create;

  with qryGrupo do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                   ');
    SQL.Add('    Grupo.Codigo_grupo,                  ');
    SQL.Add('    Grupo.Descricao_grupo                ');
    SQL.Add('from Grupo                               ');
    SQL.Add('order by Grupo.Codigo_grupo              ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdMosaico.DataSource := nil;
    dbgrdMosaico.Columns.Clear;
    qryGrupo.DisableControls;
    dbgrdMosaico.DataSource := dtsGrupo;
    qryGrupo.EnableControls;
    lblImportandoMosaico.Caption := lblImportandoMosaico.Caption + 'Importando';
  end;

  qryGrupo.First;
  while not qryGrupo.Eof do
  begin
    //Carregar o objeto
    try
      with objGrupo do
      begin
        PGruId         := qryGrupo.FieldByName('Codigo_grupo').AsInteger;
        PGruDescricao  := Trim(Copy(qryGrupo.FieldByName('Descricao_grupo').AsString, 0, 50));
      end;

      {Incluir o Grupo}
      UClassImportacaoProduto.IncluirProdutoGrupo(UClassGlobal.TGlobal.GetInstance.EmpId, objGrupo, DMBase.fdtrnsBase);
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
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoMOSAICO.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objGrupo.PGruId, 'TB_PROD_GRUPO');
  // Destruir Objetos
  FreeAndNil(objGrupo);
  Mensagem(qryGrupo.RecordCount, 'GRUPOS.');
end;

procedure ImportarMarcaMOSAICO;
var
  qryMarca : TFDQuery;
  dtsMarca : TdataSource;
  objMarca : TProdMarca;

begin
  {Inicializando e conectando Querys}
  qryMarca := TFDQuery.Create(nil);
  qryMarca.Connection := DMImportacaoMOSAICO.conMOSAICO;
  qryMarca.Transaction := DMImportacaoMOSAICO.fdtrnsImportacao;

  dtsMarca := TDataSource.Create(nil);
  dtsMarca.DataSet := qryMarca;

  {Inicializando Objeto Marca (Instanciado da Classe ProdutoMarca)}
  objMarca := TProdMarca.Create;

  with qryMarca do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                   ');
    SQL.Add('    Marca.Codigo_Marca,                  ');
    SQL.Add('    Marca.Descricao_Marca                ');
    SQL.Add('from Marca                               ');
    SQL.Add('order by Marca.Codigo_Marca              ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdMosaico.DataSource := nil;
    dbgrdMosaico.Columns.Clear;
    qryMarca.DisableControls;
    dbgrdMosaico.DataSource := dtsMarca;
    qryMarca.EnableControls;
    lblImportandoMosaico.Caption := lblImportandoMosaico.Caption + 'Importando';
  end;

  qryMarca.First;
  while not qryMarca.Eof do
  begin
    //Carregar o objeto
    try
      with objMarca do
      begin
        PMarId    := qryMarca.FieldByName('Codigo_Marca').AsInteger;
        PMarNome  := Trim(Copy(qryMarca.FieldByName('Descricao_Marca').AsString, 0, 50));
      end;

      {Incluir o Marca}
      UClassImportacaoProduto.IncluirProdutoMarca(UClassGlobal.TGlobal.GetInstance.EmpId, objMarca, DMBase.fdtrnsBase);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, qryMarca), mtWarning, [mbOK], 0);
        Exit;
      end;
    end;
    qryMarca.Next;
  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoMOSAICO.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objMarca.PMarId, 'TB_PROD_MARCA');
  // Destruir Objetos
  FreeAndNil(objMarca);
  Mensagem(qryMarca.RecordCount, 'MARCAS');
end;

procedure ImportarProdutoMOSAICO;
var
  qryProduto, qryBarras : TFDQuery;
  dtsProduto : TdataSource;
  objProduto : TProduto;
  objProdutoTributo : TProdutoTributo;

begin
  {Inicializando e conectando Querys}
  qryProduto := TFDQuery.Create(nil);
  qryProduto.Connection := DMImportacaoMOSAICO.conMOSAICO;
  qryProduto.Transaction := DMImportacaoMOSAICO.fdtrnsImportacao;

  {Inicializando e conectando Querys}
  qryBarras := TFDQuery.Create(nil);
  qryBarras.Connection := DMImportacaoMOSAICO.conMOSAICO;
  qryBarras.Transaction := DMImportacaoMOSAICO.fdtrnsImportacao;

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
    SQL.Add('select                                                 ');
    SQL.Add('    Produtos.Codigo_produto,                           ');
    SQL.Add('    Produtos.Codigo_barras,                            ');
    SQL.Add('    Produtos.Descricao_produto,                        ');
    SQL.Add('    Produtos.Tipproduto,                               ');
    SQL.Add('    Produtos.Comissao,                                 ');
    SQL.Add('    Produtos.Inativo,                                  ');
    SQL.Add('    Produtos.Codigo_marca,                             ');
    SQL.Add('    Produtos.Codigo_grupo,                             ');
    SQL.Add('    Produtos.Ncm,                                      ');
    SQL.Add('    Produtos.Preco_de_venda,                           ');
    SQL.Add('    Produtos.Unidade_compra,                           ');
    SQL.Add('    Produtos.Unidade_venda,                            ');
    SQL.Add('    Produtos.Peso,                                     ');
    SQL.Add('    Produtos.Fator_conversao,                          ');
    SQL.Add('    Produtos.Estoque_minimo,                           ');
    SQL.Add('    Produtos.Clastribut,                               ');
    SQL.Add('    Produtos.Icms_venda,                               ');
    SQL.Add('    Produtos.Aliq_interna,                             ');
    SQL.Add('    Produtos.Aliqreduzida,                             ');
    SQL.Add('    Produtos.Estoque_fisico,                           ');
    SQL.Add('    Produtos.Estoque_fiscal,                           ');
    SQL.Add('    Produtos.Preco_de_custo_aquisicao,                 ');
    SQL.Add('    Produtos.Custo_medio,                              ');
    SQL.Add('    Produtos.Observacao,                               ');
    SQL.Add('    Produtos.Data_ultima_venda,                        ');
    SQL.Add('    Produtos.Origem,                                   ');
    SQL.Add('    Produtos.[Preco varejo],                           ');
    SQL.Add('    Produtos.[Preco atacado],                          ');
    SQL.Add('    Produtos.[Preco custo],                            ');
    SQL.Add('    Produtos.Cst,                                      ');
    SQL.Add('    Produtos.Cest                                      ');
    SQL.Add('from Produtos                                          ');
    SQL.Add('order by Produtos.Codigo_produto                       ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdMOSAICO.DataSource := nil;
    dbgrdMOSAICO.Columns.Clear;
    qryProduto.DisableControls;
    dbgrdMOSAICO.DataSource := dtsProduto;
    qryProduto.EnableControls;
    lblImportandoMOSAICO.Caption := lblImportandoGDOR.Caption + 'Importando';
  end;

  qryProduto.First;
  while not qryProduto.Eof do
  begin
    //Carregar o objeto
    try
      with objProduto do
      begin
        PrdID := qryProduto.FieldByName('Codigo_produto').AsInteger;

        if (qryProduto.FieldByName('Inativo').AsVariant <> 0) then
          PrdStatus := 'I'
        else
          PrdStatus := 'A';

        PrdDescricao       := Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(Copy(qryProduto.FieldByName('Descricao_produto').AsString, 0, 100), True));
        PrdGrupo           := qryProduto.FieldByName('Codigo_grupo').AsInteger;
        PrdMarca           := qryProduto.FieldByName('Codigo_marca').AsInteger;

        if (qryProduto.FieldByName('Unidade_compra').AsString <> EmptyStr) then
          PrdUNCompra      := Trim(Copy(qryProduto.FieldByName('Unidade_compra').AsString, 0, 3))
        else
          PrdUNCompra      := 'UN';

        if (qryProduto.FieldByName('Preco_de_venda').AsString <> EmptyStr) then
          PrdUNVenda       := Trim(Copy(qryProduto.FieldByName('Preco_de_venda').AsString, 0, 3))
        else
          PrdUNVenda       := 'UN';

        PrdPrecoCusto      := qryProduto.FieldByName('Custo_medio').AsCurrency;
        PrdPrecoVenda      := qryProduto.FieldByName('Preco_de_venda').AsCurrency;
        PrdNCM             := Trim(Copy(qryProduto.FieldByName('Ncm').AsString, 0, 8));
        PrdCodBarras       := qryProduto.FieldByName('Codigo_barras').AsString;
        PrdControlaEstoque := 'S';
        PrdEstoqueMinimo   := qryProduto.FieldByName('Estoque_minimo').AsCurrency;
        PrdEstoque         := qryProduto.FieldByName('Estoque_fiscal').AsCurrency;

//        if ((qryProduto.FieldByName('fator').AsString <> EmptyStr)) and (not (qryProduto.FieldByName('fator').IsNull)) then
//          PrdCaixaMaster   := qryProduto.FieldByName('qtdeembalagem').AsCurrency;

        PrdTipoProduto     := 'N';
        PrdPercentualComissao := qryProduto.FieldByName('Comissao').AsCurrency;
        PrdCalculaComissao := 'S';
        PrdAplicaDesconto := 'S';

        {Tributação}
        begin
          objProdutoTributo.PrdtIcmsCst := '00';
          objProdutoTributo.PrdtTributacaoECF := 'T';
          objProdutoTributo.PrdtIcmsCsosn := '102';
        end;

        //if (DMImportacaoMOSAICO.fdqryEmpresa.FieldByName('EMP_CRT').AsInteger <> 3) then
        begin
          objProdutoTributo.PrdtProduto        := qryProduto.FieldByName('Codigo_produto').AsInteger;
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
        end
        //else
        //begin
//          objProdutoTributo.PrdtProduto        := qryProduto.FieldByName('Codigo_produto').AsInteger;
//          objProdutoTributo.PrdtTipoProduto    := '00';
//          objProdutoTributo.PrdtIcmsOrigem     := '0';
//          objProdutoTributo.PrdtIpiCst         := '53';
//
//          if not (qryProduto.FieldByName('cstipi').IsNull) then
//            objProdutoTributo.PrdtIpiAliq      := qryProduto.FieldByName('cstipi').AsCurrency;
//
//          objProdutoTributo.PrdtIcmsRedBC      := 0;//qryProduto.FieldByName('icms_red').AsCurrency;
//          objProdutoTributo.PrdtIcmsStRedBC    := 0;//qryProduto.FieldByName('icms_sub').AsCurrency;
//
//          if not (qryProduto.FieldByName('picm').IsNull) then
//            objProdutoTributo.PrdtIcmsAliq     := qryProduto.FieldByName('picm').AsCurrency;
//
//          if not (qryProduto.FieldByName('ent_cstpis').IsNull) then
//            objProdutoTributo.PrdtPisCstEnt    := qryProduto.FieldByName('ent_cstpis').AsString;
//
//          if not (qryProduto.FieldByName('ent_ppis').IsNull) then
//            objProdutoTributo.PrdtPisAliqEnt   := qryProduto.FieldByName('ent_ppis').AsCurrency;
//
//          if not (qryProduto.FieldByName('cstpis').IsNull) then
//            objProdutoTributo.PrdtPisCstSai    := qryProduto.FieldByName('cstpis').AsString;
//
//          if not (qryProduto.FieldByName('ppis').IsNull) then
//            objProdutoTributo.PrdtPisAliqSai     := qryProduto.FieldByName('ppis').AsCurrency;
//
//          if not (qryProduto.FieldByName('ent_cstcofins').IsNull) then
//            objProdutoTributo.PrdtConfinsCstEnt  := qryProduto.FieldByName('ent_cstcofins').AsString;
//
//          if not (qryProduto.FieldByName('ent_pcofins').IsNull) then
//            objProdutoTributo.PrdtConfinsAliqEnt := qryProduto.FieldByName('ent_pcofins').AsCurrency;
//
//          if not (qryProduto.FieldByName('cstcofins').IsNull) then
//          objProdutoTributo.PrdtConfinsCstSai  := qryProduto.FieldByName('cstcofins').AsString;
//
//          if not (qryProduto.FieldByName('pcofins').IsNull) then
//          objProdutoTributo.PrdtConfinsAliqSai := qryProduto.FieldByName('pcofins').AsCurrency;
        //end;
      end;
      {Incluir o Produto}
      UClassImportacaoProduto.IncluirProduto(objProduto, objProdutoTributo);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, qryProduto), mtWarning, [mbOK], 0);
        Exit;
      end;
    end;
    qryProduto.Next;
  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoMOSAICO.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objProduto.PrdID, 'TB_PRODUTO');
  // Destruir Objetos
  FreeAndNil(objProduto);
  FreeAndNil(objProdutoTributo);
  Mensagem(qryProduto.RecordCount, 'PRODUTOS');
end;

end.
