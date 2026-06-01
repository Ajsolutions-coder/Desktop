unit UClassImportacaoFornecedor;

interface

  uses System.SysUtils, Vcl.Dialogs, Vcl.Forms, firedac.comp.client, Data.DB, System.StrUtils,
  UClassFornecedor, UClassPagamento;

  function IncluirFornecedor(objFornecedor : TFornecedor) : boolean;
  function IncluirContasPagar(objPagamento : TPagamento) : boolean;

implementation

uses UDMBase, UDMImportacaoGDOR, UClassGlobal;

function IncluirFornecedor(objFornecedor : TFornecedor) : boolean;
var
  Query : TFDQuery;
begin
  Result := False;

  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBase.fdtrnsBase;

  try
    try
      with Query do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_FORNECEDOR (FOR_EMPRESA, FOR_ID, FOR_TIPO_PESSOA, FOR_RSOCIAL_NOME, FOR_FANTASIA_APELIDO,                    ');
        SQL.Add('                                 FOR_CNPJ_CPF, FOR_IE_RG, FOR_ENDERECO, FOR_NUMERO, FOR_BAIRRO,                                       ');
        SQL.Add('                                 FOR_CIDADE, FOR_CEP, FOR_TELEFONE, FOR_FAX, FOR_CELULAR, FOR_EMAIL, FOR_CONTATO,                     ');
        SQL.Add('                                 FOR_OBSERVACAO, FOR_DT_CADASTRO, FOR_STATUS, FOR_COMPLEMENTO, FOR_DT_NASCIMENTO)                     ');
        SQL.Add('values (:FOR_EMPRESA, :FOR_ID, :FOR_TIPO_PESSOA, :FOR_RSOCIAL_NOME, :FOR_FANTASIA_APELIDO, :FOR_CNPJ_CPF, :FOR_IE_RG,                 ');
        SQL.Add('        :FOR_ENDERECO, :FOR_NUMERO, :FOR_BAIRRO, :FOR_CIDADE, :FOR_CEP, :FOR_TELEFONE, :FOR_FAX,                                      ');
        SQL.Add('        :FOR_CELULAR, :FOR_EMAIL, :FOR_CONTATO, :FOR_OBSERVACAO, :FOR_DT_CADASTRO, :FOR_STATUS, :FOR_COMPLEMENTO, :FOR_DT_NASCIMENTO) ');
        SQL.Add('matching (FOR_EMPRESA, FOR_ID)'                                                                                                        );

        ParamByName('FOR_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
        ParamByName('FOR_ID').AsInteger              := objFornecedor.ForId;
        ParamByName('FOR_TIPO_PESSOA').AsString      := objFornecedor.ForTipoPessoa;
        ParamByName('FOR_RSOCIAL_NOME').AsString     := objFornecedor.ForRSocialNome;
        ParamByName('FOR_FANTASIA_APELIDO').AsString := objFornecedor.ForFantasiaApelido;
        ParamByName('FOR_CNPJ_CPF').AsString         := objFornecedor.ForCnpjCpf;
        ParamByName('FOR_IE_RG').AsString            := objFornecedor.ForIeRg;
        ParamByName('FOR_ENDERECO').AsString         := objFornecedor.ForEndereco;
        ParamByName('FOR_NUMERO').AsString           := objFornecedor.ForNumero;
        ParamByName('FOR_BAIRRO').AsString           := objFornecedor.ForBairro;
        ParamByName('FOR_CEP').AsString              := objFornecedor.ForCep;
        ParamByName('FOR_TELEFONE').AsString         := objFornecedor.ForTelefone;
        ParamByName('FOR_FAX').AsString              := objFornecedor.ForFax;
        ParamByName('FOR_CELULAR').AsString          := objFornecedor.ForCelular;

        if (objFornecedor.ForCidade.CidId > 0) then
          ParamByName('FOR_CIDADE').AsInteger        := objFornecedor.ForCidade.CidId
        else
          ParamByName('FOR_CIDADE').IsNull;

        ParamByName('FOR_EMAIL').AsString            := objFornecedor.ForEmail;
        ParamByName('FOR_CONTATO').AsString          := objFornecedor.ForContato;
        ParamByName('FOR_OBSERVACAO').AsString       := objFornecedor.ForObservacao;
        ParamByName('FOR_DT_CADASTRO').AsDateTime    := objFornecedor.ForDtCadastro;
        ParamByName('FOR_STATUS').AsString           := objFornecedor.ForStatus;
        ParamByName('FOR_COMPLEMENTO').AsString      := objFornecedor.ForComplemento;
        ParamByName('FOR_DT_NASCIMENTO').AsDateTime  := objFornecedor.ForDtNascimento;

        ExecSQL;
      end;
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
  finally
    FreeAndNil(Query);
  end;
end;

function IncluirContasPagar(objPagamento : TPagamento) : boolean;
begin
  Result := False;

  try
    UClassPagamento.IncluirPagamento(objPagamento, DMbase.fdtrnsBase);
  except
    on E : Exception do
    begin
      Result := False;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      Exit;
    end;
  end;

  if DMBase.fdtrnsBase.Active then
    dmbase.fdtrnsBase.CommitRetaining;

  Result := True;
end;
end.
