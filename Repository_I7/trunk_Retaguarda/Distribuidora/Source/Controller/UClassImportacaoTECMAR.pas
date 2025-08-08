unit UClassImportacaoTECMAR;

interface

  Type
  TPesquisaBaixaCheque = Class
    Protected
     FStatus           : string;
     FDataBaixa        : TDateTime;
 Published
    property Status    : string    read FStatus    write FStatus          ;
    property DataBaixa : TDateTime read FDataBaixa write FDataBaixa       ;
  End;

   Type
    TContaBancaria = class
      Protected
         FBanco         : string;
         FBancoAgencia  : string;
         FNumeroConta   : string;
         FTitular       : string;
      published
        property Banco           : string    read FBanco           write FBanco            ;
        property BancoAgencia    : string    read FBancoAgencia    write FBancoAgencia     ;
        property NumeroContanco  : string    read FNumeroConta     write FNumeroConta      ;
        property Titular         : string    read FTitular         write FTitular          ;

    end;

  procedure Mensagem(QtdRegistros : Integer; Tabela : string);

  procedure AbrirConexaoTECMAR(Caminho : string; EmpresaBuscar : integer);
  procedure CarregarEmpresas;
  procedure ImportarClienteTECMAR();
  function PesquisarEnderecoCobrancaCliente(idCliente : integer) : integer;
  function PesquisarEnderecoEntregaCliente(idCliente : integer) : integer;
  procedure ImportarFornecedorTECMAR;
  function ClienteImportado(Id : Integer; Tipo : string) : Integer;
  procedure ImportarContasReceberTECMAR;
  procedure ImportarContasPagarTECMAR;
  procedure ImportarChequesRecebidosTECMAR;
  procedure ImportarChequesEmitidosTECMAR;
  procedure ImportarTransportadorTECMAR;
  function RetornaMeuCodigoCidadePorNome(NomeMunicipio : String) : integer;
  function PesquisarBaixaChequeTECMAR(Empresa, Conta : Integer; Cheque : string) : TPesquisaBaixaCheque;
  function PesquisarContaCorrente(empresa, meuIdConta : integer) : TContaBancaria;

implementation

uses UDMImportacaoTecmar, UDMBase, firedac.comp.client, Data.DB, system.SysUtils, Vcl.Dialogs, Vcl.Forms,
     UClassCliente, UClassCidade, UManImportacaoWGestor, UClassGlobal, UClassImportacaoCliente,
     UClassImportacaoDados, UClassFornecedor, UClassImportacaoFornecedor, UClassRecebimento, UDMImportacaoWGestor, UClassPagamento, UClassChequeRecebido, UClassChequeEmitido, UClassContaBancaria, UClassTransportador;

var
  vEmpresaBuscar : Integer;

procedure Mensagem(QtdRegistros : Integer; Tabela : string);
begin
  with frmImportacaoWgestor do
  begin
    lblImportandoDATAC.Caption := IntToStr(QtdRegistros);
    lblStatusDATAC.Caption := 'Status : Importação de ' + Tabela + ' concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE ' + Tabela + '.',  mtInformation, [mbOK], 0);
end;

procedure AbrirConexaoTECMAR(Caminho : string; EmpresaBuscar : integer);
begin
  with DMImportacaoTecmar do
  begin
    try
      conTECMAR.Params.Values['Database'] := trim(Caminho);
      conTECMAR.Params.Values['Server'] := DMBase.fdconBase.Params.Values['Server'];
      Link.VendorLib := dmbase.fdlnkBase.VendorLib;
      conTECMAR.Connected := True;

      vEmpresaBuscar := EmpresaBuscar;       //Verificar se a empresa do Global está atualizando na hora da improtação.
    except
      ShowMessage('Falha ao concectao ao banco de dados TECMAR.');
    end;
    if (conTECMAR.Connected = true) then
      ShowMessage('Base TECMAR conectada com sucesso! - Pronto para iniciar importação.');
  end;
end;

procedure CarregarEmpresas;
begin
  DMImportacaoTECMAR.fdqryEmpresa.Close;
  DMImportacaoTECMAR.fdqryEmpresa.Open();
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
    Result := qryCidade.FieldByName('CID_ID').AsInteger;
    qryCidade.Destroy;
  end;
end;

function PesquisarEnderecoCobrancaCliente(idCliente : integer) : integer;
var
  qryPesquisa : TFDQuery;
begin
  qryPesquisa := TFDQuery.Create(nil);
  qryPesquisa.Connection := DMBase.fdconBase;
  qryPesquisa.Transaction := DMBase.fdtrnsBase;
  try
    with qryPesquisa do
    begin
      try
        Close;
        SQL.Clear;
        SQL.Add('select                                            ');
        SQL.Add('    tb_cliente_end_cob.endc_cliente               ');
        SQL.Add('from tb_cliente_end_cob                           ');
        SQL.Add('where                                             ');
        SQL.Add('(                                                 ');
        SQL.Add('      (tb_cliente_end_cob.endc_cliente = :ID)     ');
        SQL.Add(')                                                 ');
        ParamByName('ID').AsInteger := idCliente;
        Open;
      except
        Result := 0;
        Exit;
      end;
    end;
  finally
    if (qryPesquisa.FieldByName('endc_cliente').AsInteger > 0) then
      Result := qryPesquisa.FieldByName('endc_cliente').AsInteger
    else
      Result := 0;

    qryPesquisa.Destroy;
  end;
end;

function PesquisarEnderecoEntregaCliente(idCliente : integer) : integer;
var
  qryPesquisa : TFDQuery;
begin
  qryPesquisa := TFDQuery.Create(nil);
  qryPesquisa.Connection := DMBase.fdconBase;
  qryPesquisa.Transaction := DMBase.fdtrnsBase;
  try
    with qryPesquisa do
    begin
      try
        Close;
        SQL.Clear;
        SQL.Add('select                                            ');
        SQL.Add('    tb_cliente_end_ent.endt_cliente               ');
        SQL.Add('from tb_cliente_end_ent                           ');
        SQL.Add('where                                             ');
        SQL.Add('(                                                 ');
        SQL.Add('      (tb_cliente_end_ent.endt_cliente = :ID)     ');
        SQL.Add(')                                                 ');
        ParamByName('ID').AsInteger := idCliente;
        Open;
      except
        Result := 0;
        Exit;
      end;
    end;
  finally
    if (qryPesquisa.FieldByName('endt_cliente').AsInteger > 0) then
      Result := qryPesquisa.FieldByName('endt_cliente').AsInteger
    else
      Result := 0;

    qryPesquisa.Destroy;
  end;
end;

procedure ImportarClienteTECMAR;
var
  qryCliente : TFDQuery;
  dtsCliente : TdataSource;
  objCliente : TCliente;
  objClienteEndereco : TClienteEndereco;
  objCidade : TCidade;
