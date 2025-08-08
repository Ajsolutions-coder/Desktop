unit UClassSincronizaServidor;

interface

  uses FireDAC.Phys, FireDAC.Comp.UI, FireDAC.Phys.FB, FireDAC.Comp.Client, FireDAC.Stan.Intf,
       FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf,
       FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.VCLUI.Wait,
       FireDAC.Phys.IBBase, Vcl.Dialogs, IniFiles, System.SysUtils, System.UITypes, Vcl.Forms;

  {Importação de tabelas para base local.}
  function ImportaClienteGrupo() : Boolean;
  function ImportaCliente() : Boolean;
  function ImportaMarca() : Boolean;
  function ImportaGrupo() : Boolean;
  function ImportaSubGrupo() : Boolean;
  function ImportaProduto() : Boolean;
  function ImportaProdutoTributo() : Boolean;
  function ImportaProdutoUnidade() : Boolean;
  function ImportaECF() : Boolean;
  function ImportaECFAliquota() : Boolean;
  function ImportaECFFormaPagamento() : Boolean;
  function ImportaECFPermissoes() : Boolean;
  function ImportaECFSoftHouse() : Boolean;
  function ImportaECFUnidadeFracionado() : Boolean;
  function AtualizarTabelasBaseLocal : Boolean;

  {Conexões}
  function ConectarBaseLocal() : Boolean;
  function TestarConexaoServidor() : Boolean;


implementation

uses UDMBase, UClassGlobal, UDMCupomFiscal;

function ImportaClienteGrupo() : Boolean;
var
  qryServidor, qryEstacao : TFDQuery;

begin
  qryServidor := TFDQuery.Create(nil);
  qryServidor.Connection := DMBase.fdconBase;
  qryServidor.Transaction := dmbase.fdtrnsBase;

