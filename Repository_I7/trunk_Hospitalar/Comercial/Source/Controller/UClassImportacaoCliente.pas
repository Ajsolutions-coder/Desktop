unit UClassImportacaoCliente;

interface

  uses System.SysUtils, Vcl.Dialogs, Vcl.Forms, firedac.comp.client, Data.DB, System.StrUtils, UClassCliente;

  function IncluirCliente(objCliente : TCliente) : boolean;

implementation

  uses UDMBase, UClassGlobal;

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

        if (objCliente.CliCidade.CidId > 0) then
          ParamByName('cli_cidade').AsInteger              := objCliente.CliCidade.CidId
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

end.