begin
  qryCliente := TFDQuery.Create(nil);
  qryCliente.Connection := DMImportacaoTECMAR.conTECMAR;
  qryCliente.Transaction := DMImportacaoTECMAR.fdtrnsImportacao;

  dtsCliente := TDataSource.Create(nil);
  dtsCliente.DataSet := qryCliente;

  objCliente := TCliente.Create;
  objCliente.CliCidade := TCidade.Create;
  objClienteEndereco := TClienteEndereco.Create;

  with qryCliente do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                   ');
    SQL.Add('    cliente.codigo_cli,                  ');
    SQL.Add('    cliente.nome_cli,                    ');
    SQL.Add('    cliente.fantasia_cli,                ');
    SQL.Add('    cliente.cnpj_cli,                    ');
    SQL.Add('    cliente.cpf_cli,                     ');
    SQL.Add('    cliente.inscricao_cli,               ');
    SQL.Add('    cliente.endereco_cli,                ');
    SQL.Add('    cliente.numero_cli,                  ');
    SQL.Add('    cliente.complemento_cli,             ');
    SQL.Add('    cliente.bairro_cli,                  ');
    SQL.Add('    cliente.cidade_cli,                  ');
    SQL.Add('    cliente.cep_cli,                     ');
    SQL.Add('    cliente.telefone_cli,                ');
    SQL.Add('    cliente.telefone1_cli,               ');
    SQL.Add('    cliente.fax_cli,                     ');
    SQL.Add('    cliente.representante_cli,           ');
    SQL.Add('    cliente.datultcom_cli,               ');
    SQL.Add('    cliente.refcom1_cli,                 ');
    SQL.Add('    cliente.refcom2_cli,                 ');
    SQL.Add('    cliente.refcom3_cli,                 ');
    SQL.Add('    cliente.historico_cli,               ');
    SQL.Add('    cliente.outrasinf_cli,               ');
    SQL.Add('    cliente.observacao_cli,              ');
    SQL.Add('    cliente.observ_cond_especial_cli,    ');
    SQL.Add('    cliente.email_cli,                   ');
    SQL.Add('    cliente.regiao_cli,                  ');
    SQL.Add('    cliente.formapagamento_cli,          ');
    SQL.Add('    cliente.grupo_cli,                   ');
    SQL.Add('    cliente.limcredito_cli,              ');
    SQL.Add('    cliente.cadastro_cli,                ');
    SQL.Add('    cliente.atualizacao_cadastro_cli,    ');
    SQL.Add('    cliente.comissao_cli,                ');
    SQL.Add('    cliente.comissaoliq_cli,             ');
    SQL.Add('    cliente.desconto1_cli,               ');
    SQL.Add('    cliente.prazo1_cli,                  ');
    SQL.Add('    cliente.condicaopgto_cli,            ');
    SQL.Add('    cliente.tabela_cli,                  ');
    SQL.Add('    cliente.classiftributaria_cli,       ');
    SQL.Add('    cliente.prazomediomaximo_cli,        ');
    SQL.Add('    cliente.situacao_cli,                ');
    SQL.Add('    cliente.email_nfe_cli,               ');
    SQL.Add('    cliente.desconto_maximo_cli,         ');
    SQL.Add('    cliente.desconto_prazo_cli,          ');
    SQL.Add('    cliente.observacao_nf_cli,           ');
    SQL.Add('    cliente.entrega_razao_cli,           ');
    SQL.Add('    cliente.entrega_cnpj_cli,            ');
    SQL.Add('    cliente.entrega_inscricao_cli,       ');
    SQL.Add('    cliente.entrega_endereco_cli,        ');
    SQL.Add('    cliente.entrega_bairro_cli,          ');
    SQL.Add('    cliente.entrega_cidade_cli,          ');
    SQL.Add('    cliente.entrega_cep_cli,             ');
    SQL.Add('    cliente.entrega_tel_cli,             ');
    SQL.Add('    cliente.pagto_cnpj_cli,              ');
    SQL.Add('    cliente.pagto_inscricao_cli,         ');
    SQL.Add('    cliente.pagto_endereco_cli,          ');
    SQL.Add('    cliente.pagto_bairro_cli,            ');
    SQL.Add('    cliente.pagto_cidade_cli,            ');
    SQL.Add('    cliente.pagto_cep_cli,               ');
    SQL.Add('    cidade.codigo_cid,                   ');
    SQL.Add('    cidade.nome_cid                      ');
    SQL.Add('from cliente                             ');
    SQL.Add('left outer join cidade on (cliente.cidade_cli = cidade.codigo_cid) ');
    //SQL.Add('where cliente.arquivo_cli <> ''F''       ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdtecmar.DataSource := nil;
    dbgrdtecmar.Columns.Clear;
    qryCliente.DisableControls;
    dbgrdtecmar.DataSource := dtsCliente;
    qryCliente.EnableControls;
  end;

  qryCliente.First;
  while not qryCliente.Eof do
  begin
    //Carregar o objeto
    with objCliente do
    begin
      CliId := qryCliente.FieldByName('CODIGO_CLI').AsInteger;

      if Length(qryCliente.FieldByName('CPF_CLI').AsString) > 0 then
      begin      //Pessoa física
        CliTipoPessoa := 'F';
        CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('CPF_CLI').AsString), 0, 14);
        CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('INSCRICAO_CLI').AsString), 0, 18);
      end
      else       //Pessoa jurídica
      if Length(qryCliente.FieldByName('CNPJ_CLI').AsString) > 0 then
      begin
        CliTipoPessoa := 'J';
        CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('CNPJ_CLI').AsString), 0, 14);
        CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('INSCRICAO_CLI').AsString), 0, 18);
      end;

      CliRSocialNome     := Trim(Copy(qryCliente.FieldByName('NOME_CLI').AsString, 0, 100));
      CliFantasiaApelido := Trim(Copy(qryCliente.FieldByName('FANTASIA_CLI').AsString, 0, 100));
      CliEndereco        := Trim(Copy(qryCliente.FieldByName('ENDERECO_CLI').AsString, 0, 100));
      CliNumero          := Trim(Copy(qryCliente.FieldByName('NUMERO_CLI').AsString, 0, 10));
      CliComplemento     := Trim(Copy(qryCliente.FieldByName('COMPLEMENTO_CLI').AsString, 0, 20));
      CliCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('CEP_CLI').AsString), 0, 10));
      CliBairro          := Trim(Copy(qryCliente.FieldByName('BAIRRO_CLI').AsString, 0, 50));

      {Para obter o código correto da cidade}
      if (RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('nome_cid').AsString)) < 1 then
      begin
        CliObservacao := 'CIDADE: ' + Copy(qryCliente.FieldByName('nome_cid').AsString, 0, 100) + #13 + ' ' +
                         'OBSERVACOES: ' + Trim(Copy(qryCliente.FieldByName('observacao_cli').AsString, 0, 500)) + #13 + ' ' +
                         'HISTORICO: ' + Trim(Copy(qryCliente.FieldByName('historico_cli').AsString, 0, 1500));
      end
      else
      begin
        objCliente.CliCidade.CidId := RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('nome_cid').AsString);
        CliObservacao := 'OBSERVACOES: ' + Trim(Copy(qryCliente.FieldByName('observacao_cli').AsString, 0, 500)) + #13 + ' ' +
                         'HISTORICO: ' + Trim(Copy(qryCliente.FieldByName('historico_cli').AsString, 0, 1500));
      end;

      CliLimiteCredito := qryCliente.FieldByName('limcredito_cli').AsCurrency;
      CliTelefone      := Trim(qryCliente.FieldByName('TELEFONE_CLI').AsString);
      CliFax           := Trim(qryCliente.FieldByName('FAX_CLI').AsString);
      CliEmail         := Trim(Copy(qryCliente.FieldByName('EMAIL_CLI').AsString, 0, 50));

      CliMsgAlerta     := Trim(Copy(qryCliente.FieldByName('outrasinf_cli').AsString, 0, 2000));

      if (qryCliente.FieldByName('ATUALIZACAO_CADASTRO_CLI').AsDateTime > 0) then
        CliDtCadastro := qryCliente.FieldByName('ATUALIZACAO_CADASTRO_CLI').AsDateTime
      else
        CliDtCadastro := getNow;

      CliStatus := 'A';
      //CliLimiteCredito := qryCliente.FieldByName('limitecredito').AsCurrency;
      //CliVendedor      := qryCliente.FieldByName('vendedor').AsInteger;

//      if (qryCliente.FieldByName('grupo').AsInteger <> 0) or not (qryCliente.FieldByName('grupo').IsNull) then
//        CliGrupo       := qryCliente.FieldByName('grupo').AsInteger;

      //Endereços
      if (PesquisarEnderecoCobrancaCliente(objCliente.CliId) < 1) then
      begin
        objClienteEndereco.CobCiente      := objCliente.CliId;
        objClienteEndereco.CobEndereco    := qryCliente.FieldByName('pagto_endereco_cli').AsString;
        objClienteEndereco.CobBairro      := qryCliente.FieldByName('pagto_bairro_cli').AsString;

        if (RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('pagto_cidade_cli').AsString) > 0) then
          objClienteEndereco.CobCidade := RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('pagto_cidade_cli').AsString);

        objClienteEndereco.CobCep         := qryCliente.FieldByName('pagto_cep_cli').AsString;
      end;

      if (PesquisarEnderecoEntregaCliente(objCliente.CliId) < 1) then
      begin
        objClienteEndereco.EntCiente      := objCliente.CliId;
        objClienteEndereco.EntEndereco    := qryCliente.FieldByName('entrega_endereco_cli').AsString;
        objClienteEndereco.EntBairro      := qryCliente.FieldByName('entrega_bairro_cli').AsString;

        if (RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('entrega_cidade_cli').AsString) > 0) then
          objClienteEndereco.EntCidade := RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('entrega_cidade_cli').AsString);

        objClienteEndereco.EntCep         := qryCliente.FieldByName('entrega_cep_cli').AsString;
      end;
    end;

    {Incluir o Cliente}
    if (UClassImportacaoCliente.IncluirCliente(objCliente) = True) then
    begin
      if ((PesquisarEnderecoCobrancaCliente(objCliente.CliId) < 1) or (PesquisarEnderecoEntregaCliente(objCliente.CliId) < 1)) then
        UClassImportacaoCliente.IncluirEnderecoCliente(objClienteEndereco);

      qryCliente.Next;
    end
    else
    begin
      ShowMessage('Erro ao incluir Cliente na base de dados.');
      Exit;
    end;
  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoTecmar.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objCliente.CliId, 'TB_CLIENTE');
  // Destruir Objetos
  FreeAndNil(objCliente);
  FreeAndNil(objCidade);
  Mensagem(qryCliente.RecordCount, 'CLIENTES');