//  qryEstacao := TFDQuery.Create(nil);
//  qryEstacao.Connection := DMBase.fdconBaseLocal;
//  qryEstacao.Transaction := DMBase.fdtrnsBaseLocal;

  {Seleção dos campos de Clientes Grupo a serem importados para a base local.}
  with qryServidor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                      ');
    SQL.Add('    tb_cliente_grupo.clig_empresa,          ');
    SQL.Add('    tb_cliente_grupo.clig_id,               ');
    SQL.Add('    tb_cliente_grupo.clig_descricao         ');
    SQL.Add('from tb_cliente_grupo                       ');
    SQL.Add('where                                       ');
    SQL.Add('   (                                        ');
    SQL.Add('       (tb_cliente_grupo.clig_empresa = :clig_empresa) ');
    SQL.Add('    )                                                  ');
    ParamByName('clig_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    Open();
  end;

  if (qryServidor.RecordCount > 0) then
  begin
    qryServidor.First;

    while not qryServidor.Eof do
    begin
      with qryEstacao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_CLIENTE_GRUPO (CLIG_EMPRESA, CLIG_ID, CLIG_DESCRICAO) ');
        SQL.Add('values (:CLIG_EMPRESA, :CLIG_ID, :CLIG_DESCRICAO)                              ');
        SQL.Add('matching (CLIG_EMPRESA, CLIG_ID)                                               ');
        ParamByName('CLIG_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
        ParamByName('CLIG_ID').AsInteger       := qryServidor.FieldByName('CLIG_ID').AsInteger;
        ParamByName('CLIG_DESCRICAO').AsString := qryServidor.FieldByName('CLIG_DESCRICAO').AsString;
        ExecSQL;
      end;
      qryServidor.Next;
    end;
//    if (DMBase.fdtrnsBaseLocal.Active) then
//      DMBase.fdtrnsBaseLocal.CommitRetaining;
  end;
end;

function ImportaMarca() : Boolean;
var
  qryServidor, qryEstacao : TFDQuery;

begin
  qryServidor := TFDQuery.Create(nil);
  qryServidor.Connection := DMBase.fdconBase;
  qryServidor.Transaction := dmbase.fdtrnsBase;

  qryEstacao := TFDQuery.Create(nil);
  qryEstacao.Connection := DMBase.fdconBaseLocal;
  qryEstacao.Transaction := DMBase.fdtrnsBaseLocal;

  {Seleção dos campos Marcas a serem importados para a base local.}
  with qryServidor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                   ');
    SQL.Add('    tb_prod_marca.pmar_empresa,          ');
    SQL.Add('    tb_prod_marca.pmar_id,               ');
    SQL.Add('    tb_prod_marca.pmar_descricao         ');
    SQL.Add('from tb_prod_marca                       ');
    SQL.Add('where                                    ');
    SQL.Add('   (                                     ');
    SQL.Add('       (tb_prod_marca.pmar_empresa = :pmar_empresa) ');
    SQL.Add('    )                                                  ');
    ParamByName('pmar_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    Open();
  end;

  if (qryServidor.RecordCount > 0) then
  begin
    qryServidor.First;

    while not qryServidor.Eof do
    begin
      with qryEstacao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_PROD_MARCA (PMAR_EMPRESA, PMAR_ID, PMAR_DESCRICAO) ');
        SQL.Add('values (:PMAR_EMPRESA, :PMAR_ID, :PMAR_DESCRICAO)                           ');
        SQL.Add('matching (PMAR_EMPRESA, PMAR_ID)                                            ');
        ParamByName('PMAR_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
        ParamByName('PMAR_ID').AsInteger       := qryServidor.FieldByName('PMAR_ID').AsInteger;
        ParamByName('PMAR_DESCRICAO').AsString := qryServidor.FieldByName('PMAR_DESCRICAO').AsString;
        ExecSQL;
      end;
      qryServidor.Next;
    end;
    if (DMBase.fdtrnsBaseLocal.Active) then
      DMBase.fdtrnsBaseLocal.CommitRetaining;
  end;
end;

function ImportaGrupo() : Boolean;
var
  qryServidor, qryEstacao : TFDQuery;

begin
  qryServidor := TFDQuery.Create(nil);
  qryServidor.Connection := DMBase.fdconBase;
  qryServidor.Transaction := dmbase.fdtrnsBase;

  qryEstacao := TFDQuery.Create(nil);
  qryEstacao.Connection := DMBase.fdconBaseLocal;
  qryEstacao.Transaction := DMBase.fdtrnsBaseLocal;

  {Seleção dos campos Grupos a serem importados para a base local.}
  with qryServidor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                   ');
    SQL.Add('    tb_prod_grupo.pgru_empresa,          ');
    SQL.Add('    tb_prod_grupo.pgru_id,               ');
    SQL.Add('    tb_prod_grupo.pgru_descricao         ');
    SQL.Add('from tb_prod_grupo                       ');
    SQL.Add('where                                    ');
    SQL.Add('   (                                     ');
    SQL.Add('       (tb_prod_grupo.pgru_empresa = :pgru_empresa) ');
    SQL.Add('    )                                               ');
    ParamByName('pgru_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    Open();
  end;

  if (qryServidor.RecordCount > 0) then
  begin
    qryServidor.First;

    while not qryServidor.Eof do
    begin
      with qryEstacao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_PROD_GRUPO (PGRU_EMPRESA, PGRU_ID, PGRU_DESCRICAO) ');
        SQL.Add('values (:PGRU_EMPRESA, :PGRU_ID, :PGRU_DESCRICAO)                           ');
        SQL.Add('matching (PGRU_EMPRESA, PGRU_ID)                                            ');
        ParamByName('PGRU_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
        ParamByName('PGRU_ID').AsInteger       := qryServidor.FieldByName('PGRU_ID').AsInteger;
        ParamByName('PGRU_DESCRICAO').AsString := qryServidor.FieldByName('PGRU_DESCRICAO').AsString;
        ExecSQL;
      end;
      qryServidor.Next;
    end;
    if (DMBase.fdtrnsBaseLocal.Active) then
      DMBase.fdtrnsBaseLocal.CommitRetaining;
  end;
end;

function ImportaSubGrupo() : Boolean;
var
  qryServidor, qryEstacao : TFDQuery;

begin
  qryServidor := TFDQuery.Create(nil);
  qryServidor.Connection := DMBase.fdconBase;
  qryServidor.Transaction := dmbase.fdtrnsBase;

  qryEstacao := TFDQuery.Create(nil);
  qryEstacao.Connection := DMBase.fdconBaseLocal;
  qryEstacao.Transaction := DMBase.fdtrnsBaseLocal;

  {Seleção dos campos de Sub Grupos a serem importados para a base local.}
  with qryServidor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                      ');
    SQL.Add('    tb_prod_sub_grupo.psgr_empresa,         ');
    SQL.Add('    tb_prod_sub_grupo.psgr_id,              ');
    SQL.Add('    tb_prod_sub_grupo.psgr_descricao,       ');
    SQL.Add('    tb_prod_sub_grupo.psgr_grupo            ');
    SQL.Add('from tb_prod_sub_grupo                      ');
    SQL.Add('where                                       ');
    SQL.Add('   (                                        ');
    SQL.Add('       (tb_prod_sub_grupo.psgr_empresa = :psgr_empresa) ');
    SQL.Add('    )                                                   ');
    ParamByName('psgr_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    Open();
  end;

  if (qryServidor.RecordCount > 0) then
  begin
    qryServidor.First;

    while not qryServidor.Eof do
    begin
      with qryEstacao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_PROD_SUB_GRUPO (PSGR_EMPRESA, PSGR_ID, PSGR_DESCRICAO, PSGR_GRUPO) ');
        SQL.Add('values (:PSGR_EMPRESA, :PSGR_ID, :PSGR_DESCRICAO, :PSGR_GRUPO)                              ');
        SQL.Add('matching (PSGR_EMPRESA, PSGR_ID)                                                            ');
        ParamByName('PSGR_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
        ParamByName('PSGR_ID').AsInteger       := qryServidor.FieldByName('PSGR_ID').AsInteger;
        ParamByName('PSGR_DESCRICAO').AsString := qryServidor.FieldByName('PSGR_DESCRICAO').AsString;
        ParamByName('PSGR_GRUPO').AsInteger       := qryServidor.FieldByName('PSGR_GRUPO').AsInteger;
        ExecSQL;
      end;
      qryServidor.Next;
    end;
    if (DMBase.fdtrnsBaseLocal.Active) then
      DMBase.fdtrnsBaseLocal.CommitRetaining;
  end;
end;


function ImportaCliente() : Boolean;
var
  qryServidor, qryEstacao : TFDQuery;

begin
  qryServidor := TFDQuery.Create(nil);
  qryServidor.Connection := DMBase.fdconBase;
  qryServidor.Transaction := dmbase.fdtrnsBase;

  qryEstacao := TFDQuery.Create(nil);
  qryEstacao.Connection := DMBase.fdconBaseLocal;
  qryEstacao.Transaction := DMBase.fdtrnsBaseLocal;

  {Seleção dos campos de Clientes a serem importados para a base local.}
  with qryServidor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                      ');
    SQL.Add('    tb_cliente.cli_empresa,                 ');
    SQL.Add('    tb_cliente.cli_id,                      ');
    SQL.Add('    tb_cliente.cli_tipo_pessoa,             ');
    SQL.Add('    tb_cliente.cli_rsocial_nome,            ');
    SQL.Add('    tb_cliente.cli_fantasia_apelido,        ');
    SQL.Add('    tb_cliente.cli_cnpj_cpf,                ');
    SQL.Add('    tb_cliente.cli_ie_rg,                   ');
    SQL.Add('    tb_cliente.cli_endereco,                ');
    SQL.Add('    tb_cliente.cli_complemento,             ');
    SQL.Add('    tb_cliente.cli_numero,                  ');
    SQL.Add('    tb_cliente.cli_bairro,                  ');
    SQL.Add('    tb_cliente.cli_cidade,                  ');
    SQL.Add('    tb_cliente.cli_cep,                     ');
    SQL.Add('    tb_cliente.cli_telefone,                ');
    SQL.Add('    tb_cliente.cli_fax,                     ');
    SQL.Add('    tb_cliente.cli_celular,                 ');
    SQL.Add('    tb_cliente.cli_email,                   ');
    SQL.Add('    tb_cliente.cli_contato,                 ');
    SQL.Add('    tb_cliente.cli_observacao,              ');
    SQL.Add('    tb_cliente.cli_dt_cadastro,             ');
    SQL.Add('    tb_cliente.cli_dt_nascimento,           ');
    SQL.Add('    tb_cliente.cli_status,                  ');
    SQL.Add('    tb_cliente.cli_limite_credito,          ');
    SQL.Add('    tb_cliente.cli_nacionalidade,           ');
    SQL.Add('    tb_cliente.cli_estado_civil,            ');
    SQL.Add('    tb_cliente.cli_profissao,               ');
    SQL.Add('    tb_cliente.cli_editado,                 ');
    SQL.Add('    tb_cliente.cli_prazo,                   ');
    SQL.Add('    tb_cliente.cli_saldo,                   ');
    SQL.Add('    tb_cliente.cli_comprador_autorizado_1,  ');
    SQL.Add('    tb_cliente.cli_comprador_autorizado_2,  ');
    SQL.Add('    tb_cliente.cli_tel_comp_autorizado_1,   ');
    SQL.Add('    tb_cliente.cli_tel_comp_autorizado_2,   ');
    SQL.Add('    tb_cliente.cli_esp_percentual_desconto, ');
    SQL.Add('    tb_cliente.cli_especial,                ');
    SQL.Add('    tb_cliente.cli_forma_pgto,              ');
    SQL.Add('    tb_cliente.cli_ajuste,                  ');
    SQL.Add('    tb_cliente.cli_vendedor,                ');
    SQL.Add('    tb_cliente.cli_bloqueado,               ');
    SQL.Add('    tb_cliente.cli_ajustar,                 ');
    SQL.Add('    tb_cliente.cli_regime,                  ');
    SQL.Add('    tb_cliente.cli_forma_pagto_tablet,      ');
    SQL.Add('    tb_cliente.cli_alterar_forma_pagto,     ');
    SQL.Add('    tb_cliente.cli_tabela_preco,            ');
    SQL.Add('    tb_cliente.cli_grupo                    ');
    SQL.Add('from tb_cliente                             ');
    SQL.Add('where                                       ');
    SQL.Add('   (                                        ');
    SQL.Add('       (tb_cliente.cli_empresa = :cli_empresa) ');
    SQL.Add('    )                                          ');
    ParamByName('cli_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    Open();
  end;

  if (qryServidor.RecordCount > 0) then
  begin
    qryServidor.First;

    while not qryServidor.Eof do
    begin
      with qryEstacao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_CLIENTE (CLI_EMPRESA, CLI_ID, CLI_TIPO_PESSOA, CLI_RSOCIAL_NOME, CLI_FANTASIA_APELIDO,          ');
        SQL.Add('                                  CLI_CNPJ_CPF, CLI_IE_RG, CLI_ENDERECO, CLI_COMPLEMENTO, CLI_NUMERO, CLI_BAIRRO,        ');
        SQL.Add('                                  CLI_CIDADE, CLI_CEP, CLI_TELEFONE, CLI_FAX, CLI_CELULAR, CLI_EMAIL, CLI_CONTATO,       ');
        SQL.Add('                                  CLI_OBSERVACAO, CLI_DT_CADASTRO, CLI_DT_NASCIMENTO, CLI_STATUS, CLI_LIMITE_CREDITO,    ');
        SQL.Add('                                  CLI_NACIONALIDADE, CLI_ESTADO_CIVIL, CLI_PROFISSAO, CLI_EDITADO, CLI_PRAZO, CLI_SALDO, ');
        SQL.Add('                                  CLI_COMPRADOR_AUTORIZADO_1, CLI_COMPRADOR_AUTORIZADO_2, CLI_TEL_COMP_AUTORIZADO_1,     ');
        SQL.Add('                                  CLI_TEL_COMP_AUTORIZADO_2, CLI_ESP_PERCENTUAL_DESCONTO, CLI_ESPECIAL, CLI_FORMA_PGTO,  ');
        SQL.Add('                                  CLI_AJUSTE, CLI_VENDEDOR, CLI_BLOQUEADO, CLI_AJUSTAR, CLI_REGIME,                      ');
        SQL.Add('                                  CLI_FORMA_PAGTO_TABLET, CLI_ALTERAR_FORMA_PAGTO, CLI_TABELA_PRECO, CLI_GRUPO)          ');
        SQL.Add('values (:CLI_EMPRESA, :CLI_ID, :CLI_TIPO_PESSOA, :CLI_RSOCIAL_NOME, :CLI_FANTASIA_APELIDO, :CLI_CNPJ_CPF, :CLI_IE_RG,    ');
        SQL.Add('        :CLI_ENDERECO, :CLI_COMPLEMENTO, :CLI_NUMERO, :CLI_BAIRRO, :CLI_CIDADE, :CLI_CEP, :CLI_TELEFONE, :CLI_FAX,       ');
        SQL.Add('        :CLI_CELULAR, :CLI_EMAIL, :CLI_CONTATO, :CLI_OBSERVACAO, :CLI_DT_CADASTRO, :CLI_DT_NASCIMENTO, :CLI_STATUS,      ');
        SQL.Add('        :CLI_LIMITE_CREDITO, :CLI_NACIONALIDADE, :CLI_ESTADO_CIVIL, :CLI_PROFISSAO, :CLI_EDITADO, :CLI_PRAZO,            ');
        SQL.Add('        :CLI_SALDO, :CLI_COMPRADOR_AUTORIZADO_1, :CLI_COMPRADOR_AUTORIZADO_2, :CLI_TEL_COMP_AUTORIZADO_1,                ');
        SQL.Add('        :CLI_TEL_COMP_AUTORIZADO_2, :CLI_ESP_PERCENTUAL_DESCONTO, :CLI_ESPECIAL, :CLI_FORMA_PGTO, :CLI_AJUSTE,           ');
        SQL.Add('        :CLI_VENDEDOR, :CLI_BLOQUEADO, :CLI_AJUSTAR, :CLI_REGIME, :CLI_FORMA_PAGTO_TABLET, :CLI_ALTERAR_FORMA_PAGTO,     ');
        SQL.Add('        :CLI_TABELA_PRECO, :CLI_GRUPO)                                                                                   ');
        SQL.Add('matching (CLI_EMPRESA, CLI_ID)                                                                                           ');

        ParamByName('CLI_EMPRESA').AsInteger                  := TGlobal.GetInstance.EmpId;
        ParamByName('CLI_ID').AsInteger                       := qryServidor.FieldByName('CLI_ID').AsInteger;
        ParamByName('CLI_TIPO_PESSOA').AsString               := qryServidor.FieldByName('CLI_TIPO_PESSOA').AsString;
        ParamByName('CLI_RSOCIAL_NOME').AsString              := qryServidor.FieldByName('CLI_RSOCIAL_NOME').AsString;
        ParamByName('CLI_FANTASIA_APELIDO').AsString          := qryServidor.FieldByName('CLI_FANTASIA_APELIDO').AsString;
        ParamByName('CLI_CNPJ_CPF').AsString                  := qryServidor.FieldByName('CLI_CNPJ_CPF').AsString;
        ParamByName('CLI_IE_RG').AsString                     := qryServidor.FieldByName('CLI_IE_RG').AsString;
        ParamByName('CLI_ENDERECO').AsString                  := qryServidor.FieldByName('CLI_ENDERECO').AsString;
        ParamByName('CLI_COMPLEMENTO').AsString               := qryServidor.FieldByName('CLI_COMPLEMENTO').AsString;
        ParamByName('CLI_NUMERO').AsString                    := qryServidor.FieldByName('CLI_NUMERO').AsString;
        ParamByName('CLI_BAIRRO').AsString                    := qryServidor.FieldByName('CLI_BAIRRO').AsString;

        if (qryServidor.FieldByName('CLI_CIDADE').AsInteger > 0) then
          ParamByName('CLI_CIDADE').AsInteger                   := qryServidor.FieldByName('CLI_CIDADE').AsInteger
        else
          ParamByName('CLI_CIDADE').IsNull;

        ParamByName('CLI_CEP').AsString                       := qryServidor.FieldByName('CLI_CEP').AsString;
        ParamByName('CLI_TELEFONE').AsString                  := qryServidor.FieldByName('CLI_TELEFONE').AsString;
        ParamByName('CLI_FAX').AsString                       := qryServidor.FieldByName('CLI_FAX').AsString;
        ParamByName('CLI_CELULAR').AsString                   := qryServidor.FieldByName('CLI_CELULAR').AsString;
        ParamByName('CLI_EMAIL').AsString                     := qryServidor.FieldByName('CLI_EMAIL').AsString;
        ParamByName('CLI_CONTATO').AsString                   := qryServidor.FieldByName('CLI_CONTATO').AsString;
        ParamByName('CLI_OBSERVACAO').AsString                := qryServidor.FieldByName('CLI_OBSERVACAO').AsString;
        ParamByName('CLI_DT_CADASTRO').AsDate                 := qryServidor.FieldByName('CLI_DT_CADASTRO').AsDateTime;
        ParamByName('CLI_DT_NASCIMENTO').AsDate               := qryServidor.FieldByName('CLI_DT_NASCIMENTO').AsDateTime;
        ParamByName('CLI_STATUS').AsString                    := qryServidor.FieldByName('CLI_STATUS').AsString;
        ParamByName('CLI_LIMITE_CREDITO').AsCurrency          := qryServidor.FieldByName('CLI_LIMITE_CREDITO').AsCurrency;
        ParamByName('CLI_NACIONALIDADE').AsString             := qryServidor.FieldByName('CLI_NACIONALIDADE').AsString;
        ParamByName('CLI_ESTADO_CIVIL').AsString              := qryServidor.FieldByName('CLI_ESTADO_CIVIL').AsString;
        ParamByName('CLI_PROFISSAO').AsString                 := qryServidor.FieldByName('CLI_PROFISSAO').AsString;
        ParamByName('CLI_EDITADO').AsString                   := qryServidor.FieldByName('CLI_EDITADO').AsString;
        ParamByName('CLI_PRAZO').AsInteger                    := qryServidor.FieldByName('CLI_PRAZO').AsInteger;
        ParamByName('CLI_SALDO').AsCurrency                   := qryServidor.FieldByName('CLI_SALDO').AsCurrency;
        ParamByName('CLI_COMPRADOR_AUTORIZADO_1').AsString    := qryServidor.FieldByName('CLI_COMPRADOR_AUTORIZADO_1').AsString;
        ParamByName('CLI_COMPRADOR_AUTORIZADO_2').AsString    := qryServidor.FieldByName('CLI_COMPRADOR_AUTORIZADO_2').AsString;
        ParamByName('CLI_TEL_COMP_AUTORIZADO_1').AsString     := qryServidor.FieldByName('CLI_TEL_COMP_AUTORIZADO_1').AsString;
        ParamByName('CLI_TEL_COMP_AUTORIZADO_2').AsString     := qryServidor.FieldByName('CLI_TEL_COMP_AUTORIZADO_2').AsString;
        ParamByName('CLI_ESP_PERCENTUAL_DESCONTO').AsCurrency := qryServidor.FieldByName('CLI_ESP_PERCENTUAL_DESCONTO').AsCurrency;
        ParamByName('CLI_ESPECIAL').AsString                  := qryServidor.FieldByName('CLI_ESPECIAL').AsString;
        ParamByName('CLI_FORMA_PGTO').AsInteger               := qryServidor.FieldByName('CLI_FORMA_PGTO').AsInteger;
        ParamByName('CLI_AJUSTE').AsCurrency                  := qryServidor.FieldByName('CLI_AJUSTE').AsCurrency;
        ParamByName('CLI_VENDEDOR').AsInteger                 := qryServidor.FieldByName('CLI_VENDEDOR').AsInteger;
        ParamByName('CLI_BLOQUEADO').AsString                 := qryServidor.FieldByName('CLI_BLOQUEADO').AsString;
        ParamByName('CLI_AJUSTAR').AsString                   := qryServidor.FieldByName('CLI_AJUSTAR').AsString;
        ParamByName('CLI_REGIME').AsString                    := qryServidor.FieldByName('CLI_REGIME').AsString;
        ParamByName('CLI_FORMA_PAGTO_TABLET').AsInteger       := qryServidor.FieldByName('CLI_FORMA_PAGTO_TABLET').AsInteger;
        ParamByName('CLI_ALTERAR_FORMA_PAGTO').AsString       := qryServidor.FieldByName('CLI_ALTERAR_FORMA_PAGTO').AsString;
        ParamByName('CLI_TABELA_PRECO').AsCurrency            := qryServidor.FieldByName('CLI_TABELA_PRECO').AsCurrency;
        if (qryServidor.FieldByName('CLI_GRUPO').AsInteger > 0) then
          ParamByName('CLI_GRUPO').AsInteger                    := qryServidor.FieldByName('CLI_GRUPO').AsInteger
        else
          ParamByName('CLI_GRUPO').IsNull;

        ExecSQL;
      end;
      qryServidor.Next;
    end;
    if (DMBase.fdtrnsBaseLocal.Active) then
      DMBase.fdtrnsBaseLocal.CommitRetaining;
  end;
end;

function ImportaProduto() : Boolean;
var
  qryServidor, qryEstacao : TFDQuery;

begin
  qryServidor := TFDQuery.Create(nil);
  qryServidor.Connection := DMBase.fdconBase;
  qryServidor.Transaction := dmbase.fdtrnsBase;

  qryEstacao := TFDQuery.Create(nil);
  qryEstacao.Connection := DMBase.fdconBaseLocal;
  qryEstacao.Transaction := DMBase.fdtrnsBaseLocal;

  {Seleção dos campos de Produtos a serem importados para a base local.}
  with qryServidor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                      ');
    SQL.Add('    tb_produto.prd_empresa,                 ');
    SQL.Add('    tb_produto.prd_id,                      ');
    SQL.Add('    tb_produto.prd_status,                  ');
    SQL.Add('    tb_produto.prd_cod_barras,              ');
    SQL.Add('    tb_produto.prd_descricao,               ');
    SQL.Add('    tb_produto.prd_grupo,                   ');
    SQL.Add('    tb_produto.prd_subgrupo,                ');
    SQL.Add('    tb_produto.prd_marca,                   ');
    SQL.Add('    tb_produto.prd_un_compra,               ');
    SQL.Add('    tb_produto.prd_preco_custo,             ');
    SQL.Add('    tb_produto.prd_un_venda,                ');
    SQL.Add('    tb_produto.prd_lucro,                   ');
    SQL.Add('    tb_produto.prd_preco_venda,             ');
    SQL.Add('    tb_produto.prd_foto,                    ');
    SQL.Add('    tb_produto.prd_ncm,                     ');
    SQL.Add('    tb_produto.prd_ligacao,                 ');
    SQL.Add('    tb_produto.prd_peso_liquido,            ');
    SQL.Add('    tb_produto.prd_peso_bruto,              ');
    SQL.Add('    tb_produto.prd_metragem_cubica,         ');
    SQL.Add('    tb_produto.prd_controla_estoque,        ');
    SQL.Add('    tb_produto.prd_estoque_minimo,          ');
    SQL.Add('    tb_produto.prd_tipo_produto,            ');
    SQL.Add('    tb_produto.prd_local,                   ');
    SQL.Add('    tb_produto.prd_comissao_perc,           ');
    SQL.Add('    tb_produto.prd_calcula_comissao,        ');
    SQL.Add('    tb_produto.prd_editado,                 ');
    SQL.Add('    tb_produto.prd_aplica_desconto,         ');
    SQL.Add('    tb_produto.prd_cod_filial,              ');
    SQL.Add('    tb_produto.prd_cod_barras_caixa,        ');
    SQL.Add('    tb_produto.prd_cod_atacado,             ');
    SQL.Add('    tb_produto.prd_preco_custo_armol,       ');
    SQL.Add('    tb_produto.prd_caixa_master,            ');
    SQL.Add('    tb_produto.prd_qtde_caixa,              ');
    SQL.Add('    tb_produto.prd_exportar,                ');
    SQL.Add('    tb_produto.prd_qtde_armol,              ');
    SQL.Add('    tb_produto.prd_estoque_minimo_nf,       ');
    SQL.Add('    tb_produto.prd_dt_cadastro,             ');
    SQL.Add('    tb_produto.prd_referencia,              ');
    SQL.Add('    tb_produto.prd_dt_ultimo_lancamento,    ');
    SQL.Add('    tb_produto.prd_observacao,              ');
    SQL.Add('    tb_produto.prd_catalogo,                ');
    SQL.Add('    tb_produto.prd_metragem_cubica,         ');
    SQL.Add('    tb_produto.prd_dt_ini_prom,             ');
    SQL.Add('    tb_produto.prd_dt_fim_prom,             ');
    SQL.Add('    tb_produto.prd_valor_prom,              ');
    SQL.Add('    tb_produto.prd_balanca_tecla,           ');
    SQL.Add('    tb_produto.prd_balanca_validade,        ');
    SQL.Add('    tb_produto.prd_balanca_tipo,            ');
    SQL.Add('    tb_produto.prd_balanca_codigo,          ');
    SQL.Add('    tb_produto.prd_preco_tablet             ');
    SQL.Add('from tb_produto                             ');
    SQL.Add('where                                       ');
    SQL.Add('   (                                        ');
    SQL.Add('       (tb_produto.prd_empresa = :prd_empresa) ');
    SQL.Add('    )                                          ');
    ParamByName('prd_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    Open();
  end;

  if (qryServidor.RecordCount > 0) then
  begin
    qryServidor.First;

    while not qryServidor.Eof do
    begin
      with qryEstacao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_PRODUTO (PRD_EMPRESA, PRD_ID, PRD_STATUS, PRD_COD_BARRAS, PRD_DESCRICAO, PRD_GRUPO,                   ');
        SQL.Add('                                  PRD_SUBGRUPO, PRD_MARCA, PRD_UN_COMPRA, PRD_PRECO_CUSTO, PRD_UN_VENDA, PRD_LUCRO,            ');
        SQL.Add('                                  PRD_PRECO_VENDA, PRD_FOTO, PRD_NCM, PRD_LIGACAO, PRD_PESO_LIQUIDO, PRD_PESO_BRUTO,           ');
        SQL.Add('                                  PRD_METRAGEM_CUBICA, PRD_CONTROLA_ESTOQUE, PRD_ESTOQUE_MINIMO, PRD_TIPO_PRODUTO,             ');
        SQL.Add('                                  PRD_LOCAL, PRD_COMISSAO_PERC, PRD_CALCULA_COMISSAO, PRD_EDITADO, PRD_APLICA_DESCONTO,        ');
        SQL.Add('                                  PRD_COD_FILIAL, PRD_COD_BARRAS_CAIXA, PRD_COD_ATACADO, PRD_PRECO_CUSTO_ARMOL,                ');
        SQL.Add('                                  PRD_CAIXA_MASTER, PRD_QTDE_CAIXA, PRD_EXPORTAR, PRD_QTDE_ARMOL, PRD_ESTOQUE_MINIMO_NF,       ');
        SQL.Add('                                  PRD_DT_CADASTRO, PRD_REFERENCIA, PRD_DT_ULTIMO_LANCAMENTO, PRD_OBSERVACAO,                   ');
        SQL.Add('                                  PRD_CATALOGO, PRD_DT_INI_PROM, PRD_DT_FIM_PROM, PRD_VALOR_PROM, PRD_BALANCA_TECLA,           ');
        SQL.Add('                                  PRD_BALANCA_VALIDADE, PRD_BALANCA_TIPO, PRD_BALANCA_CODIGO, PRD_PRECO_TABLET)                ');
        SQL.Add('values (:PRD_EMPRESA, :PRD_ID, :PRD_STATUS, :PRD_COD_BARRAS, :PRD_DESCRICAO, :PRD_GRUPO, :PRD_SUBGRUPO, :PRD_MARCA,            ');
        SQL.Add('        :PRD_UN_COMPRA, :PRD_PRECO_CUSTO, :PRD_UN_VENDA, :PRD_LUCRO, :PRD_PRECO_VENDA, :PRD_FOTO, :PRD_NCM,                    ');
        SQL.Add('        :PRD_LIGACAO, :PRD_PESO_LIQUIDO, :PRD_PESO_BRUTO, :PRD_METRAGEM_CUBICA, :PRD_CONTROLA_ESTOQUE,                         ');
        SQL.Add('        :PRD_ESTOQUE_MINIMO, :PRD_TIPO_PRODUTO, :PRD_LOCAL, :PRD_COMISSAO_PERC, :PRD_CALCULA_COMISSAO, :PRD_EDITADO,           ');
        SQL.Add('        :PRD_APLICA_DESCONTO, :PRD_COD_FILIAL, :PRD_COD_BARRAS_CAIXA, :PRD_COD_ATACADO, :PRD_PRECO_CUSTO_ARMOL,                ');
        SQL.Add('        :PRD_CAIXA_MASTER, :PRD_QTDE_CAIXA, :PRD_EXPORTAR, :PRD_QTDE_ARMOL, :PRD_ESTOQUE_MINIMO_NF, :PRD_DT_CADASTRO,          ');
        SQL.Add('        :PRD_REFERENCIA, :PRD_DT_ULTIMO_LANCAMENTO, :PRD_OBSERVACAO, :PRD_CATALOGO, :PRD_DT_INI_PROM, :PRD_DT_FIM_PROM,        ');
        SQL.Add('        :PRD_VALOR_PROM, :PRD_BALANCA_TECLA, :PRD_BALANCA_VALIDADE, :PRD_BALANCA_TIPO, :PRD_BALANCA_CODIGO, :PRD_PRECO_TABLET) ');
        SQL.Add('matching (PRD_EMPRESA, PRD_ID)                                                                                                 ');

        ParamByName('PRD_EMPRESA').AsInteger            := TGlobal.GetInstance.EmpId;
        ParamByName('PRD_ID').AsInteger                 := qryServidor.FieldByName('PRD_ID').AsInteger;
        ParamByName('PRD_STATUS').AsString              := qryServidor.FieldByName('PRD_STATUS').AsString;
        ParamByName('PRD_COD_BARRAS').AsString          := qryServidor.FieldByName('PRD_COD_BARRAS').AsString;
        ParamByName('PRD_DESCRICAO').AsString           := qryServidor.FieldByName('PRD_DESCRICAO').AsString;
        ParamByName('PRD_GRUPO').AsInteger              := qryServidor.FieldByName('PRD_GRUPO').AsInteger;

        if (qryServidor.FieldByName('PRD_SUBGRUPO').AsInteger > 0) then
          ParamByName('PRD_SUBGRUPO').AsInteger           := qryServidor.FieldByName('PRD_SUBGRUPO').AsInteger
        else
          ParamByName('PRD_SUBGRUPO').IsNull;

        ParamByName('PRD_MARCA').AsInteger              := qryServidor.FieldByName('PRD_MARCA').AsInteger;
        ParamByName('PRD_UN_COMPRA').AsString           := qryServidor.FieldByName('PRD_UN_COMPRA').AsString;
        ParamByName('PRD_PRECO_CUSTO').AsCurrency       := qryServidor.FieldByName('PRD_PRECO_CUSTO').AsCurrency;
        ParamByName('PRD_UN_VENDA').AsString            := qryServidor.FieldByName('PRD_UN_VENDA').AsString;
        ParamByName('PRD_LUCRO').AsCurrency             := qryServidor.FieldByName('PRD_LUCRO').AsCurrency;
        ParamByName('PRD_PRECO_VENDA').AsCurrency       := qryServidor.FieldByName('PRD_PRECO_VENDA').AsCurrency;
        ParamByName('PRD_FOTO').AsString                := qryServidor.FieldByName('PRD_FOTO').AsString;
        ParamByName('PRD_NCM').AsString                 := qryServidor.FieldByName('PRD_NCM').AsString;
        ParamByName('PRD_LIGACAO').AsInteger            := qryServidor.FieldByName('PRD_LIGACAO').AsInteger;
        ParamByName('PRD_PESO_LIQUIDO').AsCurrency      := qryServidor.FieldByName('PRD_PESO_LIQUIDO').AsCurrency;
        ParamByName('PRD_PESO_BRUTO').AsCurrency        := qryServidor.FieldByName('PRD_PESO_BRUTO').AsCurrency;
        ParamByName('PRD_METRAGEM_CUBICA').AsCurrency   := qryServidor.FieldByName('PRD_METRAGEM_CUBICA').AsCurrency;
        ParamByName('PRD_CONTROLA_ESTOQUE').AsString    := qryServidor.FieldByName('PRD_CONTROLA_ESTOQUE').AsString;
        ParamByName('PRD_ESTOQUE_MINIMO').AsInteger     := qryServidor.FieldByName('PRD_ESTOQUE_MINIMO').AsInteger;
        ParamByName('PRD_TIPO_PRODUTO').AsString        := qryServidor.FieldByName('PRD_TIPO_PRODUTO').AsString;
        ParamByName('PRD_LOCAL').AsString               := qryServidor.FieldByName('PRD_LOCAL').AsString;
        ParamByName('PRD_COMISSAO_PERC').AsCurrency     := qryServidor.FieldByName('PRD_COMISSAO_PERC').AsCurrency;
        ParamByName('PRD_CALCULA_COMISSAO').AsString    := qryServidor.FieldByName('PRD_CALCULA_COMISSAO').AsString;
        ParamByName('PRD_EDITADO').AsString             := qryServidor.FieldByName('PRD_EDITADO').AsString;
        ParamByName('PRD_APLICA_DESCONTO').AsString     := qryServidor.FieldByName('PRD_APLICA_DESCONTO').AsString;
        ParamByName('PRD_COD_FILIAL').AsString          := qryServidor.FieldByName('PRD_COD_FILIAL').AsString;
        ParamByName('PRD_COD_BARRAS_CAIXA').AsString    := qryServidor.FieldByName('PRD_COD_BARRAS_CAIXA').AsString;
        ParamByName('PRD_COD_ATACADO').AsString         := qryServidor.FieldByName('PRD_COD_ATACADO').AsString;
        ParamByName('PRD_PRECO_CUSTO_ARMOL').AsCurrency := qryServidor.FieldByName('PRD_PRECO_CUSTO_ARMOL').AsCurrency;
        ParamByName('PRD_CAIXA_MASTER').AsCurrency      := qryServidor.FieldByName('PRD_CAIXA_MASTER').AsCurrency;
        ParamByName('PRD_QTDE_CAIXA').AsCurrency        := qryServidor.FieldByName('PRD_QTDE_CAIXA').AsCurrency;
        ParamByName('PRD_EXPORTAR').AsString            := qryServidor.FieldByName('PRD_EXPORTAR').AsString;
        ParamByName('PRD_QTDE_ARMOL').AsCurrency        := qryServidor.FieldByName('PRD_QTDE_ARMOL').AsCurrency;
        ParamByName('PRD_ESTOQUE_MINIMO_NF').AsCurrency := qryServidor.FieldByName('PRD_ESTOQUE_MINIMO_NF').AsCurrency;
        ParamByName('PRD_DT_CADASTRO').AsDate           := qryServidor.FieldByName('PRD_DT_CADASTRO').AsDateTime;
        ParamByName('PRD_REFERENCIA').AsString          := qryServidor.FieldByName('PRD_REFERENCIA').AsString;
        ParamByName('PRD_DT_ULTIMO_LANCAMENTO').AsDate  := qryServidor.FieldByName('PRD_DT_ULTIMO_LANCAMENTO').AsDateTime;
        ParamByName('PRD_OBSERVACAO').AsString          := qryServidor.FieldByName('PRD_OBSERVACAO').AsString;
        ParamByName('PRD_CATALOGO').AsInteger           := qryServidor.FieldByName('PRD_CATALOGO').AsInteger;
        ParamByName('PRD_DT_INI_PROM').AsDate           := qryServidor.FieldByName('PRD_DT_INI_PROM').AsDateTime;
        ParamByName('PRD_DT_FIM_PROM').AsDate           := qryServidor.FieldByName('PRD_DT_FIM_PROM').AsDateTime;
        ParamByName('PRD_VALOR_PROM').AsCurrency        := qryServidor.FieldByName('PRD_VALOR_PROM').AsCurrency;
        ParamByName('PRD_BALANCA_TECLA').AsInteger      := qryServidor.FieldByName('PRD_BALANCA_TECLA').AsInteger;
        ParamByName('PRD_BALANCA_VALIDADE').AsInteger   := qryServidor.FieldByName('PRD_BALANCA_VALIDADE').AsInteger;
        ParamByName('PRD_BALANCA_TIPO').AsInteger       := qryServidor.FieldByName('PRD_BALANCA_TIPO').AsInteger;
        ParamByName('PRD_BALANCA_CODIGO').AsInteger     := qryServidor.FieldByName('PRD_BALANCA_CODIGO').AsInteger;
        ParamByName('PRD_PRECO_TABLET').AsCurrency      := qryServidor.FieldByName('PRD_PRECO_TABLET').AsCurrency;

        ExecSQL;
      end;
      qryServidor.Next;
    end;
    if (DMBase.fdtrnsBaseLocal.Active) then
      DMBase.fdtrnsBaseLocal.CommitRetaining;
  end;
end;

function ImportaProdutoTributo() : Boolean;
var
  qryServidor, qryEstacao : TFDQuery;

begin
  qryServidor := TFDQuery.Create(nil);
  qryServidor.Connection := DMBase.fdconBase;
  qryServidor.Transaction := dmbase.fdtrnsBase;

  qryEstacao := TFDQuery.Create(nil);
  qryEstacao.Connection := DMBase.fdconBaseLocal;
  qryEstacao.Transaction := DMBase.fdtrnsBaseLocal;

  {Seleção dos campos de Produto Tributo a serem importados para a base local.}
  with qryServidor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                          ');
    SQL.Add('    tb_produto_tributo.prdt_empresa,            ');
    SQL.Add('    tb_produto_tributo.prdt_produto,            ');
    SQL.Add('    tb_produto_tributo.prdt_tipo_produto,       ');
    SQL.Add('    tb_produto_tributo.prdt_icms_cst,           ');
    SQL.Add('    tb_produto_tributo.prdt_icms_aliq,          ');
    SQL.Add('    tb_produto_tributo.prdt_icms_mod_bc,        ');
    SQL.Add('    tb_produto_tributo.prdt_icms_st_mod_bc,     ');
    SQL.Add('    tb_produto_tributo.prdt_icms_st_aliq,       ');
    SQL.Add('    tb_produto_tributo.prdt_icms_st_red_bc,     ');
    SQL.Add('    tb_produto_tributo.prdt_icms_red_bc,        ');
    SQL.Add('    tb_produto_tributo.prdt_ipi_cst,            ');
    SQL.Add('    tb_produto_tributo.prdt_ipi_aliq,           ');
    SQL.Add('    tb_produto_tributo.prdt_pis_cst_sai,        ');
    SQL.Add('    tb_produto_tributo.prdt_pis_nat,            ');
    SQL.Add('    tb_produto_tributo.prdt_pis_aliq_sai,       ');
    SQL.Add('    tb_produto_tributo.prdt_pis_cst_ent,        ');
    SQL.Add('    tb_produto_tributo.prdt_pis_aliq_ent,       ');
    SQL.Add('    tb_produto_tributo.prdt_confins_cst_sai,    ');
    SQL.Add('    tb_produto_tributo.prdt_confins_nat,        ');
    SQL.Add('    tb_produto_tributo.prdt_confins_aliq_sai,   ');
    SQL.Add('    tb_produto_tributo.prdt_confins_cst_ent,    ');
    SQL.Add('    tb_produto_tributo.prdt_confins_aliq_ent,   ');
    SQL.Add('    tb_produto_tributo.prdt_icms_origem,        ');
    SQL.Add('    tb_produto_tributo.prdt_icms_csosn,         ');
    SQL.Add('    tb_produto_tributo.prdt_icms_aliq_cred,     ');
    SQL.Add('    tb_produto_tributo.prdt_icms_mva,           ');
    SQL.Add('    tb_produto_tributo.prdt_tributacao_ecf      ');
    SQL.Add('from tb_produto_tributo                         ');
    SQL.Add('where                                       ');
    SQL.Add('   (                                        ');
    SQL.Add('       (tb_produto_tributo.prdt_empresa = :prdt_empresa) ');
    SQL.Add('    )                                          ');
    ParamByName('prdt_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    Open();
  end;

  if (qryServidor.RecordCount > 0) then
  begin
    qryServidor.First;

    while not qryServidor.Eof do
    begin
      with qryEstacao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_PRODUTO_TRIBUTO (PRDT_EMPRESA, PRDT_PRODUTO, PRDT_TIPO_PRODUTO, PRDT_ICMS_CST, PRDT_ICMS_ALIQ,  ');
        SQL.Add('                                          PRDT_ICMS_MOD_BC, PRDT_ICMS_ST_MOD_BC, PRDT_ICMS_ST_ALIQ, PRDT_ICMS_ST_RED_BC, ');
        SQL.Add('                                          PRDT_ICMS_RED_BC, PRDT_IPI_CST, PRDT_IPI_ALIQ, PRDT_PIS_CST_SAI, PRDT_PIS_NAT, ');
        SQL.Add('                                          PRDT_PIS_ALIQ_SAI, PRDT_PIS_CST_ENT, PRDT_PIS_ALIQ_ENT, PRDT_CONFINS_CST_SAI,  ');
        SQL.Add('                                          PRDT_CONFINS_NAT, PRDT_CONFINS_ALIQ_SAI, PRDT_CONFINS_CST_ENT,                 ');
        SQL.Add('                                          PRDT_CONFINS_ALIQ_ENT, PRDT_ICMS_ORIGEM, PRDT_ICMS_CSOSN, PRDT_ICMS_ALIQ_CRED, ');
        SQL.Add('                                          PRDT_ICMS_MVA, PRDT_TRIBUTACAO_ECF)                                            ');
        SQL.Add('values (:PRDT_EMPRESA, :PRDT_PRODUTO, :PRDT_TIPO_PRODUTO, :PRDT_ICMS_CST, :PRDT_ICMS_ALIQ, :PRDT_ICMS_MOD_BC,            ');
        SQL.Add('        :PRDT_ICMS_ST_MOD_BC, :PRDT_ICMS_ST_ALIQ, :PRDT_ICMS_ST_RED_BC, :PRDT_ICMS_RED_BC, :PRDT_IPI_CST,                ');
        SQL.Add('        :PRDT_IPI_ALIQ, :PRDT_PIS_CST_SAI, :PRDT_PIS_NAT, :PRDT_PIS_ALIQ_SAI, :PRDT_PIS_CST_ENT, :PRDT_PIS_ALIQ_ENT,     ');
        SQL.Add('        :PRDT_CONFINS_CST_SAI, :PRDT_CONFINS_NAT, :PRDT_CONFINS_ALIQ_SAI, :PRDT_CONFINS_CST_ENT, :PRDT_CONFINS_ALIQ_ENT, ');
        SQL.Add('        :PRDT_ICMS_ORIGEM, :PRDT_ICMS_CSOSN, :PRDT_ICMS_ALIQ_CRED, :PRDT_ICMS_MVA, :PRDT_TRIBUTACAO_ECF)                 ');
        SQL.Add('matching (PRDT_EMPRESA, PRDT_PRODUTO)                                                                                    ');

        ParamByName('PRDT_EMPRESA').AsInteger           := TGlobal.GetInstance.EmpId;

        if (qryServidor.FieldByName('PRDT_PRODUTO').AsInteger > 0) then
          ParamByName('PRDT_PRODUTO').AsInteger           := qryServidor.FieldByName('PRDT_PRODUTO').AsInteger
        else
          ParamByName('PRDT_PRODUTO').IsNull;

        ParamByName('PRDT_TIPO_PRODUTO').AsString       := qryServidor.FieldByName('PRDT_TIPO_PRODUTO').AsString;
        ParamByName('PRDT_ICMS_CST').AsString           := qryServidor.FieldByName('PRDT_ICMS_CST').AsString;
        ParamByName('PRDT_ICMS_ALIQ').AsCurrency        := qryServidor.FieldByName('PRDT_ICMS_ALIQ').AsCurrency;
        ParamByName('PRDT_ICMS_MOD_BC').AsString        := qryServidor.FieldByName('PRDT_ICMS_MOD_BC').AsString;
        ParamByName('PRDT_ICMS_ST_MOD_BC').AsInteger    := qryServidor.FieldByName('PRDT_ICMS_ST_MOD_BC').AsInteger;
        ParamByName('PRDT_ICMS_ST_ALIQ').AsCurrency     := qryServidor.FieldByName('PRDT_ICMS_ST_ALIQ').AsCurrency;
        ParamByName('PRDT_ICMS_ST_RED_BC').AsCurrency   := qryServidor.FieldByName('PRDT_ICMS_ST_RED_BC').AsCurrency;
        ParamByName('PRDT_ICMS_RED_BC').AsCurrency      := qryServidor.FieldByName('PRDT_ICMS_RED_BC').AsCurrency;
        ParamByName('PRDT_IPI_CST').AsString            := qryServidor.FieldByName('PRDT_IPI_CST').AsString;
        ParamByName('PRDT_IPI_ALIQ').AsCurrency         := qryServidor.FieldByName('PRDT_IPI_ALIQ').AsCurrency;
        ParamByName('PRDT_PIS_CST_SAI').AsString        := qryServidor.FieldByName('PRDT_PIS_CST_SAI').AsString;
        ParamByName('PRDT_PIS_NAT').AsString            := qryServidor.FieldByName('PRDT_PIS_NAT').AsString;
        ParamByName('PRDT_PIS_ALIQ_SAI').AsCurrency     := qryServidor.FieldByName('PRDT_PIS_ALIQ_SAI').AsCurrency;
        ParamByName('PRDT_PIS_CST_ENT').AsString        := qryServidor.FieldByName('PRDT_PIS_CST_ENT').AsString;
        ParamByName('PRDT_PIS_ALIQ_ENT').AsCurrency     := qryServidor.FieldByName('PRDT_PIS_ALIQ_ENT').AsCurrency;
        ParamByName('PRDT_CONFINS_CST_SAI').AsString    := qryServidor.FieldByName('PRDT_CONFINS_CST_SAI').AsString;
        ParamByName('PRDT_CONFINS_NAT').AsString        := qryServidor.FieldByName('PRDT_CONFINS_NAT').AsString;
        ParamByName('PRDT_CONFINS_ALIQ_SAI').AsCurrency := qryServidor.FieldByName('PRDT_CONFINS_ALIQ_SAI').AsCurrency;
        ParamByName('PRDT_CONFINS_CST_ENT').AsString    := qryServidor.FieldByName('PRDT_CONFINS_CST_ENT').AsString;
        ParamByName('PRDT_CONFINS_ALIQ_ENT').AsCurrency := qryServidor.FieldByName('PRDT_CONFINS_ALIQ_ENT').AsCurrency;
        ParamByName('PRDT_ICMS_ORIGEM').AsString        := qryServidor.FieldByName('PRDT_ICMS_ORIGEM').AsString;
        ParamByName('PRDT_ICMS_CSOSN').AsString         := qryServidor.FieldByName('PRDT_ICMS_CSOSN').AsString;
        ParamByName('PRDT_ICMS_ALIQ_CRED').AsCurrency   := qryServidor.FieldByName('PRDT_ICMS_ALIQ_CRED').AsCurrency;
        ParamByName('PRDT_ICMS_MVA').AsCurrency         := qryServidor.FieldByName('PRDT_ICMS_MVA').AsCurrency;
        ParamByName('PRDT_TRIBUTACAO_ECF').AsString     := qryServidor.FieldByName('PRDT_TRIBUTACAO_ECF').AsString;

        ExecSQL;
      end;
      qryServidor.Next;
    end;
    if (DMBase.fdtrnsBaseLocal.Active) then
      DMBase.fdtrnsBaseLocal.CommitRetaining;
  end;
end;

function ImportaProdutoUnidade() : Boolean;
var
  qryServidor, qryEstacao : TFDQuery;

begin
  qryServidor := TFDQuery.Create(nil);
  qryServidor.Connection := DMBase.fdconBase;
  qryServidor.Transaction := dmbase.fdtrnsBase;

  qryEstacao := TFDQuery.Create(nil);
  qryEstacao.Connection := DMBase.fdconBaseLocal;
  qryEstacao.Transaction := DMBase.fdtrnsBaseLocal;

  {Seleção dos campos de Produto Unidade a serem importados para a base local.}
  with qryServidor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                        ');
    SQL.Add('    tb_produto_unidade.prdu_empresa,          ');
    SQL.Add('    tb_produto_unidade.prdu_produto,          ');
    SQL.Add('    tb_produto_unidade.prdu_sequencia,        ');
    SQL.Add('    tb_produto_unidade.prdu_unidade,          ');
    SQL.Add('    tb_produto_unidade.prdu_fator_conversao,  ');
    SQL.Add('    tb_produto_unidade.prdu_quantidade,       ');
    SQL.Add('    tb_produto_unidade.prdu_preco_venda       ');
    SQL.Add('from tb_produto_unidade                       ');
    SQL.Add('where                                         ');
    SQL.Add('   (                                          ');
    SQL.Add('       (tb_produto_unidade.prdu_empresa = :prdu_empresa) ');
    SQL.Add('    )                                                    ');
    ParamByName('prdu_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    Open();
  end;

  if (qryServidor.RecordCount > 0) then
  begin
    qryServidor.First;

    while not qryServidor.Eof do
    begin
      with qryEstacao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_PRODUTO_UNIDADE (PRDU_EMPRESA, PRDU_PRODUTO, PRDU_SEQUENCIA, PRDU_UNIDADE,            ');
        SQL.Add('                                          PRDU_FATOR_CONVERSAO, PRDU_QUANTIDADE, PRDU_PRECO_VENDA)             ');
        SQL.Add('values (:PRDU_EMPRESA, :PRDU_PRODUTO, :PRDU_SEQUENCIA, :PRDU_UNIDADE, :PRDU_FATOR_CONVERSAO, :PRDU_QUANTIDADE, ');
        SQL.Add('        :PRDU_PRECO_VENDA)                                                                                     ');
        SQL.Add('matching (PRDU_EMPRESA, PRDU_PRODUTO, PRDU_SEQUENCIA)                                                          ');
        ParamByName('PRDU_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
        ParamByName('PRDU_PRODUTO').AsInteger         := qryServidor.FieldByName('PRDU_PRODUTO').AsInteger;
        ParamByName('PRDU_SEQUENCIA').AsInteger       := qryServidor.FieldByName('PRDU_SEQUENCIA').AsInteger;
        ParamByName('PRDU_UNIDADE').AsString          := qryServidor.FieldByName('PRDU_UNIDADE').AsString;
        ParamByName('PRDU_FATOR_CONVERSAO').AsString  := qryServidor.FieldByName('PRDU_FATOR_CONVERSAO').AsString;
        ParamByName('PRDU_QUANTIDADE').AsCurrency     := qryServidor.FieldByName('PRDU_QUANTIDADE').AsCurrency;
        ParamByName('PRDU_PRECO_VENDA').AsCurrency    := qryServidor.FieldByName('PRDU_PRECO_VENDA').AsCurrency;
        ExecSQL;
      end;
      qryServidor.Next;
    end;
    if (DMBase.fdtrnsBaseLocal.Active) then
      DMBase.fdtrnsBaseLocal.CommitRetaining;
  end;
end;

function ImportaECF() : Boolean;
var
  qryServidor, qryEstacao : TFDQuery;

begin
  qryServidor := TFDQuery.Create(nil);
  qryServidor.Connection := DMBase.fdconBase;
  qryServidor.Transaction := dmbase.fdtrnsBase;

  qryEstacao := TFDQuery.Create(nil);
  qryEstacao.Connection := DMBase.fdconBaseLocal;
  qryEstacao.Transaction := DMBase.fdtrnsBaseLocal;

  {Seleção dos campos de ECF a serem importados para a base local.}
  with qryServidor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                  ');
    SQL.Add('    tb_ecf.ecf_empresa,                 ');
    SQL.Add('    tb_ecf.ecf_id,                      ');
    SQL.Add('    tb_ecf.ecf_soft_house,              ');
    SQL.Add('    tb_ecf.ecf_descricao,               ');
    SQL.Add('    tb_ecf.ecf_numero_serie,            ');
    SQL.Add('    tb_ecf.ecf_modelo,                  ');
    SQL.Add('    tb_ecf.ecf_porta,                   ');
    SQL.Add('    tb_ecf.ecf_velocidade,              ');
    SQL.Add('    tb_ecf.ecf_time_out,                ');
    SQL.Add('    tb_ecf.ecf_md5,                     ');
    SQL.Add('    tb_ecf.ecf_modelo_comercial,        ');
    SQL.Add('    tb_ecf.ecf_marca,                   ');
    SQL.Add('    tb_ecf.ecf_numero_cx,               ');
    SQL.Add('    tb_ecf.ecf_status,                  ');
    SQL.Add('    tb_ecf.ecf_data_cadastro,           ');
    SQL.Add('    tb_ecf.ecf_intervalo,               ');
    SQL.Add('    tb_ecf.ecf_mensagem_cupom,          ');
    SQL.Add('    tb_ecf.ecf_codigo_consumidor,       ');
    SQL.Add('    tb_ecf.ecf_qtde_max_inteiro,        ');
    SQL.Add('    tb_ecf.ecf_qtde_max_fracionado,     ');
    SQL.Add('    tb_ecf.ecf_imprimir_vendedor,       ');
    SQL.Add('    tb_ecf.ecf_vender_estoque_negativo, ');
    SQL.Add('    tb_ecf.ecf_imprimir_debito,         ');
    SQL.Add('    tb_ecf.ecf_pedir_liberacao,         ');
    SQL.Add('    tb_ecf.ecf_bal_monitorar,           ');
    SQL.Add('    tb_ecf.ecf_bal_modelo,              ');
    SQL.Add('    tb_ecf.ecf_bal_porta,               ');
    SQL.Add('    tb_ecf.ecf_bal_velocidade,          ');
    SQL.Add('    tb_ecf.ecf_bal_parity,              ');
    SQL.Add('    tb_ecf.ecf_bal_stop,                ');
    SQL.Add('    tb_ecf.ecf_bal_handshake,           ');
    SQL.Add('    tb_ecf.ecf_bal_time_out,            ');
    SQL.Add('    tb_ecf.ecf_bal_codigo,              ');
    SQL.Add('    tb_ecf.ecf_bal_inicio,              ');
    SQL.Add('    tb_ecf.ecf_bal_tamanho,             ');
    SQL.Add('    tb_ecf.ecf_bal_data                 ');
    SQL.Add('from tb_ecf                             ');
    SQL.Add('where                                   ');
    SQL.Add('   (                                    ');
    SQL.Add('       (tb_ecf.ecf_empresa = :ecf_empresa) ');
    SQL.Add('    )                                      ');
    ParamByName('ecf_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    Open();
  end;

  if (qryServidor.RecordCount > 0) then
  begin
    qryServidor.First;

    while not qryServidor.Eof do
    begin
      with qryEstacao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_ECF (ECF_EMPRESA, ECF_ID, ECF_SOFT_HOUSE, ECF_DESCRICAO, ECF_NUMERO_SERIE, ECF_MODELO,          ');
        SQL.Add('                              ECF_PORTA, ECF_VELOCIDADE, ECF_TIME_OUT, ECF_MD5, ECF_MODELO_COMERCIAL, ECF_MARCA,         ');
        SQL.Add('                              ECF_NUMERO_CX, ECF_STATUS, ECF_DATA_CADASTRO, ECF_INTERVALO, ECF_MENSAGEM_CUPOM,           ');
        SQL.Add('                              ECF_CODIGO_CONSUMIDOR, ECF_QTDE_MAX_INTEIRO, ECF_QTDE_MAX_FRACIONADO,                      ');
        SQL.Add('                              ECF_IMPRIMIR_VENDEDOR, ECF_VENDER_ESTOQUE_NEGATIVO, ECF_IMPRIMIR_DEBITO,                   ');
        SQL.Add('                              ECF_PEDIR_LIBERACAO, ECF_BAL_MONITORAR, ECF_BAL_MODELO, ECF_BAL_PORTA, ECF_BAL_VELOCIDADE, ');
        SQL.Add('                              ECF_BAL_PARITY, ECF_BAL_STOP, ECF_BAL_HANDSHAKE, ECF_BAL_TIME_OUT, ECF_BAL_CODIGO,         ');
        SQL.Add('                              ECF_BAL_INICIO, ECF_BAL_TAMANHO, ECF_BAL_DATA)                                             ');
        SQL.Add('values (:ECF_EMPRESA, :ECF_ID, :ECF_SOFT_HOUSE, :ECF_DESCRICAO, :ECF_NUMERO_SERIE, :ECF_MODELO, :ECF_PORTA,              ');
        SQL.Add('        :ECF_VELOCIDADE, :ECF_TIME_OUT, :ECF_MD5, :ECF_MODELO_COMERCIAL, :ECF_MARCA, :ECF_NUMERO_CX, :ECF_STATUS,        ');
        SQL.Add('        :ECF_DATA_CADASTRO, :ECF_INTERVALO, :ECF_MENSAGEM_CUPOM, :ECF_CODIGO_CONSUMIDOR, :ECF_QTDE_MAX_INTEIRO,          ');
        SQL.Add('        :ECF_QTDE_MAX_FRACIONADO, :ECF_IMPRIMIR_VENDEDOR, :ECF_VENDER_ESTOQUE_NEGATIVO, :ECF_IMPRIMIR_DEBITO,            ');
        SQL.Add('        :ECF_PEDIR_LIBERACAO, :ECF_BAL_MONITORAR, :ECF_BAL_MODELO, :ECF_BAL_PORTA, :ECF_BAL_VELOCIDADE, :ECF_BAL_PARITY, ');
        SQL.Add('        :ECF_BAL_STOP, :ECF_BAL_HANDSHAKE, :ECF_BAL_TIME_OUT, :ECF_BAL_CODIGO, :ECF_BAL_INICIO, :ECF_BAL_TAMANHO,        ');
        SQL.Add('        :ECF_BAL_DATA)                                                                                                   ');
        SQL.Add('matching (ECF_EMPRESA, ECF_ID)                                                                                           ');
        ParamByName('ECF_EMPRESA').AsInteger                := TGlobal.GetInstance.EmpId;
        ParamByName('ECF_ID').AsInteger                     := qryServidor.FieldByName('ECF_ID').AsInteger;
        ParamByName('ECF_SOFT_HOUSE').AsInteger             := qryServidor.FieldByName('ECF_SOFT_HOUSE').AsInteger;
        ParamByName('ECF_DESCRICAO').AsString               := qryServidor.FieldByName('ECF_DESCRICAO').AsString;
        ParamByName('ECF_NUMERO_SERIE').AsString            := qryServidor.FieldByName('ECF_NUMERO_SERIE').AsString;
        ParamByName('ECF_MODELO').AsInteger                 := qryServidor.FieldByName('ECF_MODELO').AsInteger;
        ParamByName('ECF_PORTA').AsString                   := qryServidor.FieldByName('ECF_PORTA').AsString;
        ParamByName('ECF_VELOCIDADE').AsInteger             := qryServidor.FieldByName('ECF_VELOCIDADE').AsInteger;
        ParamByName('ECF_TIME_OUT').AsInteger               := qryServidor.FieldByName('ECF_TIME_OUT').AsInteger;
        ParamByName('ECF_MD5').AsString                     := qryServidor.FieldByName('ECF_MD5').AsString;
        ParamByName('ECF_MODELO_COMERCIAL').AsString        := qryServidor.FieldByName('ECF_MODELO_COMERCIAL').AsString;
        ParamByName('ECF_MARCA').AsString                   := qryServidor.FieldByName('ECF_MARCA').AsString;
        ParamByName('ECF_NUMERO_CX').AsString               := qryServidor.FieldByName('ECF_NUMERO_CX').AsString;
        ParamByName('ECF_STATUS').AsString                  := qryServidor.FieldByName('ECF_STATUS').AsString;
        ParamByName('ECF_DATA_CADASTRO').AsDate             := qryServidor.FieldByName('ECF_DATA_CADASTRO').AsDateTime;
        ParamByName('ECF_INTERVALO').AsInteger              := qryServidor.FieldByName('ECF_INTERVALO').AsInteger;
        ParamByName('ECF_MENSAGEM_CUPOM').AsString          := qryServidor.FieldByName('ECF_MENSAGEM_CUPOM').AsString;
        ParamByName('ECF_CODIGO_CONSUMIDOR').AsInteger      := qryServidor.FieldByName('ECF_CODIGO_CONSUMIDOR').AsInteger;
        ParamByName('ECF_QTDE_MAX_INTEIRO').AsInteger       := qryServidor.FieldByName('ECF_QTDE_MAX_INTEIRO').AsInteger;
        ParamByName('ECF_QTDE_MAX_FRACIONADO').AsCurrency   := qryServidor.FieldByName('ECF_QTDE_MAX_FRACIONADO').AsCurrency;
        ParamByName('ECF_IMPRIMIR_VENDEDOR').AsString       := qryServidor.FieldByName('ECF_IMPRIMIR_VENDEDOR').AsString;
        ParamByName('ECF_VENDER_ESTOQUE_NEGATIVO').AsString := qryServidor.FieldByName('ECF_VENDER_ESTOQUE_NEGATIVO').AsString;
        ParamByName('ECF_IMPRIMIR_DEBITO').AsString         := qryServidor.FieldByName('ECF_IMPRIMIR_DEBITO').AsString;
        ParamByName('ECF_PEDIR_LIBERACAO').AsString         := qryServidor.FieldByName('ECF_PEDIR_LIBERACAO').AsString;
        ParamByName('ECF_BAL_MONITORAR').AsString           := qryServidor.FieldByName('ECF_BAL_MONITORAR').AsString;
        ParamByName('ECF_BAL_MODELO').AsInteger             := qryServidor.FieldByName('ECF_BAL_MODELO').AsInteger;
        ParamByName('ECF_BAL_PORTA').AsString               := qryServidor.FieldByName('ECF_BAL_PORTA').AsString;
        ParamByName('ECF_BAL_VELOCIDADE').AsString          := qryServidor.FieldByName('ECF_BAL_VELOCIDADE').AsString;
        ParamByName('ECF_BAL_PARITY').AsInteger             := qryServidor.FieldByName('ECF_BAL_PARITY').AsInteger;
        ParamByName('ECF_BAL_STOP').AsInteger               := qryServidor.FieldByName('ECF_BAL_STOP').AsInteger;
        ParamByName('ECF_BAL_HANDSHAKE').AsInteger          := qryServidor.FieldByName('ECF_BAL_HANDSHAKE').AsInteger;
        ParamByName('ECF_BAL_TIME_OUT').AsInteger           := qryServidor.FieldByName('ECF_BAL_TIME_OUT').AsInteger;
        ParamByName('ECF_BAL_CODIGO').AsInteger             := qryServidor.FieldByName('ECF_BAL_CODIGO').AsInteger;
        ParamByName('ECF_BAL_INICIO').AsInteger             := qryServidor.FieldByName('ECF_BAL_INICIO').AsInteger;
        ParamByName('ECF_BAL_TAMANHO').AsInteger            := qryServidor.FieldByName('ECF_BAL_TAMANHO').AsInteger;
        ParamByName('ECF_BAL_DATA').AsInteger               := qryServidor.FieldByName('ECF_BAL_DATA').AsInteger;
        ExecSQL;
      end;
      qryServidor.Next;
    end;
    if (DMBase.fdtrnsBaseLocal.Active) then
      DMBase.fdtrnsBaseLocal.CommitRetaining;
  end;
end;

function ImportaECFAliquota() : Boolean;
var
  qryServidor, qryEstacao : TFDQuery;

begin
  qryServidor := TFDQuery.Create(nil);
  qryServidor.Connection := DMBase.fdconBase;
  qryServidor.Transaction := dmbase.fdtrnsBase;

  qryEstacao := TFDQuery.Create(nil);
  qryEstacao.Connection := DMBase.fdconBaseLocal;
  qryEstacao.Transaction := DMBase.fdtrnsBaseLocal;

  {Seleção dos campos de Alíquotas ECF a serem importados para a base local.}
  with qryServidor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                  ');
    SQL.Add('    tb_ecf_aliquota.ecfa_empresa,       ');
    SQL.Add('    tb_ecf_aliquota.ecfa_ecf,           ');
    SQL.Add('    tb_ecf_aliquota.ecfa_id,            ');
    SQL.Add('    tb_ecf_aliquota.ecfa_indice,        ');
    SQL.Add('    tb_ecf_aliquota.ecfa_descricao,     ');
    SQL.Add('    tb_ecf_aliquota.ecfa_icms_iss,      ');
    SQL.Add('    tb_ecf_aliquota.ecfa_status,        ');
    SQL.Add('    tb_ecf_aliquota.ecfa_tipo_aliquota, ');
    SQL.Add('    tb_ecf_aliquota.ecfa_icms_cst       ');
    SQL.Add('from tb_ecf_aliquota                    ');
    SQL.Add('where                                   ');
    SQL.Add('   (                                    ');
    SQL.Add('       (tb_ecf_aliquota.ecfa_empresa = :ecfa_empresa) ');
    SQL.Add('    )                                                 ');
    ParamByName('ecfa_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    Open();
  end;

  if (qryServidor.RecordCount > 0) then
  begin
    qryServidor.First;

    while not qryServidor.Eof do
    begin
      with qryEstacao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_ECF_ALIQUOTA (ECFA_EMPRESA, ECFA_ECF, ECFA_ID, ECFA_INDICE, ECFA_DESCRICAO, ECFA_ICMS_ISS, ');
        SQL.Add('                                       ECFA_STATUS, ECFA_TIPO_ALIQUOTA, ECFA_ICMS_CST)                              ');
        SQL.Add('values (:ECFA_EMPRESA, :ECFA_ECF, :ECFA_ID, :ECFA_INDICE, :ECFA_DESCRICAO, :ECFA_ICMS_ISS, :ECFA_STATUS,            ');
        SQL.Add('        :ECFA_TIPO_ALIQUOTA, :ECFA_ICMS_CST)                                                                        ');
        SQL.Add('matching (ECFA_EMPRESA, ECFA_ECF, ECFA_ID)                                                                          ');
        ParamByName('ECFA_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
        ParamByName('ECFA_ECF').AsInteger          := qryServidor.FieldByName('ECFA_ECF').AsInteger;
        ParamByName('ECFA_ID').AsInteger           := qryServidor.FieldByName('ECFA_ID').AsInteger;
        ParamByName('ECFA_INDICE').AsInteger       := qryServidor.FieldByName('ECFA_INDICE').AsInteger;
        ParamByName('ECFA_DESCRICAO').AsString     := qryServidor.FieldByName('ECFA_DESCRICAO').AsString;
        ParamByName('ECFA_ICMS_ISS').AsCurrency    := qryServidor.FieldByName('ECFA_ICMS_ISS').AsCurrency;
        ParamByName('ECFA_STATUS').AsString        := qryServidor.FieldByName('ECFA_STATUS').AsString;
        ParamByName('ECFA_TIPO_ALIQUOTA').AsString := qryServidor.FieldByName('ECFA_TIPO_ALIQUOTA').AsString;
        ParamByName('ECFA_ICMS_CST').AsString      := qryServidor.FieldByName('ECFA_ICMS_CST').AsString;
        ExecSQL;
      end;
      qryServidor.Next;
    end;
    if (DMBase.fdtrnsBaseLocal.Active) then
      DMBase.fdtrnsBaseLocal.CommitRetaining;
  end;
end;

function ImportaECFFormaPagamento() : Boolean;
var
  qryServidor, qryEstacao : TFDQuery;

begin
  qryServidor := TFDQuery.Create(nil);
  qryServidor.Connection := DMBase.fdconBase;
  qryServidor.Transaction := dmbase.fdtrnsBase;

  qryEstacao := TFDQuery.Create(nil);
  qryEstacao.Connection := DMBase.fdconBaseLocal;
  qryEstacao.Transaction := DMBase.fdtrnsBaseLocal;

  {Seleção dos campos de Formas de Pagamento do ECF a serem importados para a base local.}
  with qryServidor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                    ');
    SQL.Add('    tb_ecf_forma_pgto.ecff_empresa,       ');
    SQL.Add('    tb_ecf_forma_pgto.ecff_ecf,           ');
    SQL.Add('    tb_ecf_forma_pgto.ecff_id,            ');
    SQL.Add('    tb_ecf_forma_pgto.ecff_indice,        ');
    SQL.Add('    tb_ecf_forma_pgto.ecff_descricao,     ');
    SQL.Add('    tb_ecf_forma_pgto.ecff_tef,           ');
    SQL.Add('    tb_ecf_forma_pgto.ecff_status,        ');
    SQL.Add('    tb_ecf_forma_pgto.ecff_padrao,        ');
    SQL.Add('    tb_ecf_forma_pgto.ecff_vinculado,     ');
    SQL.Add('    tb_ecf_forma_pgto.ecff_especie_moeda, ');
    SQL.Add('    tb_ecf_forma_pgto.ecff_parcelar,      ');
    SQL.Add('    tb_ecf_forma_pgto.ecff_max_parcelar   ');
    SQL.Add('from tb_ecf_forma_pgto                    ');
    SQL.Add('where                                     ');
    SQL.Add('   (                                      ');
    SQL.Add('       (tb_ecf_forma_pgto.ecff_empresa = :ecff_empresa) ');
    SQL.Add('    )                                                   ');
    ParamByName('ecff_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    Open();
  end;

  if (qryServidor.RecordCount > 0) then
  begin
    qryServidor.First;

    while not qryServidor.Eof do
    begin
      with qryEstacao do
      begin
        Close;
        SQL.Clear;
        SQL.Add(' update or insert into TB_ECF_FORMA_PGTO (ECFF_EMPRESA, ECFF_ECF, ECFF_ID, ECFF_INDICE, ECFF_DESCRICAO, ECFF_TEF,      ');
        SQL.Add('                                          ECFF_STATUS, ECFF_PADRAO, ECFF_VINCULADO, ECFF_ESPECIE_MOEDA, ECFF_PARCELAR, ');
        SQL.Add('                                          ECFF_MAX_PARCELAR)                                                           ');
        SQL.Add(' values (:ECFF_EMPRESA, :ECFF_ECF, :ECFF_ID, :ECFF_INDICE, :ECFF_DESCRICAO, :ECFF_TEF, :ECFF_STATUS, :ECFF_PADRAO,     ');
        SQL.Add('         :ECFF_VINCULADO, :ECFF_ESPECIE_MOEDA, :ECFF_PARCELAR, :ECFF_MAX_PARCELAR)                                     ');
        SQL.Add(' matching (ECFF_EMPRESA, ECFF_ECF, ECFF_ID)                                                                            ');
        ParamByName('ECFF_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
        ParamByName('ECFF_ECF').AsInteger          := qryServidor.FieldByName('ECFF_ECF').AsInteger;
        ParamByName('ECFF_ID').AsInteger           := qryServidor.FieldByName('ECFF_ID').AsInteger;
        ParamByName('ECFF_INDICE').AsInteger       := qryServidor.FieldByName('ECFF_INDICE').AsInteger;
        ParamByName('ECFF_DESCRICAO').AsString     := qryServidor.FieldByName('ECFF_DESCRICAO').AsString;
        ParamByName('ECFF_TEF').AsString           := qryServidor.FieldByName('ECFF_TEF').AsString;
        ParamByName('ECFF_STATUS').AsString        := qryServidor.FieldByName('ECFF_STATUS').AsString;
        ParamByName('ECFF_PADRAO').AsString        := qryServidor.FieldByName('ECFF_PADRAO').AsString;
        ParamByName('ECFF_VINCULADO').AsString     := qryServidor.FieldByName('ECFF_VINCULADO').AsString;
        ParamByName('ECFF_ESPECIE_MOEDA').AsString := qryServidor.FieldByName('ECFF_ESPECIE_MOEDA').AsString;

        if (qryServidor.FieldByName('ECFF_PARCELAR').AsString = EmptyStr) then
          ParamByName('ECFF_PARCELAR').AsString      := 'N'
        else
          ParamByName('ECFF_PARCELAR').AsString      := qryServidor.FieldByName('ECFF_PARCELAR').AsString;

        if (qryServidor.FieldByName('ECFF_MAX_PARCELAR').AsString = EmptyStr) then
          ParamByName('ECFF_MAX_PARCELAR').AsString  := '1'
        else
          ParamByName('ECFF_MAX_PARCELAR').AsString  := qryServidor.FieldByName('ECFF_MAX_PARCELAR').AsString;

        ExecSQL;
      end;
      qryServidor.Next;
    end;
    if (DMBase.fdtrnsBaseLocal.Active) then
      DMBase.fdtrnsBaseLocal.CommitRetaining;
  end;
end;

function ImportaECFPermissoes() : Boolean;
var
  qryServidor, qryEstacao : TFDQuery;

begin
  qryServidor := TFDQuery.Create(nil);
  qryServidor.Connection := DMBase.fdconBase;
  qryServidor.Transaction := dmbase.fdtrnsBase;

  qryEstacao := TFDQuery.Create(nil);
  qryEstacao.Connection := DMBase.fdconBaseLocal;
  qryEstacao.Transaction := DMBase.fdtrnsBaseLocal;

  {Seleção dos campos de Permissoes do ECF a serem importados para a base local.}
  with qryServidor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                      ');
    SQL.Add('    tb_ecf_permissoes.per_empresa,          ');
    SQL.Add('    tb_ecf_permissoes.per_id,               ');
    SQL.Add('    tb_ecf_permissoes.per_status,           ');
    SQL.Add('    tb_ecf_permissoes.per_data_cadastro,    ');
    SQL.Add('    tb_ecf_permissoes.per_abrir_gaveta,     ');
    SQL.Add('    tb_ecf_permissoes.per_cancelar_item,    ');
    SQL.Add('    tb_ecf_permissoes.per_cancelar_cupom,   ');
    SQL.Add('    tb_ecf_permissoes.per_desconto_item,    ');
    SQL.Add('    tb_ecf_permissoes.per_desconto_cupom,   ');
    SQL.Add('    tb_ecf_permissoes.per_fechamento_caixa, ');
    SQL.Add('    tb_ecf_permissoes.per_leitura_x,        ');
    SQL.Add('    tb_ecf_permissoes.per_memoria_fiscal,   ');
    SQL.Add('    tb_ecf_permissoes.per_reducao_z,        ');
    SQL.Add('    tb_ecf_permissoes.per_sangria,          ');
    SQL.Add('    tb_ecf_permissoes.per_suprimento,       ');
    SQL.Add('    tb_ecf_permissoes.per_senha,            ');
    SQL.Add('    tb_ecf_permissoes.per_sair_sistema,     ');
    SQL.Add('    tb_ecf_permissoes.per_liberar_venda     ');
    SQL.Add('from tb_ecf_permissoes                      ');
    SQL.Add('where                                       ');
    SQL.Add('   (                                        ');
    SQL.Add('       (tb_ecf_permissoes.per_empresa = :per_empresa) ');
    SQL.Add('    )                                                   ');
    ParamByName('per_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    Open();
  end;

  if (qryServidor.RecordCount > 0) then
  begin
    qryServidor.First;

    while not qryServidor.Eof do
    begin
      with qryEstacao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_ECF_PERMISSOES (PER_EMPRESA, PER_ID, PER_STATUS, PER_DATA_CADASTRO, PER_ABRIR_GAVETA,         ');
        SQL.Add('                                         PER_CANCELAR_ITEM, PER_CANCELAR_CUPOM, PER_DESCONTO_ITEM, PER_DESCONTO_CUPOM, ');
        SQL.Add('                                         PER_FECHAMENTO_CAIXA, PER_LEITURA_X, PER_MEMORIA_FISCAL, PER_REDUCAO_Z,       ');
        SQL.Add('                                         PER_SANGRIA, PER_SUPRIMENTO, PER_SENHA, PER_SAIR_SISTEMA, PER_LIBERAR_VENDA)  ');
        SQL.Add('values (:PER_EMPRESA, :PER_ID, :PER_STATUS, :PER_DATA_CADASTRO, :PER_ABRIR_GAVETA, :PER_CANCELAR_ITEM,                 ');
        SQL.Add('        :PER_CANCELAR_CUPOM, :PER_DESCONTO_ITEM, :PER_DESCONTO_CUPOM, :PER_FECHAMENTO_CAIXA, :PER_LEITURA_X,           ');
        SQL.Add('        :PER_MEMORIA_FISCAL, :PER_REDUCAO_Z, :PER_SANGRIA, :PER_SUPRIMENTO, :PER_SENHA, :PER_SAIR_SISTEMA,             ');
        SQL.Add('        :PER_LIBERAR_VENDA)                                                                                            ');
        SQL.Add('matching (PER_EMPRESA, PER_ID, PER_SENHA)                                                                              ');
        ParamByName('PER_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
        ParamByName('PER_ID').AsInteger              := qryServidor.FieldByName('PER_ID').AsInteger;
        ParamByName('PER_STATUS').AsString           := qryServidor.FieldByName('PER_STATUS').AsString;
        ParamByName('PER_DATA_CADASTRO').AsDate      := qryServidor.FieldByName('PER_DATA_CADASTRO').AsDateTime;
        ParamByName('PER_ABRIR_GAVETA').AsString     := qryServidor.FieldByName('PER_ABRIR_GAVETA').AsString;
        ParamByName('PER_CANCELAR_ITEM').AsString    := qryServidor.FieldByName('PER_CANCELAR_ITEM').AsString;
        ParamByName('PER_CANCELAR_CUPOM').AsString   := qryServidor.FieldByName('PER_CANCELAR_CUPOM').AsString;
        ParamByName('PER_DESCONTO_ITEM').AsString    := qryServidor.FieldByName('PER_DESCONTO_ITEM').AsString;
        ParamByName('PER_DESCONTO_CUPOM').AsString   := qryServidor.FieldByName('PER_DESCONTO_CUPOM').AsString;
        ParamByName('PER_FECHAMENTO_CAIXA').AsString := qryServidor.FieldByName('PER_FECHAMENTO_CAIXA').AsString;
        ParamByName('PER_LEITURA_X').AsString        := qryServidor.FieldByName('PER_LEITURA_X').AsString;
        ParamByName('PER_MEMORIA_FISCAL').AsString   := qryServidor.FieldByName('PER_MEMORIA_FISCAL').AsString;
        ParamByName('PER_REDUCAO_Z').AsString        := qryServidor.FieldByName('PER_REDUCAO_Z').AsString;
        ParamByName('PER_SANGRIA').AsString          := qryServidor.FieldByName('PER_SANGRIA').AsString;
        ParamByName('PER_SUPRIMENTO').AsString       := qryServidor.FieldByName('PER_SUPRIMENTO').AsString;
        ParamByName('PER_SENHA').AsString            := qryServidor.FieldByName('PER_SENHA').AsString;
        ParamByName('PER_SAIR_SISTEMA').AsString     := qryServidor.FieldByName('PER_SAIR_SISTEMA').AsString;
        ParamByName('PER_LIBERAR_VENDA').AsString    := qryServidor.FieldByName('PER_LIBERAR_VENDA').AsString;
        ExecSQL;
      end;
      qryServidor.Next;
    end;
    if (DMBase.fdtrnsBaseLocal.Active) then
      DMBase.fdtrnsBaseLocal.CommitRetaining;
  end;
end;

function ImportaECFSoftHouse() : Boolean;
var
  qryServidor, qryEstacao : TFDQuery;

begin
  qryServidor := TFDQuery.Create(nil);
  qryServidor.Connection := DMBase.fdconBase;
  qryServidor.Transaction := dmbase.fdtrnsBase;

  qryEstacao := TFDQuery.Create(nil);
  qryEstacao.Connection := DMBase.fdconBaseLocal;
  qryEstacao.Transaction := DMBase.fdtrnsBaseLocal;

  {Seleção dos campos de SoftHouse a serem importados para a base local.}
  with qryServidor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                      ');
    SQL.Add('    tb_ecf_soft_house.sft_empresa,          ');
    SQL.Add('    tb_ecf_soft_house.sft_id,               ');
    SQL.Add('    tb_ecf_soft_house.sft_razao_social,     ');
    SQL.Add('    tb_ecf_soft_house.sft_fantasia,         ');
    SQL.Add('    tb_ecf_soft_house.sft_endereco,         ');
    SQL.Add('    tb_ecf_soft_house.sft_numero,           ');
    SQL.Add('    tb_ecf_soft_house.sft_complemento,      ');
    SQL.Add('    tb_ecf_soft_house.sft_bairro,           ');
    SQL.Add('    tb_ecf_soft_house.sft_cidade,           ');
    SQL.Add('    tb_ecf_soft_house.sft_cep,              ');
    SQL.Add('    tb_ecf_soft_house.sft_contato,          ');
    SQL.Add('    tb_ecf_soft_house.sft_cnpj,             ');
    SQL.Add('    tb_ecf_soft_house.sft_ie,               ');
    SQL.Add('    tb_ecf_soft_house.sft_im,               ');
    SQL.Add('    tb_ecf_soft_house.sft_telefone,         ');
    SQL.Add('    tb_ecf_soft_house.sft_email,            ');
    SQL.Add('    tb_ecf_soft_house.sft_paf_nome,         ');
    SQL.Add('    tb_ecf_soft_house.sft_paf_md5,          ');
    SQL.Add('    tb_ecf_soft_house.sft_paf_er,           ');
    SQL.Add('    tb_ecf_soft_house.sft_paf_numero_laudo, ');
    SQL.Add('    tb_ecf_soft_house.sft_paf_versao_er,    ');
    SQL.Add('    tb_ecf_soft_house.sft_paf_nome_exe,     ');
    SQL.Add('    tb_ecf_soft_house.sft_paf_versao_exe,   ');
    SQL.Add('    tb_ecf_soft_house.sft_paf_linguagem,    ');
    SQL.Add('    tb_ecf_soft_house.sft_paf_banco_dados,  ');
    SQL.Add('    tb_ecf_soft_house.sft_paf_so            ');
    SQL.Add('from tb_ecf_soft_house                      ');
    SQL.Add('where                                       ');
    SQL.Add('   (                                        ');
    SQL.Add('       (tb_ecf_soft_house.sft_empresa = :sft_empresa)   ');
    SQL.Add('    )                                                   ');
    ParamByName('sft_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    Open();
  end;

  if (qryServidor.RecordCount > 0) then
  begin
    qryServidor.First;

    while not qryServidor.Eof do
    begin
      with qryEstacao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_ECF_SOFT_HOUSE (SFT_EMPRESA, SFT_ID, SFT_RAZAO_SOCIAL, SFT_FANTASIA, SFT_ENDERECO, SFT_NUMERO,  ');
        SQL.Add('                                         SFT_COMPLEMENTO, SFT_BAIRRO, SFT_CIDADE, SFT_CEP, SFT_CONTATO, SFT_CNPJ,        ');
        SQL.Add('                                         SFT_IE, SFT_IM, SFT_TELEFONE, SFT_EMAIL, SFT_PAF_NOME, SFT_PAF_MD5, SFT_PAF_ER, ');
        SQL.Add('                                         SFT_PAF_NUMERO_LAUDO, SFT_PAF_VERSAO_ER, SFT_PAF_NOME_EXE, SFT_PAF_VERSAO_EXE,  ');
        SQL.Add('                                         SFT_PAF_LINGUAGEM, SFT_PAF_BANCO_DADOS, SFT_PAF_SO)                             ');
        SQL.Add('values (:SFT_EMPRESA, :SFT_ID, :SFT_RAZAO_SOCIAL, :SFT_FANTASIA, :SFT_ENDERECO, :SFT_NUMERO, :SFT_COMPLEMENTO,           ');
        SQL.Add('        :SFT_BAIRRO, :SFT_CIDADE, :SFT_CEP, :SFT_CONTATO, :SFT_CNPJ, :SFT_IE, :SFT_IM, :SFT_TELEFONE, :SFT_EMAIL,        ');
        SQL.Add('        :SFT_PAF_NOME, :SFT_PAF_MD5, :SFT_PAF_ER, :SFT_PAF_NUMERO_LAUDO, :SFT_PAF_VERSAO_ER, :SFT_PAF_NOME_EXE,          ');
        SQL.Add('        :SFT_PAF_VERSAO_EXE, :SFT_PAF_LINGUAGEM, :SFT_PAF_BANCO_DADOS, :SFT_PAF_SO)                                      ');
        SQL.Add('matching (SFT_EMPRESA, SFT_ID)                                                                                           ');
        ParamByName('SFT_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
        ParamByName('SFT_ID').AsInteger              := qryServidor.FieldByName('SFT_ID').AsInteger;
        ParamByName('SFT_RAZAO_SOCIAL').AsString     := qryServidor.FieldByName('SFT_RAZAO_SOCIAL').AsString;
        ParamByName('SFT_FANTASIA').AsString         := qryServidor.FieldByName('SFT_FANTASIA').AsString;
        ParamByName('SFT_ENDERECO').AsString         := qryServidor.FieldByName('SFT_ENDERECO').AsString;
        ParamByName('SFT_NUMERO').AsString           := qryServidor.FieldByName('SFT_NUMERO').AsString;
        ParamByName('SFT_COMPLEMENTO').AsString      := qryServidor.FieldByName('SFT_COMPLEMENTO').AsString;
        ParamByName('SFT_BAIRRO').AsString           := qryServidor.FieldByName('SFT_BAIRRO').AsString;
        ParamByName('SFT_CIDADE').AsInteger          := qryServidor.FieldByName('SFT_CIDADE').AsInteger;
        ParamByName('SFT_CEP').AsString              := qryServidor.FieldByName('SFT_CEP').AsString;
        ParamByName('SFT_CONTATO').AsString          := qryServidor.FieldByName('SFT_CONTATO').AsString;
        ParamByName('SFT_CNPJ').AsString             := qryServidor.FieldByName('SFT_CNPJ').AsString;
        ParamByName('SFT_IE').AsString               := qryServidor.FieldByName('SFT_IE').AsString;
        ParamByName('SFT_IM').AsString               := qryServidor.FieldByName('SFT_IM').AsString;
        ParamByName('SFT_TELEFONE').AsString         := qryServidor.FieldByName('SFT_TELEFONE').AsString;
        ParamByName('SFT_EMAIL').AsString            := qryServidor.FieldByName('SFT_EMAIL').AsString;
        ParamByName('SFT_PAF_NOME').AsString         := qryServidor.FieldByName('SFT_PAF_NOME').AsString;
        ParamByName('SFT_PAF_MD5').AsString          := qryServidor.FieldByName('SFT_PAF_MD5').AsString;
        ParamByName('SFT_PAF_ER').AsString           := qryServidor.FieldByName('SFT_PAF_ER').AsString;
        ParamByName('SFT_PAF_NUMERO_LAUDO').AsString := qryServidor.FieldByName('SFT_PAF_NUMERO_LAUDO').AsString;
        ParamByName('SFT_PAF_VERSAO_ER').AsString    := qryServidor.FieldByName('SFT_PAF_VERSAO_ER').AsString;
        ParamByName('SFT_PAF_NOME_EXE').AsString     := qryServidor.FieldByName('SFT_PAF_NOME_EXE').AsString;
        ParamByName('SFT_PAF_VERSAO_EXE').AsString   := qryServidor.FieldByName('SFT_PAF_VERSAO_EXE').AsString;
        ParamByName('SFT_PAF_LINGUAGEM').AsString    := qryServidor.FieldByName('SFT_PAF_LINGUAGEM').AsString;
        ParamByName('SFT_PAF_BANCO_DADOS').AsString  := qryServidor.FieldByName('SFT_PAF_BANCO_DADOS').AsString;
        ParamByName('SFT_PAF_SO').AsString           := qryServidor.FieldByName('SFT_PAF_SO').AsString;
        ExecSQL;
      end;
      qryServidor.Next;
    end;
    if (DMBase.fdtrnsBaseLocal.Active) then
      DMBase.fdtrnsBaseLocal.CommitRetaining;
  end;
end;

function ImportaECFUnidadeFracionado() : Boolean;
var
  qryServidor, qryEstacao : TFDQuery;

begin
  qryServidor := TFDQuery.Create(nil);
  qryServidor.Connection := DMBase.fdconBase;
  qryServidor.Transaction := dmbase.fdtrnsBase;

  qryEstacao := TFDQuery.Create(nil);
  qryEstacao.Connection := DMBase.fdconBaseLocal;
  qryEstacao.Transaction := DMBase.fdtrnsBaseLocal;

  {Seleção dos campos de Unidades Fracionadas do ECF a serem importados para a base local.}
  with qryServidor do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                      ');
    SQL.Add('    tb_ecf_un_fracionado.unf_empresa,       ');
    SQL.Add('    tb_ecf_un_fracionado.unf_ecf,           ');
    SQL.Add('    tb_ecf_un_fracionado.unf_unidade        ');
    SQL.Add('from tb_ecf_un_fracionado                   ');
    SQL.Add('where                                       ');
    SQL.Add('   (                                        ');
    SQL.Add('       (tb_ecf_un_fracionado.unf_empresa = :unf_empresa) ');
    SQL.Add('    )                                                    ');
    ParamByName('unf_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    Open();
  end;

  if (qryServidor.RecordCount > 0) then
  begin
    qryServidor.First;

    while not qryServidor.Eof do
    begin
      with qryEstacao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_ECF_UN_FRACIONADO (UNF_EMPRESA, UNF_ECF, UNF_UNIDADE) ');
        SQL.Add('values (:UNF_EMPRESA, :UNF_ECF, :UNF_UNIDADE)                                  ');
        SQL.Add('matching (UNF_EMPRESA, UNF_ECF, UNF_UNIDADE)                                   ');
        ParamByName('UNF_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        ParamByName('UNF_ECF').AsInteger     := qryServidor.FieldByName('UNF_ECF').AsInteger;
        ParamByName('UNF_UNIDADE').AsString  := qryServidor.FieldByName('UNF_UNIDADE').AsString;
        ExecSQL;
      end;
      qryServidor.Next;
    end;
    if (DMBase.fdtrnsBaseLocal.Active) then
      DMBase.fdtrnsBaseLocal.CommitRetaining;
  end;
end;

function ConectarBaseLocal() : Boolean;
begin
  try
    DMBase.fdconBaseLocal.Connected := False;
    DMBase.fdconBaseLocal.Connected := True;
  finally
    Result := DMBase.fdconBaseLocal.Connected;
  end;
end;

function TestarConexaoServidor() : Boolean;
var
  ArquivoINI: TIniFile;
begin
  if not (DMBase.fdconBase.Connected) then
  begin
    if MessageDlg('NÃO FOI POSSÍVEL ESTABELECER CONEXÃO COM O SERVIDOR.' +
      #13#10 + 'CONFIRME PARA ENCERRAR O SISTEMA OU CANCELE PARA AGUARDAR.',  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Active) and (DMCupomFiscal.fdqryTB_CUPOM_FISCAL.RecordCount > 0) then
      begin
        ArquivoINI := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'PDV.INI');
        try
          ArquivoINI.WriteString('BASE', 'CUPOM', DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_CUPOM_FISCAL.AsString);
          MessageDlg('O SISTEMA SERÁ FINALIZADO!',  mtInformation, [mbOK], 0);
        finally
          ArquivoINI.Free;
          Result := False;
        end;
      end;
      Application.Terminate;
    end;
  end
  else
    Result := True;
end;

function AtualizarTabelasBaseLocal : Boolean;
var
  ArquivoINI: TIniFile;
  ModoLocal : string;
begin
  try
    try
      ArquivoINI := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'PDV.INI');
      ModoLocal  := ArquivoINI.ReadString('BASE', 'LOCAL', ModoLocal);

      // ATENÇÃO!!!
      {A importação deverá ser realizada na ordem abaixo. A alteração na ordem de importação
       impossibilitará o processo gerando diversos erros devido a dependências de tabelas no BD.}

      if (ConectarBaseLocal) and (ModoLocal = 'N') then
      begin
        try
          ImportaClienteGrupo;
          ImportaCliente;
          ImportaMarca;
          ImportaGrupo;
          ImportaSubGrupo;
          ImportaProdutoUnidade;
          ImportaProduto;
          ImportaProdutoTributo;
          ImportaECFSoftHouse;
          ImportaECF;
          ImportaECFAliquota;
          ImportaECFFormaPagamento;
          ImportaECFPermissoes;
          ImportaECFUnidadeFracionado;
        finally
          if (DMBase.fdtrnsBaseLocal.Active) then
            DMBase.fdtrnsBaseLocal.Commit;
        end;
        Result := True;
      end;
    except
      Result := False;
    end;
  finally
    DMBase.fdconBaseLocal.Connected := False;
  end;
end;

end.
