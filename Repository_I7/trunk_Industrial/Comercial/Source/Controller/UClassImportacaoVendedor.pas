unit UClassImportacaoVendedor;

interface

  uses System.SysUtils, Vcl.Dialogs, Vcl.Forms, firedac.comp.client, Data.DB, System.StrUtils, UClassVendedor;

  function IncluirVendedor(objVendedor : TVendedor) : boolean;

implementation

  uses UDMBase, UClassGlobal;

function IncluirVendedor(objVendedor : TVendedor) : boolean;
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
        SQL.Add('update or insert into TB_VENDEDOR (VDR_EMPRESA, VDR_ID, VDR_TIPO_PESSOA, VDR_RSOCIAL_NOME, VDR_FANTASIA_APELIDO,            ');
        SQL.Add('                                   VDR_CNPJ_CPF, VDR_IE_RG, VDR_ENDERECO, VDR_COMPLEMENTO, VDR_NUMERO, VDR_BAIRRO,          ');
        SQL.Add('                                   VDR_CIDADE, VDR_CEP, VDR_TELEFONE, VDR_FAX, VDR_CELULAR, VDR_EMAIL, VDR_CONTATO,         ');
        SQL.Add('                                   VDR_OBSERVACAO, VDR_DT_CADASTRO, VDR_DT_NASCIMENTO, VDR_STATUS, VDR_COMISSAO,            ');
        SQL.Add('                                   VDR_SUPERVISOR, VDR_SENHA, VDR_LOGIN)                                                    ');
        SQL.Add('values (:VDR_EMPRESA, :VDR_ID, :VDR_TIPO_PESSOA, :VDR_RSOCIAL_NOME, :VDR_FANTASIA_APELIDO, :VDR_CNPJ_CPF, :VDR_IE_RG,       ');
        SQL.Add('        :VDR_ENDERECO, :VDR_COMPLEMENTO, :VDR_NUMERO, :VDR_BAIRRO, :VDR_CIDADE, :VDR_CEP, :VDR_TELEFONE, :VDR_FAX,          ');
        SQL.Add('        :VDR_CELULAR, :VDR_EMAIL, :VDR_CONTATO, :VDR_OBSERVACAO, :VDR_DT_CADASTRO, :VDR_DT_NASCIMENTO, :VDR_STATUS,         ');
        SQL.Add('        :VDR_COMISSAO, :VDR_SUPERVISOR, :VDR_SENHA, :VDR_LOGIN)                                                             ');
        SQL.Add('matching (VDR_EMPRESA, VDR_ID)                                                                                              ');
        ParamByName('VDR_EMPRESA').AsInteger         := UClassGlobal.TGlobal.GetInstance.EmpId;
        ParamByName('VDR_ID').AsInteger              := objVendedor.VdrId;
        ParamByName('VDR_TIPO_PESSOA').AsString      := objVendedor.VdrTipoPessoa;
        ParamByName('VDR_RSOCIAL_NOME').AsString     := objVendedor.VdrRSocialNome;
        ParamByName('VDR_FANTASIA_APELIDO').AsString := objVendedor.VdrApelido;
        ParamByName('VDR_CNPJ_CPF').AsString         := objVendedor.VdrCnpjCpf;
        ParamByName('VDR_IE_RG').AsString            := objVendedor.VdrIERG;
        ParamByName('VDR_ENDERECO').AsString         := objVendedor.VdrEndereco;
        ParamByName('VDR_COMPLEMENTO').AsString      := objVendedor.VdrComplemento;
        ParamByName('VDR_NUMERO').AsString           := objVendedor.VdrNumero;
        ParamByName('VDR_BAIRRO').AsString           := objVendedor.VdrBairro;

        if (objVendedor.VdrCidade > 0) then
          ParamByName('VDR_CIDADE').AsInteger        := objVendedor.VdrCidade
        else
          ParamByName('VDR_CIDADE').IsNull;

        ParamByName('VDR_CEP').AsString              := objVendedor.VdrCep;
        ParamByName('VDR_TELEFONE').AsString         := objVendedor.VdrTelefone;
        ParamByName('VDR_FAX').AsString              := objVendedor.VdrFax;
        ParamByName('VDR_CELULAR').AsString          := objVendedor.VdrCelular;
        ParamByName('VDR_EMAIL').AsString            := objVendedor.VdrEmail;
        ParamByName('VDR_CONTATO').AsString          := objVendedor.VdrContato;
        ParamByName('VDR_OBSERVACAO').AsString       := objVendedor.VdrObservacao;
        ParamByName('VDR_DT_CADASTRO').AsDateTime    := objVendedor.VdrDataCadastro;
        ParamByName('VDR_DT_NASCIMENTO').AsDateTime  := objVendedor.VdrDataNascimento;
        ParamByName('VDR_STATUS').AsString           := objVendedor.VdrStatus;
        ParamByName('VDR_COMISSAO').AsCurrency       := objVendedor.VdrComissao;
        ParamByName('VDR_SUPERVISOR').AsString       := objVendedor.VdrSupervisor;
        ParamByName('VDR_SENHA').AsString            := objVendedor.VdrSenha;
        ParamByName('VDR_LOGIN').AsString            := objVendedor.VdrLogin;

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