end;

procedure ImportarFornecedorTECMAR;
var
  qryFornecedor : TFDQuery;
  dtsFornecedor : TdataSource;
  objFornecedor : TFornecedor;
  objCidade : TCidade;
begin
  {Inicializando e conectando Querys}
  qryFornecedor := TFDQuery.Create(nil);
  qryFornecedor.Connection := DMImportacaoTecmar.conTECMAR;
  qryFornecedor.Transaction := DMImportacaoTecmar.fdtrnsImportacao;

  dtsFornecedor := TDataSource.Create(nil);
  dtsFornecedor.DataSet := qryFornecedor;

  objFornecedor := TFornecedor.Create;
  objFornecedor.ForCidade := TCidade.Create;

  with qryFornecedor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                   ');
    SQL.Add('    cliente.codigo_cli,                  ');
    SQL.Add('    cliente.nome_cli,                    ');
    SQL.Add('    cliente.fantasia_cli,                ');
    SQL.Add('    cliente.cnpj_cli,                    ');
    SQL.Add('    cliente.cpf_cli,                     ');
    SQL.Add('    cliente.inscricao_cli,               ');
    SQL.Add('    cliente.endereco_cli,                ');
    SQL.Add('    cliente.numero_cli,                  ');
    SQL.Add('    cliente.complemento_cli,             ');
    SQL.Add('    cliente.bairro_cli,                  ');
    SQL.Add('    cliente.cidade_cli,                  ');
    SQL.Add('    cliente.cep_cli,                     ');
    SQL.Add('    cliente.telefone_cli,                ');
    SQL.Add('    cliente.telefone1_cli,               ');
    SQL.Add('    cliente.fax_cli,                     ');
    SQL.Add('    cliente.representante_cli,           ');
    SQL.Add('    cliente.datultcom_cli,               ');
    SQL.Add('    cliente.refcom1_cli,                 ');
    SQL.Add('    cliente.refcom2_cli,                 ');
    SQL.Add('    cliente.refcom3_cli,                 ');
    SQL.Add('    cliente.historico_cli,               ');
    SQL.Add('    cliente.outrasinf_cli,               ');
    SQL.Add('    cliente.observacao_cli,              ');
    SQL.Add('    cliente.observ_cond_especial_cli,    ');
    SQL.Add('    cliente.email_cli,                   ');
    SQL.Add('    cliente.regiao_cli,                  ');
    SQL.Add('    cliente.formapagamento_cli,          ');
    SQL.Add('    cliente.grupo_cli,                   ');
    SQL.Add('    cliente.limcredito_cli,              ');
    SQL.Add('    cliente.cadastro_cli,                ');
    SQL.Add('    cliente.atualizacao_cadastro_cli,    ');
    SQL.Add('    cliente.comissao_cli,                ');
    SQL.Add('    cliente.comissaoliq_cli,             ');
    SQL.Add('    cliente.desconto1_cli,               ');
    SQL.Add('    cliente.prazo1_cli,                  ');
    SQL.Add('    cliente.condicaopgto_cli,            ');
    SQL.Add('    cliente.tabela_cli,                  ');
    SQL.Add('    cliente.classiftributaria_cli,       ');
    SQL.Add('    cliente.prazomediomaximo_cli,        ');
    SQL.Add('    cliente.situacao_cli,                ');
    SQL.Add('    cliente.email_nfe_cli,               ');
    SQL.Add('    cliente.desconto_maximo_cli,         ');
    SQL.Add('    cliente.desconto_prazo_cli,          ');
    SQL.Add('    cliente.observacao_nf_cli,           ');
    SQL.Add('    cidade.codigo_cid,                   ');
    SQL.Add('    cidade.nome_cid                      ');
    SQL.Add('from cliente                             ');
    SQL.Add('left outer join cidade on (cliente.cidade_cli = cidade.codigo_cid)');
    //SQL.Add('where cliente.arquivo_cli <> ''C''       ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdtecmar.DataSource := nil;
    dbgrdtecmar.Columns.Clear;
    qryFornecedor.DisableControls;
    dbgrdtecmar.DataSource := dtsFornecedor;
    qryFornecedor.EnableControls;
  end;

  qryFornecedor.First;
  while not qryFornecedor.Eof do
  begin
    //Carregar o objeto
    with objFornecedor do
    begin
      ForId := qryFornecedor.FieldByName('codigo_cli').AsInteger;

      if Length(qryFornecedor.FieldByName('CPF_CLI').AsString) > 0 then
      begin      //Pessoa física
        ForTipoPessoa := 'F';
        ForCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('CPF_CLI').AsString), 0, 14);
        ForIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('INSCRICAO_CLI').AsString), 0, 18);
      end
      else       //Pessoa jurídica
      if Length(qryFornecedor.FieldByName('CNPJ_CLI').AsString) > 0 then
      begin
        ForTipoPessoa := 'J';
        ForCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('CNPJ_CLI').AsString), 0, 14);
        ForIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('INSCRICAO_CLI').AsString), 0, 18);
      end;

      ForRSocialNome     := Trim(Copy(qryFornecedor.FieldByName('NOME_CLI').AsString, 0, 100));
      ForFantasiaApelido := Trim(Copy(qryFornecedor.FieldByName('FANTASIA_CLI').AsString, 0, 100));
      ForEndereco        := Trim(Copy(qryFornecedor.FieldByName('ENDERECO_CLI').AsString, 0, 100));
      ForNumero          := Trim(Copy(qryFornecedor.FieldByName('NUMERO_CLI').AsString, 0, 10));
      ForComplemento     := Trim(Copy(qryFornecedor.FieldByName('COMPLEMENTO_CLI').AsString, 0, 20));
      ForCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('CEP_CLI').AsString), 0, 10));
      ForBairro          := Trim(Copy(qryFornecedor.FieldByName('BAIRRO_CLI').AsString, 0, 50));

      {Para obter o código correto da cidade}
      if (RetornaMeuCodigoCidadePorNome(qryFornecedor.FieldByName('nome_cid').AsString)) < 1 then
      begin
        ForObservacao := 'CIDADE: ' + Copy(qryFornecedor.FieldByName('nome_cid').AsString, 0, 100) + #13 + ' ' +
                         'OBSERVACOES: ' + Trim(Copy(qryFornecedor.FieldByName('observacao_cli').AsString, 0, 500)) + #13 + ' ' +
                         'HISTORICO: ' + Trim(Copy(qryFornecedor.FieldByName('historico_cli').AsString, 0, 1500));
      end
      else
      begin
        objFornecedor.ForCidade.CidId := RetornaMeuCodigoCidadePorNome(qryFornecedor.FieldByName('nome_cid').AsString);
        ForObservacao   := 'OBSERVACOES: ' + Trim(Copy(qryFornecedor.FieldByName('observacao_cli').AsString, 0, 500)) + #13 + ' ' +
                           'HISTORICO: ' + Trim(Copy(qryFornecedor.FieldByName('historico_cli').AsString, 0, 1500));
      end;

      ForTelefone     := Trim(qryFornecedor.FieldByName('TELEFONE_CLI').AsString);
      ForFax          := Trim(qryFornecedor.FieldByName('FAX_CLI').AsString);
      ForEmail        := Trim(Copy(qryFornecedor.FieldByName('EMAIL_CLI').AsString, 0, 50));

      if (qryFornecedor.FieldByName('ATUALIZACAO_CADASTRO_CLI').AsDateTime > 0) then
        ForDtCadastro := qryFornecedor.FieldByName('ATUALIZACAO_CADASTRO_CLI').AsDateTime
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
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoTecmar.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objFornecedor.ForId, 'TB_FORNECEDOR');
  // Destruir Objetos
  FreeAndNil(objFornecedor);
  FreeAndNil(objCidade);
  Mensagem(qryFornecedor.RecordCount, 'FORNECEDORES');
end;

function ClienteImportado(Id : Integer; Tipo : string) : Integer;
var
  qry : TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  qry.Connection := DMBase.fdconBase;
  qry.Transaction := DMBase.fdtrnsBase;
  try
    with qry do
    begin
      Close;
      SQL.Clear;
      if (Tipo = 'C') then
      begin
        SQL.Add('select CLI_ID from TB_CLIENTE where CLI_ID = :CLI_ID');
        ParamByName('CLI_ID').AsInteger := Id;
      end
      else
      if (Tipo = 'F') then
      begin
        SQL.Add('select FOR_ID from TB_FORNECEDOR where FOR_ID = :FOR_ID');
        ParamByName('FOR_ID').AsInteger := Id;
      end;

      Open;
    end;

    if (Tipo = 'C') then
      result := qry.FieldByName('CLI_ID').AsInteger
    else
    if (Tipo = 'F') then
      result := qry.FieldByName('FOR_ID').AsInteger;
  finally
    qry.Destroy;
  end;
