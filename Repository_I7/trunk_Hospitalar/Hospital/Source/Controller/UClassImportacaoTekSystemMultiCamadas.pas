unit UClassImportacaoTekSystemMultiCamadas;

interface

  procedure Mensagem(QtdRegistros : Integer; Tabela : string);
  procedure AbrirConexaoDECOR(Caminho : string; EmpresaBuscar : integer);
  procedure ImportarClienteDECOR;
  //procedure ImportarFornecedorDECOR;
  function RetornaMeuCodigoCidadePorNome(NomeMunicipio : String) : integer;

implementation

uses
  UManImportacaoWGestor, firedac.comp.client, Data.DB, system.SysUtils, Vcl.Dialogs, Vcl.Forms, UDMImportacaoTekSystemMulticamadas, UDMBase, UClassCliente, UClassCidade, UClassGlobal, UClassImportacaoDATAC, UClassImportacaoDados, UClassImportacaoCliente;

procedure Mensagem(QtdRegistros : Integer; Tabela : string);
begin
  with frmImportacaoWgestor do
  begin
    lblImportandoDATAC.Caption := IntToStr(QtdRegistros);
    lblStatusDATAC.Caption := 'Status : Importação de ' + Tabela + ' concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE ' + Tabela + '.',  mtInformation, [mbOK], 0);
end;

procedure AbrirConexaoDECOR(Caminho : string; EmpresaBuscar : integer);
begin
  with DMDECOR do
  begin
    try
      conDECOR.Params.Values['Database'] := trim(Caminho);
      conDECOR.Params.Values['Server'] := DMBase.fdconBase.Params.Values['Server'];
      Link.VendorLib := dmbase.fdlnkBase.VendorLib;
      conDECOR.Connected := True;
    except
      ShowMessage('Falha ao concectao ao banco de dados TECMAR.');
    end;
    if (conDECOR.Connected = true) then
      ShowMessage('Base TECMAR conectada com sucesso! - Pronto para iniciar importação.');
  end;
end;

procedure ImportarClienteDECOR;
var
  vUltimoValido : Integer;
  qryCliente : TFDQuery;
  dtsCliente : TdataSource;
  objCliente : TCliente;
  //objClienteEndereco : TClienteEndereco;
  objCidade : TCidade;