end;

procedure ImportarContasReceberTECMAR;
var
  qryParma, qryTek: TFDQuery;
  dtsTek : TdataSource;
  conTek : TFDConnection;
  transTek : TFDTransaction;
  vIdRecebimento : Integer;
  objRecebimento : TRecebimento;
  objRecebimentoItem : TRecebimentoItem;

begin
  vIdRecebimento := 0;

  qryParma := TFDQuery.Create(nil);
  qryParma.Connection := DMBase.fdconBase;
  qryParma.Transaction := DMBase.fdtrnsBase;

  qryTek := TFDQuery.Create(nil);
  qryTek.Connection := DMImportacaoTECMAR.conTECMAR;
  qryTek.Transaction := DMImportacaoTECMAR.fdtrnsImportacao;

  dtsTek := TDataSource.Create(nil);
  dtsTek.DataSet := qryTek;

  with qryTek do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                         ');
    SQL.Add('    receber.autoinc_rec,       ');
    SQL.Add('    receber.cliente_rec,       ');
    SQL.Add('    receber.documento_rec,     ');
    SQL.Add('    receber.emissao_rec,       ');
    SQL.Add('    receber.vencimento_rec,    ');
    SQL.Add('    receber.pagamento_rec,     ');
    SQL.Add('    receber.valor_rec,         ');
    SQL.Add('    receber.valorpago_rec,     ');
    SQL.Add('    receber.juros_rec,         ');
    SQL.Add('    receber.desconto_rec,      ');
    SQL.Add('    receber.observacao_rec,    ');
    SQL.Add('    receber.contabil_rec,      ');
    SQL.Add('    receber.numeroboleta_rec,  ');
    SQL.Add('    receber.valorcomissao_rec, ');
    SQL.Add('    receber.condicaopgto_rec,  ');
    SQL.Add('    conta_corrente.conta_ctac, ');
    SQL.Add('    conta_corrente.digitoconta_ctac,   ');
    SQL.Add('    conta_corrente.agencia_ctac,       ');
    SQL.Add('    conta_corrente.digitoagencia_ctac, ');
    SQL.Add('    conta_corrente.banco_ctac,         ');
    SQL.Add('    conta_corrente.titulo_ctac         ');
    SQL.Add('from receber                           ');
    SQL.Add('   left outer join conta_corrente on (receber.contacorrente_rec = conta_corrente.codigo_ctac)   ');
    SQL.Add('where receber.empresa_rec = ' +  IntToStr(vEmpresaBuscar));
    SQL.Add('order by receber.autoinc_rec           ');
    Open();
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdtecmar.DataSource := nil;
    dbgrdtecmar.Columns.Clear;
    qryTek.DisableControls;
    dbgrdtecmar.DataSource := dtsTek;
    qryTek.EnableControls;
  end;
  qryTek.First;

  //TGlobal.GetInstance.EmpId := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;

  while not qryTek.Eof do
  begin
    objRecebimento := TRecebimento.Create;

    //if ClienteImportado(qryTek.FieldByName('cliente_rec').AsInteger, 'C') > 0 then
    begin
      if (qryTek.FieldByName('valor_rec').AsCurrency < 0) then
        ObjRecebimento.RecTipo            := 'CR'
      else
      if (qryTek.FieldByName('valor_rec').AsCurrency > 0) then
        ObjRecebimento.RecTipo            := 'DP';

      if (qryTek.FieldByName('pagamento_rec').AsDateTime > 0) then
      begin
        ObjRecebimento.RecStatus          := 'BX';
        ObjRecebimento.RecAberto          := 'N';
      end
      else
      begin
        ObjRecebimento.RecStatus          := 'AB';
        ObjRecebimento.RecAberto          := 'S';
      end;

//      if (qryTek.FieldByName('numeroboleta_rec').AsString <> EmptyStr) then
//      begin
//        ObjRecebimento.RecStatus          := 'BL';
//        objRecebimento.RecBoleto          := 'S';
//      end;

      ObjRecebimento.RecCliente         := qryTek.FieldByName('cliente_rec').AsInteger;
      ObjRecebimento.RecDtEmissao       := qryTek.FieldByName('emissao_rec').AsDateTime;
      ObjRecebimento.RecDtVencimento    := qryTek.FieldByName('vencimento_rec').AsDateTime;
      ObjRecebimento.RecDtLancamento    := UClassGlobal.getDate;
      ObjRecebimento.RecDocumento       := qryTek.FieldByName('documento_rec').AsString;

      if (qryTek.FieldByName('condicaopgto_rec').AsInteger > 0) then
      begin
//        case qryTek.FieldByName('condicaopgto_rec').AsInteger of
//          0 : objRecebimento.RecFormaPagamento := 1;
//          1 : objRecebimento.RecFormaPagamento := 1;
//          2 : objRecebimento.RecFormaPagamento := 4;
//          3 : objRecebimento.RecFormaPagamento := 2;
//          4 : objRecebimento.RecFormaPagamento := 2;
//        end;
      end;

//      if (qryTek.FieldByName('numeroboleta_rec').AsString <> EmptyStr) then
//        objRecebimento.RecNossoNumero := qryTek.FieldByName('numeroboleta_rec').AsString;

      if (qryTek.FieldByName('conta_ctac').AsString <> EmptyStr) then
      begin
//        objRecebimento.RecContaCorrente       := qryTek.FieldByName('conta_ctac').AsString;
//        objRecebimento.RecDigitoContaCorrente := qryTek.FieldByName('digitoconta_ctac').AsString;
//        objRecebimento.RecAgenciaConta        := qryTek.FieldByName('agencia_ctac').AsString;
//        objRecebimento.RecDigitoAgenciaConta  := qryTek.FieldByName('digitoagencia_ctac').AsString;
//        objRecebimento.RecBanco               := qryTek.FieldByName('banco_ctac').AsInteger;
//        objRecebimento.RecTituloConta         := qryTek.FieldByName('titulo_ctac').AsString;
      end;

      ObjRecebimento.RecValor           := qryTek.FieldByName('valor_rec').AsCurrency;

      if (ObjRecebimento.RecValor < 0) then
        ObjRecebimento.RecValor := (objRecebimento.RecValor * -1);

      ObjRecebimento.RecValorDesconto   := qryTek.FieldByName('desconto_rec').AsCurrency;
      ObjRecebimento.RecValorDescCartao := 0;
      ObjRecebimento.RecValorAcrescimo  := 0;
      ObjRecebimento.RecObservacao      := qryTek.FieldByName('observacao_rec').AsString;
      ObjRecebimento.RecOrigem          := 'IMPORTACAO';
      ObjRecebimento.RecUsuario         := 1;

      if (qryTek.FieldByName('contabil_rec').AsString = 'S') then
        objRecebimento.RecSistema := 'N'
      else
        objRecebimento.RecSistema := 'S';

      {Chamar o Incluir Recebimento}
      vIdRecebimento := UClassRecebimento.IncluirRecebimento(objRecebimento, transTek);

      if (qryTek.FieldByName('pagamento_rec').AsDateTime > 0) then
      begin
        {Carregar o Recebimento Item de Baixa}

        objRecebimentoItem := TRecebimentoItem.Create;
        try
          objRecebimentoItem.RitRecebimento     := vIdRecebimento;
          objRecebimentoItem.RitAcao            := 'RC';
          objRecebimentoItem.RitDtAcao          := qryTek.FieldByName('pagamento_rec').AsDateTime;
          objRecebimentoItem.RitValor           := ObjRecebimento.RecValor;
          objRecebimentoItem.RitHistorico       := ObjRecebimento.RecObservacao;
          objRecebimentoItem.RitDtLancamento    := ObjRecebimento.RecDtLancamento;
          objRecebimentoItem.RitOrigemMovimento := 'IMPORTACAO';
          objRecebimentoItem.RitOrigemNumero    := ObjRecebimento.RecIdOrigem;
          objRecebimentoItem.RitEspecieMoeda    := 'DN';
          objRecebimentoItem.RitUsuario         := ObjRecebimento.RecUsuario;
          UClassRecebimento.IncluirMovimentacaoRecebimento(objRecebimentoItem, transTek);
        finally
          FreeAndNil(objRecebimento);
          FreeAndNil(objRecebimentoItem);
        end;
      end;
    end;
    qryTek.Next;
  end;
  MessageDlg('RECEBIMENTOS IMPORTADOS COM SUCESSO.',  mtInformation, [mbOK], 0);
end;

procedure ImportarContasPagarTECMAR;
var
  qryParma, qryTek: TFDQuery;
  dtsTek : TdataSource;
  conTek : TFDConnection;
  transTek : TFDTransaction;
  vIdPagamento : Integer;
  objPagamento : TPagamento;
  objPagamentoItem : TPagamentoItem;

begin
  vIdPagamento := 0;

  qryParma := TFDQuery.Create(nil);
  qryParma.Connection := DMBase.fdconBase;
  qryParma.Transaction := DMBase.fdtrnsBase;

  qryTek := TFDQuery.Create(nil);
  qryTek.Connection := DMImportacaoTECMAR.conTECMAR;
  qryTek.Transaction := DMImportacaoTECMAR.fdtrnsImportacao;

  dtsTek := TDataSource.Create(nil);
  dtsTek.DataSet := qryTek;

  with qryTek do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                        ');
    SQL.Add('    pagar.autoinc_pagar,      ');
    SQL.Add('    pagar.fornecedor_pagar,   ');
    SQL.Add('    pagar.documento_pagar,    ');
    SQL.Add('    pagar.data_pagar,         ');
    SQL.Add('    pagar.vencimento_pagar,   ');
    SQL.Add('    pagar.pagamento_pagar,    ');
    SQL.Add('    pagar.valor_pagar,        ');
    SQL.Add('    pagar.juros_pagar,        ');
    SQL.Add('    pagar.desconto_pagar,     ');
    SQL.Add('    pagar.observacao_pagar,   ');
    SQL.Add('    pagar.valorpago_pagar,    ');
    SQL.Add('    pagar.contabil_pagar      ');
    SQL.Add('from pagar                    ');
    SQL.Add('where pagar.empresa_pagar = ' +  IntToStr(vEmpresaBuscar));
    Open();
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacao.DataSource := nil;
    gridImportacao.Columns.Clear;
    qryTek.DisableControls;
    gridImportacao.DataSource := dtsTek;
    qryTek.EnableControls;
  end;
 qryTek.First;

  //TGlobal.GetInstance.EmpId := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;

  while not qryTek.Eof do
  begin
    objPagamento := TPagamento.Create;

    //if ClienteImportado(qryTek.FieldByName('fornecedor_pagar').AsInteger, 'F') > 0 then
    begin
      if (qryTek.FieldByName('valor_pagar').AsCurrency < 0) then
        objPagamento.PagTipo            := 'CR'
      else
      if (qryTek.FieldByName('valor_pagar').AsCurrency > 0) then
        objPagamento.PagTipo            := 'DP';

      if (qryTek.FieldByName('pagamento_pagar').AsDateTime > 0) then
      begin
        objPagamento.PagStatus          := 'BX';
        objPagamento.PagAberto          := 'N';
      end
      else
      begin
        objPagamento.PagStatus          := 'AB';
        objPagamento.PagAberto          := 'S';
      end;

      objPagamento.PagFornecedor      := qryTek.FieldByName('fornecedor_pagar').AsInteger;
      objPagamento.PagDtEmissao       := qryTek.FieldByName('data_pagar').AsDateTime;
      objPagamento.PagDtVencimento    := qryTek.FieldByName('vencimento_pagar').AsDateTime;
      objPagamento.PagDtLancamento    := UClassGlobal.getDate;
      objPagamento.PagDocumento       := qryTek.FieldByName('documento_pagar').AsString;
      objPagamento.pagValor           := qryTek.FieldByName('valor_pagar').AsCurrency;
      objPagamento.PagValorDesconto   := qryTek.FieldByName('desconto_pagar').AsCurrency;
      objPagamento.PagValorAcrescimo  := 0;
      objPagamento.PagObservacao      := qryTek.FieldByName('observacao_pagar').AsString;
      objPagamento.PagOrigem          := 'IMPORTACAO';
      objPagamento.PagUsuario         := 1;
      //objPagamento.Pag         := 1;
      //objPagamento.PagUsuario         := 1;

      if (qryTek.FieldByName('contabil_pagar').AsString = 'S') then
        objPagamento.PagSistema := 'N'
      else
        objPagamento.PagSistema := 'S';

      {Chamar o Incluir Pagamento}
      vIdPagamento := UClassPagamento.IncluirPagamento(objPagamento, transTek);

      if (qryTek.FieldByName('pagamento_pagar').AsDateTime > 0) then
      begin
        {Carregar o Pagamento Item de Baixa}

        objPagamentoItem := TPagamentoItem.Create;
        try
          objPagamentoItem.PitPagamento       := vIdPagamento;
          objPagamentoItem.PitAcao            := 'PG';
          objPagamentoItem.PitDtAcao          := qryTek.FieldByName('pagamento_pagar').AsDateTime;
          objPagamentoItem.PitValor           := objPagamento.PagValor;
          objPagamentoItem.PitHistorico       := objPagamento.PagObservacao;
          objPagamentoItem.PitDtLancamento    := objPagamento.PagDtLancamento;
          objPagamentoItem.PitOrigemMovimento := 'IMPORTACAO';
          objPagamentoItem.PitOrigemNumero    := objPagamento.PagIdOrigem;
          objPagamentoItem.PitEspecieMoeda    := 'DN';
          objPagamentoItem.PitUsuario         := objPagamento.PagUsuario;
          UClassPagamento.IncluirMovimentacaoPagamento(objPagamentoItem, transTek);
        finally
          FreeAndNil(objPagamento);
          FreeAndNil(objPagamentoItem);
        end;
      end;
    end;
    qryTek.Next;
  end;
  MessageDlg('PAGAMENTOS IMPORTADOS COM SUCESSO.',  mtInformation, [mbOK], 0);
end;

procedure ImportarChequesRecebidosTECMAR;
var
  qryParma, qryTek: TFDQuery;
  dtsTek : TdataSource;
  conTek : TFDConnection;
  transTek : TFDTransaction;
  vIdCheque : Integer;
  objCheque : TChequeRecebido;
  objChequeItem : TChequeRecebidoItem;
  vSituacaoCheque, vTipoBaixaCheque, vReapresentavelCheque, vChequeDevolvidoPago : string;