begin
  vUltimoValido := 0;

  qryCliente := TFDQuery.Create(nil);
  qryCliente.Connection := DMDECOR.conDECOR;
  qryCliente.Transaction := DMDECOR.fdtrnsImportacao;

  dtsCliente := TDataSource.Create(nil);
  dtsCliente.DataSet := qryCliente;

  objCliente := TCliente.Create;
  objCliente.CliCidade := TCidade.Create;
  //objClienteEndereco := TClienteEndereco.Create;

  with qryCliente do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                                                                                              ');
    SQL.Add('    pessoa.codigo_pessoa,                                                                                           ');
    SQL.Add('    pessoa.razaosocial_pessoa,                                                                                      ');
    SQL.Add('    pessoa.nomefantasia_pessoa,                                                                                     ');
    SQL.Add('    pessoa.tipo_pessoa,                                                                                             ');
    SQL.Add('    pessoa_email.email_pessoa_email,                                                                                ');
    SQL.Add('    pessoa_endereco.endereco_pessoa_end,                                                                            ');
    SQL.Add('    pessoa_endereco.numero_pessoa_end,                                                                              ');
    SQL.Add('    pessoa_endereco.complemento_pessoa_end,                                                                         ');
    SQL.Add('    pessoa_endereco.bairro_pessoa_end,                                                                              ');
    SQL.Add('    pessoa_endereco.cep_pessoa_end,                                                                                 ');
    SQL.Add('    pessoa_telefone.telefone_pessoa_tel,                                                                            ');
    SQL.Add('    pessoa_cliente.observacaovenda_pessoa_cli,                                                                      ');
    SQL.Add('    pessoa_fisica.cpf_pessoa_fis,                                                                                   ');
    SQL.Add('    pessoa_fisica.identidade_pessoa_fis,                                                                            ');
    SQL.Add('    pessoa_fisica.nomepai_pessoa_fis,                                                                               ');
    SQL.Add('    pessoa_fisica.nomemae_pessoa_fis,                                                                               ');
    SQL.Add('    pessoa_juridica.cnpjcei_pessoa_jur,                                                                             ');
    SQL.Add('    pessoa_juridica.inscricao_pessoa_jur,                                                                           ');
    SQL.Add('    cidade.descricao_cidade                                                                                         ');
    SQL.Add('from pessoa                                                                                                         ');
    SQL.Add('   left outer join pessoa_email on (pessoa.codigo_pessoa = pessoa_email.pessoa_pessoa_email)                        ');
    SQL.Add('   left outer join pessoa_endereco on (pessoa.codigo_pessoa = pessoa_endereco.pessoa_pessoa_end)                    ');
    SQL.Add('   left outer join pessoa_telefone on (pessoa_endereco.autoinc_pessoa_end = pessoa_telefone.endereco_pessoa_tel)    ');
    SQL.Add('   left outer join cidade on (pessoa_endereco.cidade_pessoa_end = cidade.codigo_cidade)                             ');
    SQL.Add('   left outer join pessoa_cliente on (pessoa.codigo_pessoa = pessoa_cliente.pessoa_pessoa_cli)                      ');
    SQL.Add('   left outer join pessoa_fisica on (pessoa.codigo_pessoa = pessoa_fisica.pessoa_pessoa_fis)                        ');
    SQL.Add('   left outer join pessoa_juridica on (pessoa.codigo_pessoa = pessoa_juridica.pessoa_pessoa_jur)                    ');
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    dbgridMultiCamadas.DataSource := nil;
    dbgridMultiCamadas.Columns.Clear;
    qryCliente.DisableControls;
    dbgridMultiCamadas.DataSource := dtsCliente;
    qryCliente.EnableControls;
  end;

  qryCliente.First;

  while not qryCliente.Eof do
  begin
    //Carregar o objeto
    with objCliente do
    begin
      if (qryCliente.FieldByName('codigo_pessoa').AsInteger > vUltimoValido) then
      begin
        vUltimoValido := qryCliente.FieldByName('codigo_pessoa').AsInteger;

        CliId := qryCliente.FieldByName('codigo_pessoa').AsInteger;

        if (qryCliente.FieldByName('tipo_pessoa').AsString = 'F') then
        begin
          CliTipoPessoa := 'F';
          CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('cpf_pessoa_fis').AsString), 0, 14);
          CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('identidade_pessoa_fis').AsString), 0, 18);
        end
        else
        if (qryCliente.FieldByName('tipo_pessoa').AsString = 'J') then
        begin
          CliTipoPessoa := 'J';
          CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('cnpjcei_pessoa_jur').AsString), 0, 14);
          CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('inscricao_pessoa_jur').AsString), 0, 18);
        end;

        CliRSocialNome     := Trim(Copy(qryCliente.FieldByName('razaosocial_pessoa').AsString, 0, 100));
        CliFantasiaApelido := Trim(Copy(qryCliente.FieldByName('nomefantasia_pessoa').AsString, 0, 100));
        CliEndereco        := Trim(Copy(qryCliente.FieldByName('endereco_pessoa_end').AsString, 0, 100));
        CliNumero          := Trim(Copy(qryCliente.FieldByName('numero_pessoa_end').AsString, 0, 10));
        CliComplemento     := Trim(Copy(qryCliente.FieldByName('complemento_pessoa_end').AsString, 0, 20));
        CliCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('cep_pessoa_end').AsString), 0, 10));
        CliBairro          := Trim(Copy(qryCliente.FieldByName('bairro_pessoa_end').AsString, 0, 50));

        {Para obter o código correto da cidade}
        if (RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('descricao_cidade').AsString)) < 1 then
        begin
          CliObservacao := 'CIDADE: ' + Copy(qryCliente.FieldByName('descricao_cidade').AsString, 0, 100) + #13 + ' ' +
                           'OBSERVACOES: ' + Trim(Copy(qryCliente.FieldByName('observacaovenda_pessoa_cli').AsString, 0, 500));
        end
        else
        begin
          objCliente.CliCidade.CidId := RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('descricao_cidade').AsString);
          CliObservacao := 'OBSERVACOES: ' + Trim(Copy(qryCliente.FieldByName('observacaovenda_pessoa_cli').AsString, 0, 500));
        end;

        CliLimiteCredito := 0;
        CliTelefone      := Trim(qryCliente.FieldByName('telefone_pessoa_tel').AsString);
        CliFax           := Trim(qryCliente.FieldByName('telefone_pessoa_tel').AsString);
        CliEmail         := Trim(Copy(qryCliente.FieldByName('email_pessoa_email').AsString, 0, 50));

        //CliMsgAlerta     := Trim(Copy(qryCliente.FieldByName('outrasinf_cli').AsString, 0, 2000));

//        if (qryCliente.FieldByName('ATUALIZACAO_CADASTRO_CLI').AsDateTime > 0) then
//          CliDtCadastro := qryCliente.FieldByName('ATUALIZACAO_CADASTRO_CLI').AsDateTime
//        else
          CliDtCadastro := getNow;

        CliStatus := 'A';

  //      if (qryCliente.FieldByName('grupo').AsInteger <> 0) or not (qryCliente.FieldByName('grupo').IsNull) then
  //        CliGrupo       := qryCliente.FieldByName('grupo').AsInteger;
      end;

      {Incluir o Cliente}
      if (UClassImportacaoCliente.IncluirCliente(objCliente) = True) then
      begin
        qryCliente.Next;
      end
      else
      begin
        ShowMessage('Erro ao incluir Cliente na base de dados.');
        Exit;
      end;
    end;
  end;
  // Atualizar Sequencial
  UClassImportacaoDados.AtualizaSequencial(DMDECOR.fdqryEmpresa.FieldByName('EMP_ID').AsInteger, objCliente.CliId, 'TB_CLIENTE');
  // Destruir Objetos
  FreeAndNil(objCliente);
  FreeAndNil(objCidade);
  Mensagem(qryCliente.RecordCount, 'CLIENTES');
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


end.