begin
  vIdCheque := 0;
  vSituacaoCheque := EmptyStr;
  vTipoBaixaCheque := EmptyStr;
  vReapresentavelCheque := EmptyStr;
  vChequeDevolvidoPago := EmptyStr;

  qryParma := TFDQuery.Create(nil);
  qryParma.Connection := DMBase.fdconBase;
  qryParma.Transaction := DMBase.fdtrnsBase;

  qryTek := TFDQuery.Create(nil);
  qryTek.Connection := DMImportacaoTECMAR.conTECMAR;
  qryTek.Transaction := DMImportacaoTECMAR.fdtrnsImportacao;

  dtsTek := TDataSource.Create(nil);
  dtsTek.DataSet := qryTek;

  with qryTek do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                ');
    SQL.Add('    cheque.autoinc_cheque,            ');
    SQL.Add('    cheque.cliente_cheque,            ');
    SQL.Add('    cheque.numero_cheque,             ');
    SQL.Add('    cheque.sacado_cheque,             ');
    SQL.Add('    cheque.entrada_cheque,            ');
    SQL.Add('    cheque.deposito_cheque,           ');
    SQL.Add('    cheque.prorrogacao_cheque,        ');
    SQL.Add('    cheque.datafinal_cheque,          ');
    SQL.Add('    cheque.baixa_cheque,              ');
    SQL.Add('    cheque.tipobaixa_cheque,          ');
    SQL.Add('    cheque.devolucao1_cheque,         ');
    SQL.Add('    cheque.devolucao2_cheque,         ');
    SQL.Add('    cheque.baixaanterior_cheque,      ');
    SQL.Add('    cheque.recolhimento_cheque,       ');
    SQL.Add('    cheque.valor_cheque,              ');
    SQL.Add('    cheque.banco_cheque,              ');
    SQL.Add('    cheque.agencia_cheque,            ');
    SQL.Add('    cheque.conta_cheque,              ');
    SQL.Add('    cheque.motivodev_cheque,          ');
    SQL.Add('    cheque.observacao_cheque,         ');
    SQL.Add('    cheque.fornecedor_cheque,         ');
    SQL.Add('    cheque.proprio_cheque,            ');
    SQL.Add('    cheque.contabil_cheque,           ');
    SQL.Add('    cheque.situacao_cheque,           ');
    SQL.Add('    cheque.reapresentavel_cheque,     ');
    SQL.Add('    cheque.devolvpag_cheque,          ');
    SQL.Add('    cheque.ultimadevolucao_cheque,    ');
    SQL.Add('    situacao.descricao_situacao       ');
    SQL.Add('from cheque                           ');
    SQL.Add('left outer join situacao on (cheque.situacao_cheque = situacao.codigo_situacao) ');
    SQL.Add('where cheque.empresa_cheque = ' +  IntToStr(vEmpresaBuscar));
    Open();
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdtecmar.DataSource := nil;
    dbgrdtecmar.Columns.Clear;
    qryTek.DisableControls;
    dbgrdtecmar.DataSource := dtsTek;
    qryTek.EnableControls;
  end;
  qryTek.First;

  //TGlobal.GetInstance.EmpId := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;

  while not qryTek.Eof do
  begin
    objCheque := TChequeRecebido.Create;

    //if ClienteImportado(qryTek.FieldByName('cliente_cheque').AsInteger, 'C') > 0 then
    begin
      objCheque.ChrCliente := qryTek.FieldByName('cliente_cheque').AsInteger;

      if (qryTek.FieldByName('baixa_cheque').AsDateTime > 0) then
      begin
        objCheque.ChrStatus   := 'BX';
        objCheque.ChrSituacao := 'CD';
      end
      else
      begin
        objCheque.ChrStatus   := 'AB';
        objCheque.ChrSituacao := 'CR';
      end;

      if (qryTek.FieldByName('devolucao1_cheque').AsDateTime > 0) then
      begin
        if (qryTek.FieldByName('reapresentavel_cheque').AsString <> 'S') then
        begin
          objCheque.ChrStatus   := 'BX';
          vReapresentavelCheque := 'Cheque não reapresentável.';
        end
        else
          objCheque.ChrStatus   := 'AB';

        objCheque.ChrSituacao := 'C1';

        if (qryTek.FieldByName('devolvpag_cheque').AsString <> 'S') then
        begin
          objCheque.ChrStatus   := 'BX';
          objCheque.ChrSituacao := 'CD';
        end;
      end;

      if (qryTek.FieldByName('devolucao2_cheque').AsDateTime > 0) then
      begin
        objCheque.ChrStatus   := 'BX';
        objCheque.ChrSituacao := 'CI';
      end;

      objCheque.ChrNumeroCheque       := qryTek.FieldByName('numero_cheque').AsString;
      //Fazer método para buscar o banco pelo nome na tabela de bancos e retornar o id.
      objCheque.ChrBanco              := qryTek.FieldByName('banco_cheque').AsString;  //UClassGlobal.getDate;

      objCheque.ChrNumeroAgencia      := qryTek.FieldByName('agencia_cheque').AsString;
      objCheque.ChrNumeroConta        := qryTek.FieldByName('conta_cheque').AsString;
      objCheque.ChrTitular            := qryTek.FieldByName('sacado_cheque').AsString;
      objCheque.ChrValorCheque        := qryTek.FieldByName('valor_cheque').AsCurrency;
      objCheque.ChrDtEmissao          := qryTek.FieldByName('entrada_cheque').AsDateTime;
      objCheque.ChrDtVencimento       := qryTek.FieldByName('deposito_cheque').AsDateTime;
      objCheque.ChrDtEmissaoIni       := qryTek.FieldByName('entrada_cheque').AsDateTime;
      objCheque.ChrDtVenctoIni        := qryTek.FieldByName('deposito_cheque').AsDateTime;
      objCheque.ChrDtEmissaoFinal     := qryTek.FieldByName('prorrogacao_cheque').AsDateTime;
      objCheque.ChrDtVenctoFinal      := qryTek.FieldByName('datafinal_cheque').AsDateTime;
      objCheque.ChrVencimentoOriginal := qryTek.FieldByName('deposito_cheque').AsDateTime;
      objCheque.ChrUsuario            := 1;
      objCheque.ChrDtLancamento       := UClassGlobal.getDate;

      if (qryTek.FieldByName('proprio_cheque').AsString <> 'S') then
        objCheque.ChrTipoCheque := 'T'
      else
        objCheque.ChrTipoCheque := 'P';

      objCheque.ChrOrigem := 'IMPORTACAO';
      //objCheque.ChrIdOrigem           := 1;
      if (qryTek.FieldByName('contabil_cheque').AsString = 'S') then
        objCheque.ChrSistema := 'S'
      else
        objCheque.ChrSistema := 'N';

      vSituacaoCheque := 'Situação: ' + qryTek.FieldByName('descricao_situacao').AsString + '.';

      case (qryTek.FieldByName('situacao_cheque').AsInteger) of
        0 : vTipoBaixaCheque := 'INDEFINIDO.';
        1 : vTipoBaixaCheque := 'DEPOSITADO.';
        2 : vTipoBaixaCheque := 'REPASSADO.';
        3 : vTipoBaixaCheque := 'DESCONTADO.';
        4 : vTipoBaixaCheque := 'SUBSTITUÍDO.';
      end;

      objCheque.ChrHistorico := vSituacaoCheque + #13 + vTipoBaixaCheque + #13 + vReapresentavelCheque;

      {Chamar o Incluir Pagamento}
      vIdCheque := UClassChequeRecebido.IncluirChequeRecebido(objCheque, transTek);

      if (qryTek.FieldByName('baixa_cheque').AsDateTime > 0) then
      begin
        {Carregar o Pagamento Item de Baixa}

        objChequeItem := TChequeRecebidoItem.Create;
        try
          objChequeItem.ChriChequeRecebido  := vIdCheque;
          objChequeItem.ChriAcao            := 'CR';
          objChequeItem.ChriDtAcao          := objCheque.ChrDtEmissao;
          objChequeItem.ChriHistorico       := objCheque.ChrHistorico;
          objChequeItem.ChriDtLancamento    := objCheque.ChrDtLancamento;
          objChequeItem.ChriOrigemMovimento := 'IMPORTACAO';
          objChequeItem.ChriOrigemNumero    := objCheque.ChrIdOrigem;
          objChequeItem.ChriUsuario         := 1;
          UClassChequeRecebido.IncluirMovimentacaoChequeRecebidoItem(objChequeItem, transTek);
        finally
          FreeAndNil(objCheque);
          FreeAndNil(objChequeItem);
        end;
      end;
    end;
    qryTek.Next;
  end;
  MessageDlg('CHEQUES RECEBIDOS IMPORTADOS COM SUCESSO.',  mtInformation, [mbOK], 0);
end;

procedure ImportarChequesEmitidosTECMAR;
var
  qryParma, qryTek: TFDQuery;
  dtsTek : TdataSource;
  conTek : TFDConnection;
  transTek : TFDTransaction;
  vIdCheque : Integer;
  objCheque : TChequeEmitido;
  objChequeItem : TChequeEmitidoItem;
  objChequeBuscado : TPesquisaBaixaCheque;
  objContaBancaria : TContaBancaria;

begin
  vIdCheque := 0;

  qryParma := TFDQuery.Create(nil);
  qryParma.Connection := DMBase.fdconBase;
  qryParma.Transaction := DMBase.fdtrnsBase;

  qryTek := TFDQuery.Create(nil);
  qryTek.Connection := DMImportacaoTECMAR.conTECMAR;
  qryTek.Transaction := DMImportacaoTECMAR.fdtrnsImportacao;

  dtsTek := TDataSource.Create(nil);
  dtsTek.DataSet := qryTek;

  with qryTek do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                    ');
    SQL.Add('    cheque_emitido.empresa_chqemi,        ');
    SQL.Add('    cheque_emitido.autoinc_chqemi,        ');
    SQL.Add('    cheque_emitido.numero_chqemi,         ');
    SQL.Add('    cheque_emitido.nome_chqemi,           ');
    SQL.Add('    cheque_emitido.data_chqemi,           ');
    SQL.Add('    cheque_emitido.valor_chqemi,          ');
    SQL.Add('    cheque_emitido.motivo_chqemi,         ');
    SQL.Add('    cheque_emitido.dtpredat_chqemi,       ');
    SQL.Add('    cheque_emitido.fornecedor_chqemi,     ');
    SQL.Add('    cheque_emitido.tipo_chqemi,           ');
    SQL.Add('    cheque_emitido.banco_chqemi,          ');
    SQL.Add('    cheque_emitido.transferencia_chqemi,  ');
    SQL.Add('    banco.nome_ban,                       ');
    SQL.Add('    conta_corrente.codigo_ctac,           ');
    SQL.Add('    conta_corrente.conta_ctac,            ');
    SQL.Add('    conta_corrente.digitoconta_ctac,      ');
    SQL.Add('    conta_corrente.agencia_ctac,          ');
    SQL.Add('    conta_corrente.digitoagencia_ctac,    ');
    SQL.Add('    conta_corrente.titulo_ctac            ');
    SQL.Add('from cheque_emitido                       ');
    SQL.Add('   left outer join banco on (cheque_emitido.banco_chqemi = banco.codigo_ban)                                  ');
    SQL.Add('   left outer join conta_corrente on (cheque_emitido.contacorrente_chqemi = conta_corrente.codigo_ctac)       ');
    SQL.Add('where cheque_emitido.empresa_chqemi = ' +  IntToStr(vEmpresaBuscar)                                            );
    SQL.Add('order by cheque_emitido.autoinc_chqemi                                                                        ');
    Open();
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdtecmar.DataSource := nil;
    dbgrdtecmar.Columns.Clear;
    qryTek.DisableControls;
    dbgrdtecmar.DataSource := dtsTek;
    qryTek.EnableControls;
  end;
  qryTek.First;

  //TGlobal.GetInstance.EmpId := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;

  while not qryTek.Eof do
  begin
    objCheque := TChequeEmitido.Create;
    objChequeBuscado := TPesquisaBaixaCheque.Create;
    objContaBancaria := TContaBancaria.Create;

    //if ClienteImportado(qryTek.FieldByName('fornecedor_chqemi').AsInteger, 'F') > 0 then
    begin
      objCheque.CheFornecedor := qryTek.FieldByName('fornecedor_chqemi').AsInteger;

//      if (qryTek.FieldByName('dtpredat_chqemi').AsDateTime > UClassGlobal.getDate) then
//        objCheque.CheStatus           := 'BX'
//      else
//        objCheque.CheStatus           := 'AB';

      objChequeBuscado := PesquisarBaixaChequeTECMAR(vEmpresaBuscar, qryTek.FieldByName('codigo_ctac').AsInteger, qryTek.FieldByName('numero_chqemi').AsString);
      if (objChequeBuscado.Status = 'S') then
      begin
        objCheque.CheStatus        := 'CP';
        objCheque.CheDtCompensacao := objChequeBuscado.DataBaixa;
      end
      else
        objCheque.CheStatus        := 'AB';

      objCheque.CheNumeroCheque       := qryTek.FieldByName('numero_chqemi').AsString;
      //Fazer método para buscar o banco pelo nome na tabela de bancos e retornar o id.
      objCheque.CheBanco              := qryTek.FieldByName('nome_ban').AsString;  //UClassGlobal.getDate;

      //Buscar os dados corretos da conta bancária
      if (vEmpresaBuscar = 1) then
      begin
        case qryTek.FieldByName('codigo_ctac').AsInteger of
          15 : objContaBancaria := PesquisarContaCorrente(TGlobal.GetInstance.EmpId, 17);
          16 : objContaBancaria := PesquisarContaCorrente(TGlobal.GetInstance.EmpId, 18);
          22 : objContaBancaria := PesquisarContaCorrente(TGlobal.GetInstance.EmpId, 1);
          25 : objContaBancaria := PesquisarContaCorrente(TGlobal.GetInstance.EmpId, 13);
          2 : objContaBancaria := PesquisarContaCorrente(TGlobal.GetInstance.EmpId, 11);
          24 : objContaBancaria := PesquisarContaCorrente(TGlobal.GetInstance.EmpId, 12);
          27 : objContaBancaria := PesquisarContaCorrente(TGlobal.GetInstance.EmpId, 24);
          21 : objContaBancaria := PesquisarContaCorrente(TGlobal.GetInstance.EmpId, 19);
          19 : objContaBancaria := PesquisarContaCorrente(TGlobal.GetInstance.EmpId, 16);
        end;
      end
      else
      if (vEmpresaBuscar = 3) then
      begin
        case qryTek.FieldByName('codigo_ctac').AsInteger of
          18 : objContaBancaria := PesquisarContaCorrente(TGlobal.GetInstance.EmpId, 3);
          28 : objContaBancaria := PesquisarContaCorrente(TGlobal.GetInstance.EmpId, 26);
          17 : objContaBancaria := PesquisarContaCorrente(TGlobal.GetInstance.EmpId, 2);
          16 : objContaBancaria := PesquisarContaCorrente(TGlobal.GetInstance.EmpId, 18);
          20 : objContaBancaria := PesquisarContaCorrente(TGlobal.GetInstance.EmpId, 20);
          26 : objContaBancaria := PesquisarContaCorrente(TGlobal.GetInstance.EmpId, 21);
          10 : objContaBancaria := PesquisarContaCorrente(TGlobal.GetInstance.EmpId, 8);
        end;
      end;

      objCheque.CheBanco              := objContaBancaria.Banco;
      objCheque.CheBancoAgencia       := objContaBancaria.BancoAgencia;
      objCheque.CheContaBancaria      := objContaBancaria.NumeroContanco;

      //      objCheque.CheBancoAgencia       := qryTek.FieldByName('agencia_ctac').AsString;
      //      objCheque.CheContaBancaria      := qryTek.FieldByName('conta_ctac').AsString + ' ' + qryTek.FieldByName('digitoconta_ctac').AsString;
      //objCheque.CheNominal            := qryTek.FieldByName('titulo_ctac').AsString;
      objCheque.CheValorCheque        := qryTek.FieldByName('valor_chqemi').AsCurrency;
      objCheque.CheDtEmissao          := qryTek.FieldByName('data_chqemi').AsDateTime;
      objCheque.CheDtVencimento       := qryTek.FieldByName('dtpredat_chqemi').AsDateTime;
      objCheque.CheDtEmissaoIni       := qryTek.FieldByName('data_chqemi').AsDateTime;
      objCheque.CheDtVenctoIni        := qryTek.FieldByName('dtpredat_chqemi').AsDateTime;
      objCheque.CheDtEmissaoFinal     := qryTek.FieldByName('data_chqemi').AsDateTime;
      objCheque.CheDtVenctoFinal      := qryTek.FieldByName('dtpredat_chqemi').AsDateTime;

      objCheque.CheHistorico          := qryTek.FieldByName('motivo_chqemi').AsString;
      objCheque.CheUsuario            := 1;
      objCheque.CheDtLancamento       := UClassGlobal.getDate;
      objCheque.CheOrigem             := 'IMPORTACAO';

      vIdCheque := UClassChequeEmitido.IncluirChequeEmitido(objCheque, transTek);

      if (qryTek.FieldByName('dtpredat_chqemi').AsDateTime > UClassGlobal.getDate) then
      begin
            objChequeItem := TChequeEmitidoItem.Create;
        try
          objChequeItem.CheiChequeEmitido   := vIdCheque;
          objChequeItem.CheiAcao            := 'DP';
          objChequeItem.CheiDtProcessamento := objCheque.CheDtCompensacao;
          objChequeItem.CheiHistorico       := objCheque.CheHistorico;
          objChequeItem.CheiDtLancamento    := objCheque.CheDtLancamento;
          objChequeItem.CheiOrigemMovimento := 'IMPORTACAO';
          objChequeItem.CheiOrigemNumero    := objCheque.CheIdOrigem;
          objChequeItem.CheiUsuario         := 1;
          UClassChequeEmitido.IncluirMovimentacaoChequeEmitido(objChequeItem, transTek);
        finally
          FreeAndNil(objCheque);
          FreeAndNil(objChequeItem);
        end;
      end;
    end;
    qryTek.Next;
  end;
  MessageDlg('CHEQUES RECEBIDOS IMPORTADOS COM SUCESSO.',  mtInformation, [mbOK], 0);
end;

function PesquisarBaixaChequeTECMAR(Empresa, Conta : Integer; Cheque : string) : TPesquisaBaixaCheque;
var
  qryBusca : TFDQuery;
  dtsBusca : TdataSource;
  objBuscaChequeBaixado : TPesquisaBaixaCheque;
begin
  qryBusca := TFDQuery.Create(nil);
  qryBusca.Connection := DMImportacaoTecmar.conTECMAR;
  qryBusca.Transaction := DMImportacaoTecmar.fdtrnsImportacao;

  dtsBusca := TDataSource.Create(nil);
  dtsBusca.DataSet := qryBusca;

  objBuscaChequeBaixado := TPesquisaBaixaCheque.Create;

  with qryBusca do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                                                                          ');
    SQL.Add('    cx_movimento.realizado_movtocai,                                                            ');
    SQL.Add('    cx_movimento.data_realizacao_movtocai                                                       ');
    SQL.Add('from cx_movimento                                                                               ');
    SQL.Add('inner join conta_corrente on (conta_corrente.empresacx_ctac = cx_movimento.empresa_movtocai)    ');
    SQL.Add('where cx_movimento.documento_movtocai = :cheque                                                 ');
    SQL.Add('   and cx_movimento.tipo_movtocai = ''S''                                                       ');
    SQL.Add('   and conta_corrente.codigo_ctac = :conta                                                      ');
    SQL.Add('   and cx_movimento.empresa_movtocai = conta_corrente.empresacx_ctac                            ');
    ParamByName('cheque').AsString := Cheque;
    ParamByName('conta').AsInteger := Conta;
    Open;
  end;

  qryBusca.First;

  while not qryBusca.Eof do
  begin
    with objBuscaChequeBaixado do
    begin
      Status    := Trim(qryBusca.FieldByName('realizado_movtocai').AsString);
      DataBaixa := qryBusca.FieldByName('data_realizacao_movtocai').AsDateTime;
    end;
    qryBusca.Next;
  end;
  Result := objBuscaChequeBaixado;
  //FreeAndNil(objBuscaChequeBaixado);
end;

procedure ImportarTransportadorTECMAR;
var
  qryTransp : TFDQuery;
  dtsTransp : TdataSource;
  objTransp : TTransportador;
  objCidade : TCidade;
begin
  qryTransp := TFDQuery.Create(nil);
  qryTransp.Connection := DMImportacaoTecmar.conTECMAR;
  qryTransp.Transaction := DMImportacaoTecmar.fdtrnsImportacao;

  dtsTransp := TDataSource.Create(nil);
  dtsTransp.DataSet := qryTransp;

  objTransp := TTransportador.Create;
  objTransp.TranspCidade := TCidade.Create;

  with qryTransp do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select CODIGO_TRANSP, NOME_TRANSP, TRANSPORTADORA_TRANSP, APELIDO_TRANSP, ENDERECO_TRANSP, NUMERO_TRANSP,                      ');
    SQL.Add('       COMPLEMENTO_TRANSP, BAIRRO_TRANSP, CIDADE_TRANSP, PLACA_TRANSP, CPF_TRANSP, CNPJ_TRANSP, INSCESTADUAL_TRANSP,           ');
    SQL.Add('       TELEFONE_TRANSP, CELULAR_TRANSP, TIPOTRANSPORTADOR_TRANSP, METRAGEMCUBICA_TRANSP, OBSERVACAO_TRANSP, CEP_TRANSP,        ');
    SQL.Add('       INSCRICAOINSS_TRANSP, SALARIO_TRANSP, VENCIMENTOCARTEIRA_TRANSP, UFPLACA_TRANSP, FORNECEDOR_TRANSP,                     ');
    SQL.Add('       PLACA2_TRANSP, UFPLACA2_TRANSP, PLACA3_TRANSP, UFPLACA3_TRANSP, RNTC_TRANSP, RNTC2_TRANSP, RNTC3_TRANSP,                ');
    SQL.Add('       PLACA4_TRANSP, UFPLACA4_TRANSP, RNTC4_TRANSP, PLACA5_TRANSP, UFPLACA5_TRANSP, RNTC5_TRANSP, PLACA6_TRANSP,              ');
    SQL.Add('       UFPLACA6_TRANSP, RNTC6_TRANSP, EMAIL_NFE_TRANSP, TIPOVEICULO_TRANSP, CIDADE.NOME_CID                                    ');
    SQL.Add('from TRANSPORTADOR left outer join cidade on (transportador.cidade_transp = cidade.codigo_cid)                                 ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgrdtecmar.DataSource := nil;
    dbgrdtecmar.Columns.Clear;
    qryTransp.DisableControls;
    dbgrdtecmar.DataSource := dtsTransp;
    qryTransp.EnableControls;
  end;

  qryTransp.First;

  while not qryTransp.Eof do
  begin
    if (qryTransp.FieldByName('CODIGO_TRANSP').AsInteger <> 173) then
    begin
      with objTransp do
      begin
        TranspId               := qryTransp.FieldByName('CODIGO_TRANSP').AsInteger;
        TranspRSocialNome      := qryTransp.FieldByName('NOME_TRANSP').AsString;
        TranspFantasiaApelido  := qryTransp.FieldByName('TRANSPORTADORA_TRANSP').AsString;

        if Length(qryTransp.FieldByName('CPF_TRANSP').AsString) > 0 then
        begin
          TranspTipoPessoa := 'F';
          TranspCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryTransp.FieldByName('CPF_TRANSP').AsString), 0, 14);
          //TranspIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryTransp.FieldByName('INSCESTADUAL_TRANSP').AsString), 0, 18);
        end
        else
        if Length(qryTransp.FieldByName('CNPJ_TRANSP').AsString) > 0 then
        begin
          TranspTipoPessoa := 'J';
          TranspCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryTransp.FieldByName('CNPJ_TRANSP').AsString), 0, 14);
          TranspIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryTransp.FieldByName('INSCESTADUAL_TRANSP').AsString), 0, 18);
        end;

        objTransp.TranspEndereco         := qryTransp.FieldByName('ENDERECO_TRANSP').AsString;
        objTransp.TranspComplemento      := qryTransp.FieldByName('COMPLEMENTO_TRANSP').AsString;
        objTransp.TranspNumero           := qryTransp.FieldByName('NUMERO_TRANSP').AsString;
        objTransp.TranspBairro           := qryTransp.FieldByName('BAIRRO_TRANSP').AsString;
        objTransp.TranspCep              := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryTransp.FieldByName('CEP_TRANSP').AsString), 0, 8));
        objTransp.TranspTelefone         := qryTransp.FieldByName('TELEFONE_TRANSP').AsString;
        objTransp.TranspFax              := qryTransp.FieldByName('TELEFONE_TRANSP').AsString;
        objTransp.TranspCelular          := qryTransp.FieldByName('CELULAR_TRANSP').AsString;
        objTransp.TranspEmail            := qryTransp.FieldByName('EMAIL_NFE_TRANSP').AsString;

        if (RetornaMeuCodigoCidadePorNome(qryTransp.FieldByName('NOME_CID').AsString)) < 1 then
        begin
          TranspObservacao := 'CIDADE: ' + Copy(qryTransp.FieldByName('NOME_CID').AsString, 0, 100) + #13 + ' ' +
                           'OBSERVACOES: ' + Trim(Copy(qryTransp.FieldByName('OBSERVACAO_TRANSP').AsString, 0, 2000));
        end
        else
        begin
          objTransp.TranspCidade.CidId := RetornaMeuCodigoCidadePorNome(qryTransp.FieldByName('NOME_CID').AsString);
          TranspObservacao := 'OBSERVACOES: ' + Trim(Copy(qryTransp.FieldByName('OBSERVACAO_TRANSP').AsString, 0, 2000));
        end;

        objTransp.TranspStatus           := 'A';
        objTransp.TranspPlaca            := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryTransp.FieldByName('PLACA_TRANSP').AsString), 0, 7));
        objTransp.TranspPlacaUF          := qryTransp.FieldByName('UFPLACA_TRANSP').AsString;
      end;

      try
        UClassTransportador.IncluirTransportador(objTransp, DMBase.fdtrnsBase);
      except
        begin
          ShowMessage('Erro ao incluir TRANSPORTADOR na base de dados.');
          Exit;
        end;
      end;
    end;
    qryTransp.Next;
  end;
  FreeAndNil(objTransp);
  Mensagem(qryTransp.RecordCount, 'TRANSPORTADORES');
end;

function PesquisarContaCorrente(empresa, meuIdConta : integer) : TContaBancaria;
var
  qryPesquisa : TFDQuery;
  objConta : TContaBancaria;
begin
  qryPesquisa := TFDQuery.Create(nil);
  qryPesquisa.Connection := DMBase.fdconBase;
  qryPesquisa.Transaction := DMBase.fdtrnsBase;

  objConta := TContaBancaria.Create;
  try
    with qryPesquisa do
    begin
      try
        Close;
        SQL.Clear;
        SQL.Add('select CBC_BANCO, CBC_BANCO_AGENCIA, CBC_NUMERO_CONTA, CBC_EMPRESA, CBC_DT_LANCAMENTO, CBC_DT_ABERTURA, CBC_TITULAR,  ');
        SQL.Add('CBC_LIMITE, CBC_STATUS, CBC_PLANO_CONTAS, CBC_PLANO_CONTAS_PADRAO, CBC_CONTA_ATIVO, CBC_CONTA_DESPESAS,               ');
        SQL.Add('CBC_CONTA_DESCONTO, CBC_CONTA_BOLETOS, CBC_ULTIMO_CHEQUE, CBC_VALOR_CHEQUE                                            ');
        SQL.Add('from TB_CONTA_BANCARIA                                                                                                ');
        SQL.Add('where CBC_EMPRESA = :CBC_EMPRESA                                                                                      ');
        SQL.Add('and CBC_MEU_ID = :CBC_MEU_ID                                                                                       ');

        ParamByName('CBC_EMPRESA').AsInteger := empresa;
        ParamByName('CBC_MEU_ID').AsInteger := meuIdConta;
        Open;
      except
        //Result.Banco := 0;
        Exit;
      end;
    end;
  finally
    if (qryPesquisa.FieldByName('CBC_BANCO_AGENCIA').AsString <> EmptyStr) then
    begin
      objConta.Banco          := qryPesquisa.FieldByName('CBC_BANCO').AsString;
      objConta.BancoAgencia   := qryPesquisa.FieldByName('CBC_BANCO_AGENCIA').AsString;
      objConta.NumeroContanco := qryPesquisa.FieldByName('CBC_NUMERO_CONTA').AsString;
      objConta.Titular        := qryPesquisa.FieldByName('CBC_TITULAR').AsString;
    end;
//    else
//      Result := 0;

    Result := objConta;
    qryPesquisa.Destroy;
    //FreeAndNil(objConta);

  end;
end;

end.


