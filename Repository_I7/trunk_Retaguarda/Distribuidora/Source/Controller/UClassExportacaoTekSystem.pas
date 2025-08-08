unit UClassExportacaoTekSystem;

interface

  uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, System.StrUtils,
       System.IniFiles, System.SysUtils, Forms;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AtualizarDadosGeracao();

  procedure AbrirQueryNotasFiscais(pTipoNF: string);
  procedure AbrirQueryNotasFiscaisInutilizadas();
  procedure AbrirQueryNotasFiscaisInfCompl(pID: integer);
  procedure AbrirQueryDetalhes(pID: integer);
  procedure AbrirQueryNotasFiscaisItens(pID: integer);
  procedure AbrirQueryNotasFiscaisPgtoEnt(pID: integer);
  procedure AbrirQueryNotasFiscaisPgtoSai(pID, pPedido: integer; pOrigem: string);
  procedure AbrirQueryParticipantes(pTipoNF: string);
  procedure AbrirQueryProdutos(pTipoNF: string);

  procedure GerarArquivo(pCaminho, pTipoNF: string; pDtInicial, pDtFinal: TDate; pNF: Integer);

  procedure GravarConfigExportacao(pCaminho: string);
  procedure LerConfigExportacao();
  procedure TXTCriarArquivo();
  procedure TXTEscreverLinhaArquivo(pLinha: string);
  procedure TXTFecharArquivo();
  function DeleteChar(const Ch: Char; const S: string): string;

  //Corpo do Arquivo
  procedure GerarArquivoCabecalho();
  procedure GerarArquivoNotasFiscais(pTipoNF: string);
  procedure GerarArquivoInformacoesComplementares(pID: Integer);
  procedure GerarArquivoDetalhes(pID: Integer; pDtEmissao, pModelo, pEspecie, pSerie, pSubSerie, pNumero, pCNPJ: string);
  procedure GerarArquivoNotasFiscaisItens(pID: Integer);
  procedure GerarArquivoNotasFiscaisPgtoEntrada(pID: Integer; pNumero, pDtEmissao: string);
  procedure GerarArquivoNotasFiscaisPgtoSaida(pID, pPedido: Integer; pOrigem, pNumero, pDtEmissao: string);

  procedure GerarArquivoParticipantes(pTipoNF: string);
  procedure GerarArquivoProdutos(pTipoNF: string);

  function VerificaNFeInutilizada(pNF: Integer): Boolean;

  var
    QryAnterior, QryNovo: TFDQuery;
    ArqTxt: TextFile;
    vNomeArquivo: string;
    pDataInicial, pDataFinal: TDate;
    pNumero: Integer;

implementation

uses UDMExportacaoTekSystem, UClassAuditoria, UManExportacaoTekSystem, UClassFornecedor, UClassCliente;

procedure AbrirQueryLista;
begin
  DMExportacaoTekSystem.fdqryLISTA_EXPORTACAO.Close;
  DMExportacaoTekSystem.fdqryLISTA_EXPORTACAO.ParamByName('pets_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMExportacaoTekSystem.fdqryLISTA_EXPORTACAO.Open();
end;

procedure FecharQueryLista;
begin
  DMExportacaoTekSystem.fdqryLISTA_EXPORTACAO.Close;
  if (DMExportacaoTekSystem.fdtrnsExportacaoTK.Active) then
    DMExportacaoTekSystem.fdtrnsExportacaoTK.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMExportacaoTekSystem.fdqryTB_EXPORTACAO.Close;
  DMExportacaoTekSystem.fdqryTB_EXPORTACAO.ParamByName('pets_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMExportacaoTekSystem.fdqryTB_EXPORTACAO.ParamByName('pets_id').AsInteger := pAbertura.pInteger01;
  DMExportacaoTekSystem.fdqryTB_EXPORTACAO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vExporID, vExporNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vExporID   := DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_ID.AsString;
    vExporNome := 'DATA EXPORTAÇÃO: ' + DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_DATA_GERACAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMExportacaoTekSystem.fdqryTB_EXPORTACAO.State in [dsEdit, dsInsert]) then
        DMExportacaoTekSystem.fdqryTB_EXPORTACAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMExportacaoTekSystem.fdqryTB_EXPORTACAO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMExportacaoTekSystem.fdqryTB_EXPORTACAO;
      UClassAuditoria.AuditarQuery('TB_EXPORTACAO_TEK_SYSTEM', 'EXPORTAÇÃO CONTABILIADE', vExporID, vExporNome, Acao, getNow, QryAnterior, QryNovo, DMExportacaoTekSystem.fdtrnsExportacaoTK, TGlobal.GetInstance.UsuId);
    end;
    if (DMExportacaoTekSystem.fdtrnsExportacaoTK.Active) then
      DMExportacaoTekSystem.fdtrnsExportacaoTK.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMExportacaoTekSystem.fdqryTB_EXPORTACAO.State in [dsEdit]) then
      DMExportacaoTekSystem.fdqryTB_EXPORTACAO.Cancel;
    if (DMExportacaoTekSystem.fdtrnsExportacaoTK.Active) then
      DMExportacaoTekSystem.fdtrnsExportacaoTK.Rollback;
  end;
  DMExportacaoTekSystem.fdqryTB_EXPORTACAO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMExportacaoTekSystem.fdtrnsExportacaoTK.StartTransaction;
  DMExportacaoTekSystem.fdqryTB_EXPORTACAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMExportacaoTekSystem.fdqryTB_EXPORTACAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_EMPRESA.AsInteger       := TGlobal.GetInstance.EmpId;
    DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_TIPO.AsString           := 'T';
    DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_ID.AsInteger            := TGlobal.GetInstance.proximoID('TB_EXPORTACAO_TEK_SYSTEM');
    DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_USUARIO.AsInteger       := TGlobal.GetInstance.UsuId;
    DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_ARQUIVO.AsString        := 'N';

    UClassExportacaoTekSystem.LerConfigExportacao();

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMExportacaoTekSystem.fdtrnsExportacaoTK;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMExportacaoTekSystem.fdqryTB_EXPORTACAO.SQL.Text;
    QryAnterior.ParamByName('pets_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pets_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMExportacaoTekSystem.fdqryTB_EXPORTACAO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQueryNotasFiscais(pTipoNF: string);
begin
  DMExportacaoTekSystem.fdqryLISTA_NF.Close;
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Clear;
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add(' select                                                                                                                                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_empresa,                                                                                                                                                         ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_id,                                                                                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_entrada_saida,                                                                                                                                                   ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_modelo,                                                                                                                                                          ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_serie,                                                                                                                                                           ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_subserie,                                                                                                                                                        ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_finalidade,                                                                                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_numero,                                                                                                                                                          ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    case tb_nota_fiscal.nf_entrada_saida when ''E'' then tb_nota_fiscal.nf_dt_emissao                                                                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                         when ''S'' then tb_nota_fiscal.nf_data_saida                                                                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    end as nf_data_entrada_saida,                                                                                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    case tb_nota_fiscal.nf_entrada_saida when ''E'' then tb_nota_fiscal.nf_data_saida                                                                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                         when ''S'' then tb_nota_fiscal.nf_dt_emissao                                                                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    end as nf_dt_emissao,                                                                                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_dt_lancamento,                                                                                                                                                   ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_natureza_operacao,                                                                                                                                               ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_pedido_venda,                                                                                                                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_data_saida,                                                                                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_hora_saida,                                                                                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_cliente,                                                                                                                                                         ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_fornecedor,                                                                                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_volume,                                                                                                                                                          ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_especie,                                                                                                                                                         ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_marca,                                                                                                                                                           ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_numeracao,                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_peso_liquido,                                                                                                                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_peso_bruto,                                                                                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_transportador,                                                                                                                                                   ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_placa,                                                                                                                                                           ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_tipo_frete,                                                                                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_forma_pagto,                                                                                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_dados_adicionais,                                                                                                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_valor_bc_icms_frete,                                                                                                                                             ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_valor_icms_frete,                                                                                                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_valor_produtos,                                                                                                                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_valor_bc_icms,                                                                                                                                                   ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_valor_icms,                                                                                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_valor_bc_st,                                                                                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_valor_st,                                                                                                                                                        ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_valor_bc_ipi,                                                                                                                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_valor_ipi,                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_valor_despesas,                                                                                                                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_valor_desconto,                                                                                                                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_valor_frete,                                                                                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_valor_seguro,                                                                                                                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_valor_total,                                                                                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal_nfe.nfe_caminho_pdf,                                                                                                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal_nfe.nfe_cod_retorno,                                                                                                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    case tb_cliente.cli_regime when ''1'' then ''ME''                                                                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                               when ''2'' then ''EPP''                                                                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    end as nf_regime_destinatario,                                                                                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_rsocial_nome                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_rsocial_nome                                                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         end as nf_nome_destinatario,                                                                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_cnpj_cpf                                                                                         ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_cnpj_cpf                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         end as nf_cnpj_cpf_destinatario,                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_ie_rg                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_ie_rg                                                                                         ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         end as nf_ie_rg_destinatario,                                                                                                 ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_tipo_pessoa                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_tipo_pessoa                                                                                   ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         end as nf_tipo_destinatario,                                                                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_endereco                                                                                         ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_endereco                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         end as nf_endereco_destinatario,                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_bairro                                                                                           ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_bairro                                                                                        ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         end as nf_bairro_destinatario,                                                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cidade_cli.cid_nome                                                                                          ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         when ''F'' then tb_cidade_for.cid_nome                                                                                          ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         end as nf_cidade_destinatario,                                                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_estado_cli.est_sigla                                                                                         ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         when ''F'' then tb_estado_for.est_sigla                                                                                         ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         end as nf_uf_estado_destinatario,                                                                                             ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cidade_cli.cid_codigo_municipio                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         when ''F'' then tb_cidade_for.cid_codigo_municipio                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         end as nf_cod_cidade_destinatario,                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_cep                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_cep                                                                                           ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         end as nf_cep_destinatario,                                                                                                   ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_telefone                                                                                         ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_telefone                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                         end as nf_telefone_destinatario,                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    case tb_nota_fiscal.nf_entrada_saida when ''E'' then ''N''                                                                                                                             ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('                                         when ''S'' then ''''                                                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    end as nf_classificacao_destinatario,                                                                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_nota_fiscal.nf_status,                                                                                                                                                          ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_natureza_operacao.nop_descricao_nf,                                                                                                                                             ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    (select first 1                                                                                                                                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('        tb_nota_fiscal_item.nfi_cfop                                                                                                                                                   ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    from tb_nota_fiscal_item                                                                                                                                                           ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    where                                                                                                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('          (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa)                                                                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('       and                                                                                                                                                                             ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('          (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)                                                                                                                 ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('      ) as nop_cfop,                                                                                                                                                                   ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_natureza_operacao.nop_emitir_receber,                                                                                                                                           ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_transportador.transp_rsocial_nome,                                                                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_transportador.transp_cpf_cnpj,                                                                                                                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_transportador.transp_placa,                                                                                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_transportador.transp_placa_uf,                                                                                                                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_transportador.transp_tipo_pessoa,                                                                                                                                               ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_transportador.transp_ie_rg,                                                                                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_transportador.transp_endereco,                                                                                                                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_transportador.transp_bairro,                                                                                                                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    (tb_cidade_tra.cid_nome) as transp_cid_nome,                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    (tb_cidade_tra.cid_codigo_municipio) as transp_cid_codigo,                                                                                                                         ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    (tb_estado_tra.est_sigla) as transp_est_sigla,                                                                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_transportador.transp_cep,                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_transportador.transp_telefone,                                                                                                                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    tb_forma_pagto.fpg_nota_fiscal                                                                                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add(' from tb_nota_fiscal                                                                                                                                                                   ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_cliente.cli_id)                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa = tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = tb_fornecedor.for_id)                                  ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id)      ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal)                   ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('   left outer join tb_forma_pagto on (tb_nota_fiscal.nf_empresa = tb_forma_pagto.fpg_empresa) and (tb_nota_fiscal.nf_forma_pagto = tb_forma_pagto.fpg_id)                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('   left outer join tb_transportador on (tb_nota_fiscal.nf_transportador = tb_transportador.transp_id)                                                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('   left outer join tb_cidade tb_cidade_cli on (tb_cliente.cli_cidade = tb_cidade_cli.cid_id)                                                                                           ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('   left outer join tb_estado tb_estado_cli on (tb_cidade_cli.cid_estado = tb_estado_cli.est_id)                                                                                        ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('   left outer join tb_cidade tb_cidade_for on (tb_cliente.cli_cidade = tb_cidade_for.cid_id)                                                                                           ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid_estado = tb_estado_for.est_id)                                                                                        ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('   left outer join tb_cidade tb_cidade_tra on (tb_transportador.transp_cidade = tb_cidade_tra.cid_id)                                                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('   left outer join tb_estado tb_estado_tra on (tb_cidade_tra.cid_estado = tb_estado_tra.est_id)                                                                                        ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add(' where                                                                                                                                                                                 ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    (                                                                                                                                                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('       (tb_nota_fiscal.nf_empresa =  :nf_empresa)                                                                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    and                                                                                                                                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('       (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :data_final)                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    and                                                                                                                                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('       ((tb_natureza_operacao.nop_emitir_receber = ''R'')                                                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    or                                                                                                                                                                                 ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('       ((tb_natureza_operacao.nop_emitir_receber = ''E'')                                                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    and                                                                                                                                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('       ((tb_nota_fiscal.nf_status = ''T'')                                                                                                                                             ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    or                                                                                                                                                                                 ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('       (tb_nota_fiscal.nf_status = ''E'')                                                                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    or                                                                                                                                                                                 ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('       (tb_nota_fiscal.nf_status = ''N'')                                                                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    or                                                                                                                                                                                 ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('       (tb_nota_fiscal.nf_status = ''C''))))                                                                                                                                           ');

  if (pTipoNF <> 'T')  then
  begin
    DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    and                                                                                                                                                                                ');
    DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('       (tb_nota_fiscal.nf_entrada_saida = :Tipo_NF)                                                                                                                                    ');
    DMExportacaoTekSystem.fdqryLISTA_NF.ParamByName('Tipo_NF').AsString := pTipoNF;
  end;

  if (pNumero > 0) then
  begin
    DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    and                                                                                                                                                                                ');
    DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('       (tb_nota_fiscal.nf_numero = :nf_numero)                                                                                                                                      ');
    DMExportacaoTekSystem.fdqryLISTA_NF.ParamByName('nf_numero').AsInteger := pNumero;
  end;

  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add('    )                                                                                                                                                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Add(' order by tb_nota_fiscal.nf_entrada_saida desc, nf_dt_emissao, tb_nota_fiscal.nf_id                                                                                                    ');

  DMExportacaoTekSystem.fdqryLISTA_NF.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMExportacaoTekSystem.fdqryLISTA_NF.ParamByName('data_inicial').AsDate := pDataInicial;
  DMExportacaoTekSystem.fdqryLISTA_NF.ParamByName('data_final').AsDate := pDataFinal;

//raise Exception.Create(DMExportacaoTekSystem.fdqryLISTA_NF.SQL.Text);

  DMExportacaoTekSystem.fdqryLISTA_NF.Open();
end;

procedure AbrirQueryNotasFiscaisInutilizadas();
begin
  DMExportacaoTekSystem.fdqryLISTA_INUTILIZADA.Close;
  DMExportacaoTekSystem.fdqryLISTA_INUTILIZADA.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMExportacaoTekSystem.fdqryLISTA_INUTILIZADA.ParamByName('data_inicial').AsDate := pDataInicial;
  DMExportacaoTekSystem.fdqryLISTA_INUTILIZADA.ParamByName('data_final').AsDate := pDataFinal;
  DMExportacaoTekSystem.fdqryLISTA_INUTILIZADA.Open();
end;

procedure AbrirQueryNotasFiscaisInfCompl(pID: integer);
begin
  DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPL.Close;
  DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPL.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPL.ParamByName('nf_id').AsInteger := pID;
  DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPL.Open();
end;

procedure AbrirQueryDetalhes(pID: integer);
begin
  DMExportacaoTekSystem.fdqryLISTA_NF_DETALHES.Close;
  DMExportacaoTekSystem.fdqryLISTA_NF_DETALHES.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMExportacaoTekSystem.fdqryLISTA_NF_DETALHES.ParamByName('nf_id').AsInteger := pID;
  DMExportacaoTekSystem.fdqryLISTA_NF_DETALHES.Open();
end;

procedure AbrirQueryNotasFiscaisItens(pID: integer);
begin
  DMExportacaoTekSystem.fdqryLISTA_NF_ITENS.Close;
  DMExportacaoTekSystem.fdqryLISTA_NF_ITENS.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMExportacaoTekSystem.fdqryLISTA_NF_ITENS.ParamByName('nf_id').AsInteger := pID;
  DMExportacaoTekSystem.fdqryLISTA_NF_ITENS.Open();
end;

procedure AbrirQueryNotasFiscaisPgtoEnt(pID: integer);
begin
  DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_ENT.Close;
  DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_ENT.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_ENT.ParamByName('nf_id').AsInteger := pID;
  DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_ENT.Open();
end;

procedure AbrirQueryNotasFiscaisPgtoSai(pID, pPedido: integer; pOrigem: string);
begin
  DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_SAI.Close();
  DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_SAI.ParamByName('rec_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
  DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_SAI.ParamByName('rec_nota_fiscal').AsInteger := pID;
  DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_SAI.ParamByName('origem').AsString           := pOrigem;
  DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_SAI.ParamByName('id_origem').AsInteger       := pPedido;
  DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_SAI.Open();
end;

procedure AbrirQueryParticipantes(pTipoNF: string);
begin
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.Close;
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Clear;
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add(' select distinct                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    tb_natureza_operacao.nop_destinatario_remetente,                                                                        ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_id                                  ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_id                               ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         end as Dest_Id,                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_rsocial_nome                        ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_rsocial_nome                     ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         end as Dest_Nome,                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_tipo_pessoa                         ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_tipo_pessoa                      ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         end as Dest_Tipo_Pessoa,                                           ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_cnpj_cpf                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_cnpj_cpf                         ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         end as Dest_Cnpj_Cpf,                                              ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_ie_rg                               ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_ie_rg                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         end as Dest_IE_RG,                                                 ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_endereco                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_endereco                         ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         end as Dest_Endereco,                                              ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_complemento                         ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_complemento                      ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         end as Dest_Complemento,                                           ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_numero                              ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_numero                           ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         end as Dest_Numero,                                                ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_bairro                              ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_bairro                           ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         end as Dest_Bairro,                                                ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cidade.cid_codigo_municipio                     ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         when ''F'' then tb_cidade_for.cid_codigo_municipio                 ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         end as Dest_Cod_Municipio,                                         ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_cep                                 ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_cep                              ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         end as Dest_CEP,                                                   ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_telefone                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_telefone                         ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         end as Dest_Telefone,                                              ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cidade.cid_nome                                 ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         when ''F'' then tb_cidade_for.cid_nome                             ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         end as cid_nome,                                                   ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_estado.est_sigla                                ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         when ''F'' then tb_estado_for.est_sigla                            ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                         end as est_sigla                                                   ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add(' From tb_nota_fiscal                                                                                                        ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_cliente.cli_id) ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                                                                 ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa = tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = tb_fornecedor.for_id) ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for_cidade = tb_cidade_for.cid_id)                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid_estado = tb_estado_for.est_id)                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add(' Where                                                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('   (                                                                                                                        ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('      (tb_nota_fiscal.nf_empresa = :nf_empresa)                                                                             ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    and                                                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :data_final)                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    and                                                                                                                                                                               ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('      ((tb_nota_fiscal.nf_status = ''T'')                                                                                                                                             ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    or                                                                                                                                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('      (tb_nota_fiscal.nf_status = ''E'')                                                                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    or                                                                                                                                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('      (tb_nota_fiscal.nf_status = ''N'')                                                                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    or                                                                                                                                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('      (tb_nota_fiscal.nf_status = ''C'')                                                                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    or                                                                                                                                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('      (tb_natureza_operacao.nop_emitir_receber = ''R''))                                                                                                                              ');
  if (pTipoNF <> 'T')  then
  begin
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                          and                                                                                             ');
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                            (tb_nota_fiscal.nf_entrada_saida = :Tipo_NF)                                                  ');
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.ParamByName('Tipo_NF').AsString := pTipoNF;
  end;

  if (pNumero > 0) then
  begin
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                          and                                                                                             ');
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                            (tb_nota_fiscal.nf_numero = :nf_numero)                                                       ');
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.ParamByName('nf_numero').AsInteger := pNumero
  end
  else
  begin
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('    and                                                                                                                     ');
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('      (select                                                                                                               ');
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('            Count(tb_nota_fiscal_item.nfi_nota_fiscal)                                                                      ');
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('        from tb_nota_fiscal_item                                                                                            ');
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('        where                                                                                                               ');
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('           (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)                                                                  ');
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('           and                                                                                                              ');
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('           (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)                                                     ');
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('                                                                                                                            ');
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('      ) > 0                                                                                                                 ');
  end;

  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add('   )                                                                                                                        ');
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Add(' Order by tb_nota_fiscal.nf_id                                                                                              ');

  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.ParamByName('data_inicial').AsDate := pDataInicial;
  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.ParamByName('data_final').AsDate := pDataFinal;

  //raise Exception.Create(DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.SQL.Text);

  DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.Open();

  DMExportacaoTekSystem.fdqryLISTA_TRANSP.Close;
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Clear;
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add(' select distinct                                                                                                                                                         ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('    tb_transportador.transp_cpf_cnpj,                                                                                                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('    tb_transportador.transp_ie_rg,                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('    tb_transportador.transp_rsocial_nome,                                                                                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('    tb_transportador.transp_endereco,                                                                                                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('    tb_transportador.transp_bairro,                                                                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('    tb_cidade_trans.cid_nome as trans_cid_nome,                                                                                                                          ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('    tb_estado_trans.est_sigla as trans_est_sigla,                                                                                                                        ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('    tb_cidade_trans.cid_codigo_municipio as trans_cid_cod_municipio,                                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('    tb_transportador.transp_cep,                                                                                                                                         ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('    tb_transportador.transp_telefone,                                                                                                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('    tb_transportador.transp_numero,                                                                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('    tb_transportador.transp_complemento                                                                                                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add(' From tb_nota_fiscal                                                                                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('   left outer join tb_transportador on (tb_nota_fiscal.nf_empresa = tb_transportador.transp_empresa) and (tb_nota_fiscal.nf_transportador = tb_transportador.transp_id)  ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('   left outer join tb_cidade tb_cidade_trans on (tb_transportador.transp_cidade = tb_cidade_trans.cid_id)                                                                ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('   left outer join tb_estado tb_estado_trans on (tb_cidade_trans.cid_estado = tb_estado_trans.est_id)                                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add(' Where                                                                                                                                                                   ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('   (                                                                                                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('      (tb_nota_fiscal.nf_empresa = :nf_empresa)                                                                                                                          ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('    and                                                                                                                                                                  ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('      (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :data_final)                                                                                               ');

  if (pTipoNF <> 'T')  then
  begin
    DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('                          and                                                                                             ');
    DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('                            (tb_nota_fiscal.nf_entrada_saida = :Tipo_NF)                                                  ');
    DMExportacaoTekSystem.fdqryLISTA_TRANSP.ParamByName('Tipo_NF').AsString := pTipoNF;
  end;

  if (pNumero > 0)  then
  begin
    DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('                          and                                                                                             ');
    DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('                            (tb_nota_fiscal.nf_numero = :nf_numero)                                                       ');
    DMExportacaoTekSystem.fdqryLISTA_TRANSP.ParamByName('nf_numero').AsInteger := pNumero;
  end
  else
  begin
    DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('    and                                                                                                                                                                  ');
    DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('      (select                                                                                                                                                            ');
    DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('            Count(tb_nota_fiscal_item.nfi_nota_fiscal)                                                                                                                   ');
    DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('        from tb_nota_fiscal_item                                                                                                                                         ');
    DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('        where                                                                                                                                                            ');
    DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('           (tb_nota_fiscal_item.nfi_empresa = :nf_empresa)                                                                                                               ');
    DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('           and                                                                                                                                                           ');
    DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('           (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)                                                                                                  ');
    DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('      ) > 0                                                                                                                                                              ');
  end;

  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add('   )                                                                                                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.SQL.Add(' Order by tb_nota_fiscal.nf_id                                                                                                                                           ');

  DMExportacaoTekSystem.fdqryLISTA_TRANSP.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.ParamByName('data_inicial').AsDate := pDataInicial;
  DMExportacaoTekSystem.fdqryLISTA_TRANSP.ParamByName('data_final').AsDate := pDataFinal;

  DMExportacaoTekSystem.fdqryLISTA_TRANSP.Open();
end;

procedure AbrirQueryProdutos(pTipoNF: string);
begin
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.Close;
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Clear;

  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add(' select distinct                                                                                                                                                                                                   ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto.prd_id,                                                                                                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto.prd_descricao,                                                                                                                                                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto.prd_cod_barras,                                                                                                                                                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto_tributo.prdt_tipo_produto,                                                                                                                                                                         ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_ncm.ncm_codigo,                                                                                                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_ncm.ncm_genero,                                                                                                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto.prd_un_venda,                                                                                                                                                                                      ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto_tributo.prdt_icms_aliq,                                                                                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto_tributo.prdt_ipi_aliq,                                                                                                                                                                             ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto_tributo.prdt_icms_cst,                                                                                                                                                                             ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto_tributo.prdt_icms_origem,                                                                                                                                                                             ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto_tributo.prdt_pis_cst_ent,                                                                                                                                                                          ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('     tb_produto_tributo.prdt_confins_cst_ent                                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add(' from tb_produto                                                                                                                                                                                                   ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('    left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto)                                                     ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('    left outer join tb_ncm on (tb_produto.prd_ncm = tb_ncm.ncm_codigo)                                                                                                                                             ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add(' where                                                                                                                                                                                                             ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('    (tb_produto.prd_empresa = :prd_empresa)                                                                                                                                                                        ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('    and                                                                                                                                                                                                            ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('    ( tb_produto.prd_id in ( select tb_nota_fiscal_item.nfi_produto from tb_nota_fiscal_item                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                             left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)                      ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                             left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id)        ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                             left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal)                     ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                             where                                                                                                                                                                                 ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                               (tb_nota_fiscal_item.nfi_empresa = :prd_empresa)                                                                                                                                    ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                             and                                                                                                                                                                                   ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                               (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :data_final)                                                                                                                ');

  if (pTipoNF <> 'T')  then
  begin
    DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                           and                                                                                                                                                                                ');
    DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                             (tb_nota_fiscal.nf_entrada_saida = :Tipo_NF)                                                                                                                                     ');
    DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.ParamByName('Tipo_NF').AsString := pTipoNF;
  end;

  if (pNumero > 0)  then
  begin
    DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                           and                                                                                                                                                                                ');
    DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                             (tb_nota_fiscal.nf_numero = :nf_numero)                                                                                                                                          ');
    DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.ParamByName('nf_numero').AsInteger := pNumero;
  end;

  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                            and                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                             (((tb_nota_fiscal.nf_entrada_saida = ''S'') and (tb_nota_fiscal.nf_status = ''T''))      ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                            or                                                                                        ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                             ((tb_nota_fiscal.nf_entrada_saida = ''S'') and (tb_nota_fiscal.nf_status = ''E''))       ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                            or                                                                                        ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                             ((tb_nota_fiscal.nf_entrada_saida = ''S'') and (tb_nota_fiscal.nf_status = ''N''))       ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                            or                                                                                        ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                             ((tb_nota_fiscal.nf_entrada_saida = ''S'') and (tb_nota_fiscal.nf_status = ''C''))       ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                            or                                                                                        ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                             ((tb_nota_fiscal.nf_entrada_saida = ''E'') and (tb_nota_fiscal.nf_status = ''D'')))      ');

  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('                           )                                                                                                                                                                                       ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.Add('    )                                                                                                                                                                                                              ');
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.ParamByName('data_inicial').AsDate := pDataInicial;
  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.ParamByName('data_final').AsDate := pDataFinal;

//  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.Open();
end;

procedure GerarArquivo(pCaminho, pTipoNF: string; pDtInicial, pDtFinal: TDate; pNF: integer);
var
  vLinha: string;
begin
  try
    //Alimenta os parametros
    pDataInicial := pDtInicial;
    pDataFinal   := pDtFinal;
    pNumero := pNF;
    //Recebe o caminho de criação do arquivo
    if (DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_TIPO.AsString = 'T') then
      vNomeArquivo := (pCaminho + '\NES' + TGlobal.GetInstance.EmpCnpj + 'ES.LF')
    else
    if (DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_TIPO.AsString = 'E') then
      vNomeArquivo := (pCaminho + '\NES' + TGlobal.GetInstance.EmpCnpj + 'E.LF')
    else
    if (DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_TIPO.AsString = 'S') then
      vNomeArquivo := (pCaminho + '\NES' + TGlobal.GetInstance.EmpCnpj + 'S.LF');
    //Se exitir deleta
    if FileExists(vNomeArquivo) then
      DeleteFile(vNomeArquivo);
    //Criar arquivo
    UClassExportacaoTekSystem.TXTCriarArquivo();
    //Gerar Cabecalho do arquivo
    UClassExportacaoTekSystem.GerarArquivoCabecalho();
    //Gerar Notas Fiscais
    UClassExportacaoTekSystem.GerarArquivoNotasFiscais(pTipoNF);
    //Gerar participantes do período
    UClassExportacaoTekSystem.GerarArquivoParticipantes(pTipoNF);
    //Gerar Produtos movimentados no período
    UClassExportacaoTekSystem.GerarArquivoProdutos(pTipoNF);
    //Gerar Fatores de conversão de unidades
    //Fechar arquivo
    UClassExportacaoTekSystem.TXTFecharArquivo();
    // Gravar Conf
    GravarConfigExportacao(DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_CAMINHO.AsString);
  except
    on E:Exception do
    begin
   	  raise Exception.Create('Erro ao gerar o arquivo: ' + e.Message);
    end;
  end;
end;

procedure AtualizarDadosGeracao();
begin
  // Preencher Campos para gravar no BD
  if not(DMExportacaoTekSystem.fdqryTB_EXPORTACAO.State in [dsEdit, dsInsert]) then
    DMExportacaoTekSystem.fdqryTB_EXPORTACAO.Edit;
  DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_DATA_GERACAO.AsDateTime := getNow;
  DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_USUARIO.AsInteger       := TGlobal.GetInstance.UsuId;
end;

procedure GravarConfigExportacao(pCaminho: string);
var
  ArquivoINI : TIniFile;
  CaminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    try
      ArquivoINI.WriteString('CONTABILIDADE', 'Caminho', pCaminho);
    finally
      ArquivoINI.Free;
    end;
  except
    on E:Exception do
    begin
   	  raise Exception.Create('Erro ao confgurar Exportação: ' + e.Message);
    end;
  end;
end;

procedure LerConfigExportacao();
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_CAMINHO.AsString := ArquivoINI.ReadString('CONTABILIDADE', 'Caminho', '');
  finally
    ArquivoINI.Free;
  end;
end;

procedure TXTCriarArquivo();
begin
  AssignFile(ArqTxt, vNomeArquivo);
  Rewrite(ArqTxt);
  Append(ArqTxt); //Cria o arquivo
end;

procedure TXTEscreverLinhaArquivo(pLinha: string);
begin
  Writeln(ArqTxt, pLinha);
end;

procedure TXTFecharArquivo();
begin
  Closefile(ArqTxt); //fecha o handle de arquivo
end;

function DeleteChar(const Ch: Char; const S: string): string;
var
  Posicao: integer;
begin
  Result := S;
  Posicao := Pos(Ch, Result);
  while Posicao > 0 do
  begin
    Delete(Result, Posicao, 1);
    Posicao := Pos(Ch, Result);
  end;
end;

procedure GerarArquivoCabecalho();
var
  vLinha: string;
begin
  vLinha := 'NES' +
            TGlobal.GetInstance.EmpCnpj +
            DateToStr(pDataInicial) +
            DateToStr(pDataFinal) +
            '19' +
            TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 892);
  //Ciar linha
  UClassExportacaoTekSystem.TXTEscreverLinhaArquivo(vLinha);
end;

procedure GerarArquivoNotasFiscais(pTipoNF: string);
var
  vLinha, vSituacao, vPgto: string;
  vContador: Integer;
  vPessoaTrans, vIETrans, vTipoTrans, vNomeTrans, vEndTrans, vBaiTrans, vCidTrans, vUFTrans, vCodMunTrans, vCepTrans: string;
  vFoneTrans, vCNPJDestTrans, vCNPJTrans: string;
  vFornecedor: TFornecedor;
  vCliente: TCliente;
begin
  vPessoaTrans   :=  EmptyStr;
  vIETrans       :=  EmptyStr;
  vTipoTrans     :=  EmptyStr;
  vNomeTrans     :=  EmptyStr;
  vEndTrans      :=  EmptyStr;
  vBaiTrans      :=  EmptyStr;
  vCidTrans      :=  EmptyStr;
  vUFTrans       :=  EmptyStr;
  vCodMunTrans   :=  EmptyStr;
  vCepTrans      :=  EmptyStr;
  vFoneTrans     :=  EmptyStr;
  vCNPJDestTrans :=  EmptyStr;
  vCNPJTrans     :=  EmptyStr;

  //Abrir Query Notas Fiscais
  UClassExportacaoTekSystem.AbrirQueryNotasFiscais(pTipoNF);
  try
    //Ler os dados da query
    if (DMExportacaoTekSystem.fdqryLISTA_NF.RecordCount > 0) then
    begin
      DMExportacaoTekSystem.fdqryLISTA_NF.First;
      while not(DMExportacaoTekSystem.fdqryLISTA_NF.Eof) do
      begin
        if (DMExportacaoTekSystem.fdqryLISTA_NFNFE_COD_RETORNO.AsInteger = 100) then
        begin
          vSituacao := '0';
          if (DMExportacaoTekSystem.fdqryLISTA_NFNF_FINALIDADE.AsInteger = 2) then
            vSituacao := '6';
        end
        else
        if (DMExportacaoTekSystem.fdqryLISTA_NFNFE_COD_RETORNO.AsInteger = 101) then
          vSituacao := '2'
        else
        if (DMExportacaoTekSystem.fdqryLISTA_NFNFE_COD_RETORNO.AsInteger = 302) then
          vSituacao := '4'
        else
        if UClassExportacaoTekSystem.VerificaNFeInutilizada(DMExportacaoTekSystem.fdqryLISTA_NFNF_NUMERO.AsInteger) then
          vSituacao := '5'
        else
          vSituacao := ' ';

        vPgto := '4';

        if (DMExportacaoTekSystem.fdqryLISTA_NFNF_ENTRADA_SAIDA.AsString = 'S') then
        begin
          if (DMExportacaoTekSystem.fdqryLISTA_NFFPG_NOTA_FISCAL.AsString = 'V') then
            vPgto := '1'
          else
          if (DMExportacaoTekSystem.fdqryLISTA_NFFPG_NOTA_FISCAL.AsString = 'P') then
            vPgto := '3';
        end;

        if ((DMExportacaoTekSystem.fdqryLISTA_NFNOP_CFOP.AsString = '1353') or
           (DMExportacaoTekSystem.fdqryLISTA_NFNOP_CFOP.AsString = '2353'))
        then
        begin
          try
            If(DMExportacaoTekSystem.fdqryLISTA_NFNOP_EMITIR_RECEBER.AsString = 'E') then
            begin
              vCliente := UClassCliente.RetornarDadosCliente(DMExportacaoTekSystem.fdqryLISTA_NFNF_CLIENTE.AsInteger);
              vPessoaTrans   := vCliente.CliTipoPessoa;
              vIETrans       := vCliente.CliIeRg;
              vNomeTrans     :=  vCliente.CliRSocialNome;
              vEndTrans      :=  vCliente.CliEndereco;
              vBaiTrans      :=  vCliente.CliBairro;
              vCidTrans      :=  vCliente.CliCidade.CidNome;
              vUFTrans       :=  vCliente.CliCidade.CidUF;
              vCodMunTrans   :=  vCliente.CliCidade.CidCodMunicipio;
              vCepTrans      :=  vCliente.CliCep;
              vFoneTrans     :=  vCliente.CliTelefone;
              vCNPJDestTrans :=  vCliente.CliCnpjCpf;
              vCNPJTrans     :=  vCliente.CliCnpjCpf;
            end
            else
            begin
              vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMExportacaoTekSystem.fdqryLISTA_NFNF_FORNECEDOR.AsInteger);
              vPessoaTrans   := vFornecedor.ForTipoPessoa;
              vIETrans       := vFornecedor.ForIeRg;
              vNomeTrans     := vFornecedor.ForRSocialNome;
              vEndTrans      := vFornecedor.ForEndereco;
              vBaiTrans      := vFornecedor.ForBairro;
              vCidTrans      := vFornecedor.ForCidade.CidNome;
              vUFTrans       := vFornecedor.ForCidade.CidUF;
              vCodMunTrans   := vFornecedor.ForCidade.CidCodMunicipio;
              vCepTrans      := vFornecedor.ForCep;
              vFoneTrans     := vFornecedor.ForTelefone;
              vCNPJDestTrans := vFornecedor.ForCnpjCpf;
              vCNPJTrans     := '';
            end;

          finally
            FreeAndNil(vFornecedor);
            FreeAndNil(vCliente);
          end;
        end;

        vLinha := DMExportacaoTekSystem.fdqryLISTA_NFNF_ENTRADA_SAIDA.AsString + //Tipo do registro
                  TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_NFNF_DATA_ENTRADA_SAIDA.AsString, ' ', 10) + //Data Entrada/Saída NF
                  TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_NFNF_DT_EMISSAO.AsString, ' ', 10) + //Data de Emissao da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_NFNF_MODELO.AsString, ' ', 2) + //Modelo da NF
                  TGlobal.GetInstance.PreencherEspacoDireita('NF', ' ', 4) + //Especie da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_SERIE.AsString), ' ', 3) + //Serie da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_SUBSERIE.AsString), ' ', 2) + //Sub-Serie da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_NUMERO.AsString), ' ', 10) + //Numero da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_CNPJ_CPF_DESTINATARIO.AsString), ' ', 14) + //CNPJ, CPF ou Cod. For ou Cli
                  TGlobal.GetInstance.PreencherEspacoDireita(FormatFloat('0,000', DMExportacaoTekSystem.fdqryLISTA_NFNOP_CFOP.AsCurrency), ' ', 5) + //CFOP
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', StrToFloat(ifthen(vSituacao = '2', '0', DMExportacaoTekSystem.fdqryLISTA_NFNF_VALOR_TOTAL.AsString)))), ' ', 12) + //Valor contabil da nota
                  TGlobal.GetInstance.PreencherEspacoEsquerda(vPgto, ' ', 1) +        //Forma PGto
                  '0' + // Calculo do PIS/COFINS
                  TGlobal.GetInstance.PreencherEspacoDireita('0', ' ', 2) + //ZEROS
                  TGlobal.GetInstance.PreencherEspacoDireita('0', ' ', 6) + //ZEROS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', StrToFloat(ifthen(vSituacao = '2', '0', DMExportacaoTekSystem.fdqryLISTA_NFNF_VALOR_FRETE.AsString)))), '0', 12) + //Valor do frete
                  IfThen(DMExportacaoTekSystem.fdqryLISTA_NFNF_ENTRADA_SAIDA.AsString = 'E', '000000000000', TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', StrToFloat(ifthen(vSituacao = '2', '0',DMExportacaoTekSystem.fdqryLISTA_NFNF_VALOR_ICMS_FRETE.AsString)))), '0', 12)) + //ICMS s/ Frete
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', StrToFloat(ifthen(vSituacao = '2', '0', DMExportacaoTekSystem.fdqryLISTA_NFNF_VALOR_SEGURO.AsString)))), '0', 12) + //Valor do seguro
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', StrToFloat(ifthen(vSituacao = '2', '0', DMExportacaoTekSystem.fdqryLISTA_NFNF_VALOR_DESPESAS.AsString)))), '0', 12) + //Valor outras despesas
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', StrToFloat(ifthen(vSituacao = '2', '0', DMExportacaoTekSystem.fdqryLISTA_NFNF_VALOR_DESCONTO.AsString)))), '0', 12) + //Valor do Desconto
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMExportacaoTekSystem.fdqryLISTA_NFNF_TIPO_FRETE.AsString, 1, 1), ' ', 1) + //Tipo do frete
                  TGlobal.GetInstance.PreencherEspacoDireita('0', ' ', 6) + //Detalhamento
                  IfThen(DMExportacaoTekSystem.fdqryLISTA_NFNF_STATUS.AsString = 'C', '1', '0') + //NF cancelada
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 12) + //Numero registro SISCOMEX
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 11) + //Numero despacho SISCOMEX
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 3) + //Moeda SISCOMEX
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 10) + //Data de embarque
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_DADOS_ADICIONAIS.AsString), 1, 30), ' ', 30) + //Observação
                  TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_CNPJ_CPF_DESTINATARIO.AsString), ' ', 14) + //CNPJ, CPF do For/Cli
                  IfThen(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_TIPO_DESTINATARIO.AsString) = 'J', 'J', 'F') + //Fornecedor/Cliente Pessoa Fisica / Juridica / Exterior
                  TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_IE_RG_DESTINATARIO.AsString), ' ', 18) + //Inscrição Estadual do For/Cli
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_NOME_DESTINATARIO.AsString), 1, 40), ' ', 40) + //Nome For/Cli
                  TGlobal.GetInstance.PreencherEspacoDireita(FormatFloat('0,000', DMExportacaoTekSystem.fdqryLISTA_NFNOP_CFOP.AsCurrency), ' ', 5) + //CFOP padrao For/Cli
                  TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_REGIME_DESTINATARIO.AsString), ' ', 4) + //Tipo for/cli (ME/EPP/   )
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 10) + //Inscrição Suframa
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_ENDERECO_DESTINATARIO.AsString), 1, 35), ' ', 35) + //Endereço do For/Cli
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_BAIRRO_DESTINATARIO.AsString), 1, 30), ' ', 30) + //Bairro For/Cli
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_CIDADE_DESTINATARIO.AsString), 1, 30), ' ', 30) + //Nome da Cidade For/Cli
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_UF_ESTADO_DESTINATARIO.AsString), 1, 2), ' ', 2) + //UF For/Cli
                  TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_COD_CIDADE_DESTINATARIO.AsString), ' ', 7) + //Código Municipio For/Cli
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_CEP_DESTINATARIO.AsString), 1, 8), ' ', 8) + //CEP For/Cli
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_TELEFONE_DESTINATARIO.AsString), 1, 12), ' ', 12) + //Telefone For/Cli
                  IfThen(DMExportacaoTekSystem.fdqryLISTA_NFNF_ENTRADA_SAIDA.AsString = 'E', ' ', 'N') + //Classificação do Cliente
                  IfThen(DMExportacaoTekSystem.fdqryLISTA_NFNF_ENTRADA_SAIDA.AsString = 'E', '   ', '105') + //Codigo do pais do Cliente
                  TGlobal.GetInstance.PreencherEspacoDireita('0', '0', 9) + //Sec./Cat.
                  TGlobal.GetInstance.PreencherEspacoDireita('0', '0', 9) + //Despacho
                  TGlobal.GetInstance.PreencherEspacoDireita('0', '0', 8) + //Pedagio
                  TGlobal.GetInstance.PreencherEspacoDireita('0', '0', 9) + //Outros (CTRC)
                  '0' + //NF Complementar
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 14) + //CNPJ/CPF ou codigo remetente do frete
                  IfThen(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_TIPO_DESTINATARIO.AsString) = 'J', 'J', 'F') + //Remetente pessoa fisica/juridica/exterior
                  TGlobal.GetInstance.PreencherEspacoDireita(TGlobal.GetInstance.EmpIe, ' ', 18) + //Incrição Estudual do Remetente
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(TGlobal.GetInstance.EmpRazao_social, 1, 40), ' ', 40) + //Nome remetente
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 4) + //Tipo Remetente (ME-EPP)
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 10) + //Inscrição Suframa
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(TGlobal.GetInstance.EmpEndereco, 1, 35), ' ', 35) + //Endereço Remetente
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(TGlobal.GetInstance.EmpBairro, 1, 30), ' ', 30) + //Bairro Remetente
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(TGlobal.GetInstance.CidNome, 1, 30), ' ', 30) + //Nome da Cidade Remetente
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(TGlobal.GetInstance.EstSigla, 1, 2), ' ', 2) + //Uf do remetente
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(TGlobal.GetInstance.CidCodigoMunicipio, 1, 7), ' ', 7) + //Codigo do municipio do remetente
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(TGlobal.GetInstance.EmpCep, 1, 8), ' ', 8) + //CEP do remetente
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(TGlobal.GetInstance.EmpTelefone, 1, 12), ' ', 12) + //Telefone do remetente
                  '0' + //Credito presumido do IPI
                  TGlobal.GetInstance.PreencherEspacoDireita(Trim(vCNPJTrans), ' ', 14) + //CNPJ/CPF Transportador
                  IfThen(DMExportacaoTekSystem.fdqryLISTA_NFNF_ENTRADA_SAIDA.AsString = 'E', TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 7), TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_NFTRANSP_PLACA.AsString), ' ', 7)) + //Placa Veiculo
                  IfThen(DMExportacaoTekSystem.fdqryLISTA_NFNF_ENTRADA_SAIDA.AsString = 'E', TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 2), TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_NFTRANSP_PLACA_UF.AsString), ' ', 2)) + // UF Veiculo
                  IfThen(DMExportacaoTekSystem.fdqryLISTA_NFNF_ENTRADA_SAIDA.AsString = 'E', TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 10), TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_VOLUME.AsString), ' ', 10)) + //Quantidade volumes
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', '0', 12) + //Peso Bruto
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', '0', 12) + //Peso liquido
                  TGlobal.GetInstance.PreencherEspacoDireita(Trim(vPessoaTrans), ' ', 1) + //Transportador Pessoa Fisica/uridica
                  TGlobal.GetInstance.PreencherEspacoDireita(Trim(vIETrans), ' ', 18) + //Inscrição Estadual
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 4) + //Tipo Transportador
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(vNomeTrans), 1, 40), ' ', 40) + //Nome transportador
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(vEndTrans), 1, 35), ' ', 35) + //Endereço Transportador
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(vBaiTrans), 1, 30), ' ', 30) + //Bairro Transportador
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(vCidTrans), 1, 30), ' ', 30) + //Cidade Transportador
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(vUFTrans), 1, 2), ' ', 2) + //UF transportador
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(vCodMunTrans), 1, 7), ' ', 7) + //Código Transportador
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(vCepTrans), 1, 8), ' ', 8) + //CEP Transportador
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(' '), 1, 12), ' ', 12) + //Telefone Transportador
                  IfThen(DMExportacaoTekSystem.fdqryLISTA_NFNOP_EMITIR_RECEBER.AsString = 'R', '1', '0') + //Tipo Emissao Documento                     vSituacao;
                  vSituacao + //Ver situação do libro Fisal
             {82} TGlobal.GetInstance.PreencherEspacoDireita(vCNPJTrans, ' ', 14);  //CNPJ/CPF ou codigo do Destinatário do frete

        //Ciar linha
        UClassExportacaoTekSystem.TXTEscreverLinhaArquivo(vLinha);
        //Informações complementares
        UClassExportacaoTekSystem.GerarArquivoInformacoesComplementares(DMExportacaoTekSystem.fdqryLISTA_NFNF_ID.AsInteger);

        if (vSituacao <> '2') then
        begin
          //Detalhes da Nota Fiscal
          UClassExportacaoTekSystem.GerarArquivoDetalhes(DMExportacaoTekSystem.fdqryLISTA_NFNF_ID.AsInteger,
                                                         Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_DT_EMISSAO.AsString),
                                                         Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_MODELO.AsString),
                                                         Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_ESPECIE.AsString),
                                                         Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_SERIE.AsString),
                                                         Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_SUBSERIE.AsString),
                                                         Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_NUMERO.AsString),
                                                         Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_CNPJ_CPF_DESTINATARIO.AsString));
          //Produtos da Nota Fiscal
          UClassExportacaoTekSystem.GerarArquivoNotasFiscaisItens(DMExportacaoTekSystem.fdqryLISTA_NFNF_ID.AsInteger);
          //Financeiro da Nota Fiscal Entrada
          if (DMExportacaoTekSystem.fdqryLISTA_NFNF_ENTRADA_SAIDA.AsString = 'E') then
          begin
            UClassExportacaoTekSystem.GerarArquivoNotasFiscaisPgtoEntrada(DMExportacaoTekSystem.fdqryLISTA_NFNF_ID.AsInteger,
                                                                          Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_NUMERO.AsString),
                                                                          Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_DT_EMISSAO.AsString));
          end
          else
          begin
            if (DMExportacaoTekSystem.fdqryLISTA_NFNF_PEDIDO_VENDA.AsInteger > 0) then
            begin
              UClassExportacaoTekSystem.GerarArquivoNotasFiscaisPgtoSaida(DMExportacaoTekSystem.fdqryLISTA_NFNF_ID.AsInteger,
                                                                          DMExportacaoTekSystem.fdqryLISTA_NFNF_PEDIDO_VENDA.AsInteger,
                                                                          'VENDA',
                                                                          Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_NUMERO.AsString),
                                                                          Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_DT_EMISSAO.AsString));

            end
            else
            begin
              UClassExportacaoTekSystem.GerarArquivoNotasFiscaisPgtoSaida(DMExportacaoTekSystem.fdqryLISTA_NFNF_ID.AsInteger,
                                                                          0,
                                                                          'NF.EMIT',
                                                                          Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_NUMERO.AsString),
                                                                          Trim(DMExportacaoTekSystem.fdqryLISTA_NFNF_DT_EMISSAO.AsString));
            end;
          end;
        end;
        //Operações de Importação
        //Notas Fiscais Referenciadas no CTRC
        //Proximo registro
        DMExportacaoTekSystem.fdqryLISTA_NF.Next;
      end;
    end;
  finally
    //Fechar Query
    DMExportacaoTekSystem.fdqryLISTA_NF.Close;
  end;

  if ((pTipoNF = 'T') or (pTipoNF = 'S')) then
  begin
    //Abrir Query Notas Fiscais Inutilizadas
    UClassExportacaoTekSystem.AbrirQueryNotasFiscaisInutilizadas();
    try
      //Ler os dados da query
      if (DMExportacaoTekSystem.fdqryLISTA_INUTILIZADA.RecordCount > 0) then
      begin
        DMExportacaoTekSystem.fdqryLISTA_INUTILIZADA.First;
        while not(DMExportacaoTekSystem.fdqryLISTA_INUTILIZADA.Eof) do
        begin
          vSituacao := '5';

          for vContador := DMExportacaoTekSystem.fdqryLISTA_INUTILIZADANFEIN_NR_INICIAL.AsInteger to DMExportacaoTekSystem.fdqryLISTA_INUTILIZADANFEIN_NR_FINAL.AsInteger do
          begin
            vLinha := 'S' + //Tipo do registro
                      TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_INUTILIZADANFEIN_DT_INUTILIZACAO.AsString, ' ', 10) + //Data Entrada/Saída NF
                      TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_INUTILIZADANFEIN_DT_INUTILIZACAO.AsString, ' ', 10) + //Data de Emissao da NF
                      '55' + //Modelo da NF
                      TGlobal.GetInstance.PreencherEspacoDireita('NF', ' ', 4) + //Especie da NF
                      TGlobal.GetInstance.PreencherEspacoDireita('1', ' ', 3) + //Serie da NF
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 2) + //Sub-Serie da NF
                      TGlobal.GetInstance.PreencherEspacoDireita(IntToStr(vContador), ' ', 10) + //Numero da NF
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 14) + //CNPJ, CPF ou Cod. For ou Cli
                      TGlobal.GetInstance.PreencherEspacoDireita('5.101', ' ', 5) + //CFOP
                      TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 12) + //Valor contabil da nota
                      TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 1) +        //Forma PGto
                      '0' + // Calculo do PIS/COFINS
                      TGlobal.GetInstance.PreencherEspacoDireita('0', ' ', 2) + //ZEROS
                      TGlobal.GetInstance.PreencherEspacoDireita('0', ' ', 6) + //ZEROS
                      TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + //Valor do frete
                      TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + //ICMS s/ Frete
                      TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + //Valor do seguro
                      TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + //Valor outras despesas
                      TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + //Valor do Desconto
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 1) + //Tipo do frete
                      TGlobal.GetInstance.PreencherEspacoDireita('0', ' ', 6) + //Detalhamento
                      '0' + //NF cancelada
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 12) + //Numero registro SISCOMEX
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 11) + //Numero despacho SISCOMEX
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 3) + //Moeda SISCOMEX
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 10) + //Data de embarque
                      TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMExportacaoTekSystem.fdqryLISTA_INUTILIZADANFEIN_JUSTIFICATIVA.AsString, 1, 30), ' ', 30) + //Observação
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 14) + //CNPJ, CPF do For/Cli
                      ' ' + //Fornecedor/Cliente Pessoa Fisica / Juridica / Exterior
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 18) + //Inscrição Estadual do For/Cli
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 40) + //Nome For/Cli
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 5) + //CFOP padrao For/Cli
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 4) + //Tipo for/cli (ME/EPP/   )
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 10) + //Inscrição Suframa
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 35) + //Endereço do For/Cli
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 30) + //Bairro For/Cli
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 30) + //Nome da Cidade For/Cli
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 2) + //UF For/Cli
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 7) + //Código Municipio For/Cli
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 8) + //CEP For/Cli
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 12) + //Telefone For/Cli
                      ' ' + //Classificação do Cliente
                      '   ' + //Codigo do pais do Cliente
                      TGlobal.GetInstance.PreencherEspacoDireita('0', '0', 9) + //Sec./Cat.
                      TGlobal.GetInstance.PreencherEspacoDireita('0', '0', 9) + //Despacho
                      TGlobal.GetInstance.PreencherEspacoDireita('0', '0', 8) + //Pedagio
                      TGlobal.GetInstance.PreencherEspacoDireita('0', '0', 9) + //Outros (CTRC)
                      '0' + //NF Complementar
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 14) + //CNPJ/CPF ou codigo remetente do frete
                      ' ' + //Remetente pessoa fisica/juridica/exterior
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 18) + //Incrição Estudual do Remetente
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 40) + //Nome remetente
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 4) + //Tipo Remetente (ME-EPP)
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 10) + //Inscrição Suframa
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 35) + //Endereço Remetente
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 30) + //Bairro Remetente
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 30) + //Nome da Cidade Remetente
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 2) + //Uf do remetente
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 7) + //Codigo do municipio do remetente
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 8) + //CEP do remetente
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 12) + //Telefone do remetente
                      '0' + //Credito presumido do IPI
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 14) + //CNPJ/CPF Transportador
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 7) + //Placa Veiculo
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 2) + // UF Veiculo
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 10) + //Quantidade volumes
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', '0', 12) + //Peso Bruto
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', '0', 12) + //Peso liquido
                      ' ' + //Transportador Pessoa Fisica/uridica
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 18) + //Inscrição Estadual
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 4) + //Tipo Transportador
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 40) + //Nome transportador
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 35) + //Endereço Transportador
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 30) + //Bairro Transportador
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 30) + //Cidade Transportador
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 2) + //UF transportador
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 7) + //Código Transportador
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 8) + //CEP Transportador
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 12) + //Telefone Transportador
                      '0' + //Tipo Emissao Documento
                      '5';
            //Ciar linha
            UClassExportacaoTekSystem.TXTEscreverLinhaArquivo(vLinha);
          end;
          //Proximo registro
          DMExportacaoTekSystem.fdqryLISTA_INUTILIZADA.Next;
        end;
      end;
    finally
      //Fechar Query
      DMExportacaoTekSystem.fdqryLISTA_INUTILIZADA.Close;
    end;
  end;
end;

procedure GerarArquivoInformacoesComplementares(pID: Integer);
var
  vLinha: string;
  vDadosFiscais: string;
begin
  //Abrir Query Notas Fiscais
  UClassExportacaoTekSystem.AbrirQueryNotasFiscaisInfCompl(pID);
  try
    //Ler os dados da query
    if ((DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPL.RecordCount > 0)) then
    begin
      DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPL.First;
      while not(DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPL.Eof) do
      begin
        vDadosFiscais := StringReplace(DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPLNF_DADOS_FISCAIS.AsString, #13, ' ', [rfReplaceAll, rfIgnoreCase]);
        vDadosFiscais := StringReplace(vDadosFiscais, #10, ' ', [rfReplaceAll, rfIgnoreCase]);
        vLinha := 'C' + //Tipo do registro
                  TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPLNF_DT_EMISSAO.AsString, ' ', 10) + //Data Emissao
                  TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPLNF_NUMERO.AsString, ' ', 10) + //Numero da nota
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 500) + //Informação complementar

                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPLNFE_CHAVE_ACESSO.AsString), 1, 44), ' ', 44) + //Chave de acesso
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 14) + //CNPJ/CPF - Consignatário do frete
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 14) + //CNPJ/CPF - Redespacho do frete
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 1) + //Tipo de redespacho do frete
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPLNF_VALOR_FRETE.AsCurrency)), '0', 12) + //Valor do frete
                  TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPLNF_MODELO.AsString), ' ', 2) + //Modelo da NF
                  TGlobal.GetInstance.PreencherEspacoDireita('NF', ' ', 4) + //Especie da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPLNF_SERIE.AsString), ' ', 3) + //Serie da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPLNF_SUBSERIE.AsString), ' ', 2) + //Sub-Serie da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPLNF_CNPJ_CPF_DESTINATARIO.AsString), ' ', 14) + //CNPJ, CPF ou Cod. For ou Cli
                  TGlobal.GetInstance.PreencherEspacoDireita('0', ' ', 1) + //Tipo CT-e
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 44) + //Chave do CT-e de referencia
                  TGlobal.GetInstance.PreencherEspacoDireita(FormatFloat('0,000', DMExportacaoTekSystem.fdqryLISTA_NFNOP_CFOP.AsCurrency) + '-00', ' ', 8) + //CFOP
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 10) + //Dataexecução/conclusão do serviço
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatCurr('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPLNF_VALOR_FCP.AsCurrency)), ' ', 12) + //DIFAL - Valor do Fundo de Combate a Pobreza da UF de destino
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatCurr('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPLNF_VALOR_ICMS_UF_DEST.AsCurrency)), ' ', 12) + //DIFAL - Valor ICMS Interestadual para UF destino
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatCurr('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPLNF_VALOR_ICMS_UF_ORIGEM.AsCurrency)), ' ', 12) + //DIFAL - Valor ICMS Interestadual para UF do remetente

                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 1) +   // Finalidade documento nf-e/ct-e
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 20) +  // Identificação do destinatário extrangeiro (usando com pessoa = EX)

                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 180);
        //Ciar linha
        UClassExportacaoTekSystem.TXTEscreverLinhaArquivo(vLinha);
        //Proximo registro
        DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPL.Next;
      end;
    end;
  finally
    //Fechar Query
    DMExportacaoTekSystem.fdqryLISTA_NF_INF_COMPL.Close;
  end;

end;

procedure GerarArquivoDetalhes(pID: Integer; pDtEmissao, pModelo, pEspecie, pSerie, pSubSerie, pNumero, pCNPJ: string);
var
  vLinha: string;
  vValorIsentoIcms, vValorOutrasICMS, vValorIcmsSt, vValorIsentas, vValorNaoTributado, vBaseReduzida: Currency;
  vBaseIPI: Currency;
begin
  //Abrir Query Notas Fiscais
  UClassExportacaoTekSystem.AbrirQueryDetalhes(pID);
  try
    //Ler os dados da query
    if (DMExportacaoTekSystem.fdqryLISTA_NF_DETALHES.RecordCount > 0) then
    begin
      DMExportacaoTekSystem.fdqryLISTA_NF_DETALHES.First;
      while not(DMExportacaoTekSystem.fdqryLISTA_NF_DETALHES.Eof) do
      begin
        vValorIsentoIcms   := 0;
        vValorOutrasICMS   := 0;
        vValorIcmsSt       := 0;
        vValorIsentas      := 0;
        vValorNaoTributado := 0;
        vBaseReduzida      := 0;
        vBaseIPI           := 0;
        // Isentas
        If(DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESBASE_CALCULO_ICMS.AsCurrency > 0) and ((DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESNFI_ICMS_CST.AsString = '20') or (DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESNFI_ICMS_CST.AsString = '70')) then
          vValorIsentoIcms := (DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESVALOR_CONTABIL.AsCurrency - DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESBASE_CALCULO_ICMS.AsCurrency - DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESVALOR_ICMS_ST.AsCurrency);
        if (vValorIsentoIcms < 0) then
          vValorIsentoIcms := 0;
        if (DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESNFI_ICMS_CST.AsString = '40' ) then
          vValorIsentas := DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESVALOR_CONTABIL.AsCurrency;
        if (DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESVALOR_IPI.AsCurrency > 0) then
          vBaseIPI := DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESVALOR_CONTABIL.AsCurrency;
        // ICMS
        if (DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESNFI_ICMS_CST.AsString = '60' ) then
          vValorOutrasICMS := DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESVALOR_CONTABIL.AsCurrency
        else
        if (DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESNFI_ICMS_CST.AsString = '10') or (DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESNFI_ICMS_CST.AsString = '70')  then
          vValorIcmsSt := DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESVALOR_ICMS_ST.AsCurrency;

        vLinha := 'D' + //Tipo do registro
                  TGlobal.GetInstance.PreencherEspacoDireita(pDtEmissao, ' ', 10) + //Data de Emissao da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(pModelo, ' ', 2) + //Modelo da NF
                  TGlobal.GetInstance.PreencherEspacoDireita('NF', ' ', 4) + //Especie da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(pSerie, ' ', 3) + //Serie da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(pSubSerie, ' ', 2) + //Sub-Serie da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(pNumero, ' ', 10) + //Numero da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(pCNPJ, ' ', 14) + //CNPJ, CPF ou Cod. For ou Cli
                  TGlobal.GetInstance.PreencherEspacoDireita(FormatFloat('0,000', DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESNFI_CFOP.AsCurrency), ' ', 5) + //CFOP
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 6) + //Código da integração contabil
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESVALOR_CONTABIL.AsCurrency)), '0', 12) + //Valor contabil
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESNFI_ICMS_RED_BC.AsCurrency)), '0', 5) + //Percentual de redução de base ICMS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESBASE_CALCULO_ICMS.AsCurrency)), '0', 12) + //Base de calculo icms
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESNFI_ICMS_ALIQ.AsCurrency)), '0', 5) + //Aliquota do ICMS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESVALOR_ICMS.AsCurrency)), '0', 12) + //Valor do Icms
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 5) + //Aliquota de saida
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', vValorIsentas + vValorIsentoIcms)), '0', 12) + //Valor isento icms
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', vValorIsentas)), '0', 12) + //Isentas - DAP
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Não Tributados - DAP
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', vValorIsentoIcms)), '0', 12) + // Base de Calculo reduzida - DAP
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', vValorOutrasICMS + vValorIcmsSt)), '0', 12) + //Valor outras icms
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', vValorOutrasICMS)), '0', 12) + //Outras - DAP
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Diferidas - DAP
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Suspensas - DAP
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', vValorIcmsSt)), '0', 12) + //Substituicao Trib - DAP
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Imposto sem aproveitamento de crédito
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', vBaseIPI)), '0', 12) + //Base de calculo do IPI
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESNFI_IPI_ALIQ.AsCurrency)), '0', 5) + //Aliquota IPI
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESVALOR_IPI.AsCurrency)), '0', 12) + //Valor do IPI
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Valor Isento IPI
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Valor Outras IPI
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESBASE_SUBSTITUICAO.AsCurrency)), '0', 12) + //Base subst Tributaria
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESVALOR_ICMS_ST.AsCurrency)), '0', 12) + //ICMS subst Tributaria
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Base de calculo (Diferença de Aliquota)
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 5) + //Aliquota (Diferença de Aliquota)
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Valor (Diferença de Aliquota)
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESNFI_ICMS_CST.AsString, '0', 3) + //Codigo da situacao tributaria
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESBASE_PIS.AsCurrency)), '0', 12) + //Base de Calculo do PIS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESVALOR_PIS.AsCurrency)), '0', 12) + //Valor do PIS
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Valor do PIS/ST
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESBASE_COFINS.AsCurrency)), '0', 12) + //Base calculo da COFINS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_DETALHESVALOR_COFINS.AsCurrency)), '0', 12) + //Valor da COFINS
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Valor da COFINS ST
                  TGlobal.GetInstance.PreencherEspacoDireita(FormatFloat('0,000', DMExportacaoTekSystem.fdqryLISTA_NFNOP_CFOP.AsCurrency) + '-00', ' ', 8) + //Natureza de Operação
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Base do ISSQN
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 5) + //Aliquota de ISSQN
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Valor de ISSQN
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 5) + //Aliquota de ICMS de Saida
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Valor ICMS de Saida
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Valor diferença de Aliquota
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 456);

        //Ciar linha
        UClassExportacaoTekSystem.TXTEscreverLinhaArquivo(vLinha);
        //Proximo registro
        DMExportacaoTekSystem.fdqryLISTA_NF_DETALHES.Next;
      end;
    end;
  finally
    //Fechar Query
    DMExportacaoTekSystem.fdqryLISTA_NF_DETALHES.Close;
  end;

end;

procedure GerarArquivoNotasFiscaisItens(pID: Integer);
var
  vLinha: string;
  vBaseIPI: Currency;
begin
  //Abrir Query Notas Fiscais
  UClassExportacaoTekSystem.AbrirQueryNotasFiscaisItens(pID);
  try
    //Ler os dados da query
    if (DMExportacaoTekSystem.fdqryLISTA_NF_ITENS.RecordCount > 0) then
    begin
      DMExportacaoTekSystem.fdqryLISTA_NF_ITENS.First;
      while not(DMExportacaoTekSystem.fdqryLISTA_NF_ITENS.Eof) do
      begin
        vBaseIPI           := 0;
        if (DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_IPI_VALOR.AsCurrency > 0) then
          vBaseIPI := DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_VALOR_SUB_TOTAL.AsCurrency;
        vLinha := 'P' + //Tipo do registro
                  TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNF_DT_EMISSAO.AsString, ' ', 10) + //Data de Emissao da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNF_MODELO.AsString, ' ', 2) + //Modelo da NF
                  TGlobal.GetInstance.PreencherEspacoDireita('NF', ' ', 4) + //Especie da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNF_SERIE.AsString, ' ', 3) + //Serie da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNF_SUBSERIE.AsString, ' ', 2) + //Sub-Serie da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNF_NUMERO.AsString, ' ', 10) + //Numero da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNF_CNPJ_CPF_DESTINATARIO.AsString, ' ', 14) + //CNPJ, CPF ou Cod. For ou Cli
                  TGlobal.GetInstance.PreencherEspacoDireita(FormatFloat('0,000', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_CFOP.AsCurrency), ' ', 5) + //CFOP
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_SEQUENCIA.AsString, '0', 3) + //Sequencia
                  TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_PRODUTO.AsString, ' ', 14) + //Produto
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_DESCRICAO.AsString, 1, 53), ' ', 53) + //Descrição
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_ICMS_CST.AsString, '0', 3) + //Codigo da situação triutaria
                  TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_NCM.AsString, ' ', 10) + //NCM
                  TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_UNIDADE.AsString, ' ', 3) + //Unidade
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.0000', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_QUANTIDADE.AsCurrency)), '0', 12) + //Quantidade
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.0000', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_VALOR_UNITARIO.AsCurrency)), '0', 12) + //Valor Unitário
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_VALOR_SUB_TOTAL.AsCurrency)), '0', 12) + //Valor da mercadoria
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_VALOR_DESCONTO.AsCurrency)), '0', 12) + //Valor desconto
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_VALOR_TOTAL.AsCurrency)), '0', 12) + //Valor total do produto
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_ICMS_RED_BC.AsCurrency)), '0', 5) + //% de recução ICMS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_ICMS_BC.AsCurrency)), '0', 12) + //Base calculo ICMS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_ICMS_ALIQ.AsCurrency)), '0', 5) + //Aliquota ICMS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_ICMS_VALOR.AsCurrency)), '0', 12) + //ICMS Valor
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_VALOR_DESPESAS.AsCurrency)), '0', 12) + //Valor dos Acrescimos
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Outros valores (Somente NF de entrada)
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', vBaseIPI)), '0', 12) + //Base de calculo IPI
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_IPI_ALIQ.AsCurrency)), '0', 5) + //Aliquota do IPI
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_IPI_VALOR.AsCurrency)), '0', 12) + //Valor do IPI
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Zeros
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Zeros
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Zeros
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_ICMS_ST_BC.AsCurrency)), '0', 12) + //Base ST
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_ICMS_ST_ALIQ.AsCurrency)), '0', 12) + //% ICMS ST
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_ICMS_ST_VALOR.AsCurrency)), '0', 12) + //Valor ST
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_MOVIMENTA_ESTOQUE.AsString, '0', 1) + //Movimentação fisica do estoque
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_IPI_CST.AsString, '0', 2) + //Codigo da situação Tributaria referetne ao IPI
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 3) + //Código de enquadramento do ipi
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 6) + //Codigo do selo de controle do ipi
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Quantidade de selo de controle do IPI aplicada
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_PIS_CST.AsString, '0', 2) + //CST PIS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_PIS_BC.AsCurrency)), '0', 12) + //Base PIS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_PIS_ALIQ.AsCurrency)), '0', 12) + //Aliquota PIS
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Quantidade - Base de Calculo PIS
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Aliquota do PIS (em reais)
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_PIS_VALOR.AsCurrency)), '0', 12) + //Valor PIS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_CONFINS_CST.AsString, '0', 2) + //CST COFINS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_CONFINS_BC.AsCurrency)), '0', 12) + //Base COFINS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_CONFINS_ALIQ.AsCurrency)), '0', 12) + //Aliquota COFINS
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Quantidade - Base de Calculo COFINS
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Aliquota do COFINS (em reais)
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_CONFINS_VALOR.AsCurrency)), '0', 12) + //Valor COFINS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(Copy(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_NCM.AsString, 1, 2), '0', 2) + //Código do genero
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSPRDT_TIPO_PRODUTO.AsString, '0', 2) + //Tipo do produto
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_NCM.AsString, 1, 8), ' ', 8) + //NCM
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 3) + //Código Ex NCM
                  '0' + //Indicador de periodo de apuração do IPI
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 4) + //Código do serviço
                  TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSPRDT_ICMS_CSOSN.AsString, ' ', 3) + //CSOSN
                  TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_PRODUTO.AsString, ' ', 35) + //Código do produto
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_DESCRICAO.AsString, 1, 255), ' ', 255) + //Descrição do produto
                  TGlobal.GetInstance.PreencherEspacoDireita(FormatFloat('0,000', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_CFOP.AsCurrency) + '-00', ' ', 8) + //CFOP
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Base ISSQN
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 5) + //Aliquota ISSQN
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Valor ISSQN
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 5) + //Aliquota de ICMS Saida
                  TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Valor ICMS Saida
             {68} TGlobal.GetInstance.PreencherEspacoEsquerda('0', '0', 12) + //Valor diferenca de Aliquota

                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor SEC/CAD (CTRC)
             {70} TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor Despacho (CTRC)
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor Pedagio (CTRC)
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor Isento ICMS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor Outras ICMS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor ICMS não Creditado
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor ST não Creditado
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor Isento IPI
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor Outras IPI
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor IPI não creditado
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor PIS ST
             {80} TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor PIS Retido
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor COFINS ST
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor COFINS Retido
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 2) +  // Código da Base de Crédito PIS/COFINS (SPED PIS/COFINS, campo NAT_BC_CRED
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_ICMS_VALOR_UF_DEST.AsCurrency)), '0', 12) + // Base ICMS Difal (UF Destino)
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor ICMS Difal Destino
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor ICMS Difal Origem
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 05) + // Aliquota FCP Difal
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor FCP Difal
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor Frete Peso/Volume
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_ITENSNFI_ICMS_VALOR_UF_DEST.AsCurrency)), '0', 12) + // Base FCP Difal
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Base FCP ICMS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Aliquota FCP ICMS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Valor FCP ICMS
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Base FCP ST
                  TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12) + // Aliquota FCP ST
             {96} TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '0', 12);  // Valor FCP ST

        //Ciar linha
        UClassExportacaoTekSystem.TXTEscreverLinhaArquivo(vLinha);
        //Proximo registro
        DMExportacaoTekSystem.fdqryLISTA_NF_ITENS.Next;
      end;
    end;
  finally
    //Fechar Query
    DMExportacaoTekSystem.fdqryLISTA_NF_ITENS.Close;
  end;
end;

procedure GerarArquivoNotasFiscaisPgtoEntrada(pID: Integer; pNumero, pDtEmissao: string);
var
  vLinha: string;
  vContador: Integer;
begin
  vContador := 0;
  //Abrir Query Notas Fiscais
  UClassExportacaoTekSystem.AbrirQueryNotasFiscaisPgtoEnt(pID);
  try
    //Ler os dados da query
    if (DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_ENT.RecordCount > 0) then
    begin
      DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_ENT.First;
      while not(DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_ENT.Eof) do
      begin
        vContador := vContador + 1;
        vLinha := 'F' + //Tipo do registro
                  TGlobal.GetInstance.PreencherEspacoDireita(pNumero, ' ', 10) + //Numero da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(pDtEmissao, ' ', 10) + //Data de Emissao da NF
                  '1' + //Tipo Emissão (0-Propria / 1-Terceiros)
                  '00' + //Tipo Titulo
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 45) + //Descricao Complementar do titulo
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_ENTPAG_DOCUMENTO.AsString, 1, 15), ' ', 15) + //Numero do documento
                  TGlobal.GetInstance.PreencherEspacoEsquerda(IntToStr(DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_ENT.RecordCount), '0', 3) + //Qtde de Parcelas
                  TGlobal.GetInstance.PreencherEspacoEsquerda(IntToStr(vContador), '0', 3) + //Número da parcela
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_ENTPAG_DT_VENCIMENTO.AsString, ' ', 10) + //Data Vencimento
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_ENTVALOR_DOCUMENTO.AsCurrency)), '0', 12) + //Valor do titulo
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 819); //Espaços

        //Ciar linha
        UClassExportacaoTekSystem.TXTEscreverLinhaArquivo(vLinha);
        //Proximo registro
        DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_ENT.Next;
      end;
    end;
  finally
    //Fechar Query
    DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_ENT.Close;
  end;
end;

procedure GerarArquivoNotasFiscaisPgtoSaida(pID, pPedido: Integer; pOrigem, pNumero, pDtEmissao: string);
var
  vLinha: string;
  vContador: Integer;
begin
  vContador := 0;
  //Abrir Query Notas Fiscais
  UClassExportacaoTekSystem.AbrirQueryNotasFiscaisPgtoSai(pID, pPedido, pOrigem);
  try
    //Ler os dados da query
    if (DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_SAI.RecordCount > 0) then
    begin
      DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_SAI.First;
      while not(DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_SAI.Eof) do
      begin
        vContador := vContador + 1;
        vLinha := 'F' + //Tipo do registro
                  TGlobal.GetInstance.PreencherEspacoDireita(pNumero, ' ', 10) + //Numero da NF
                  TGlobal.GetInstance.PreencherEspacoDireita(pDtEmissao, ' ', 10) + //Data de Emissao da NF
                  '1' + //Tipo Emissão (0-Propria / 1-Terceiros)
                  '00' + //Tipo Titulo
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 45) + //Descricao Complementar do titulo
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_SAIREC_DOCUMENTO.AsString, 1, 15), ' ', 15) + //Numero do documento
                  TGlobal.GetInstance.PreencherEspacoEsquerda(IntToStr(DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_SAI.RecordCount), '0', 3) + //Qtde de Parcelas
                  TGlobal.GetInstance.PreencherEspacoEsquerda(IntToStr(vContador), '0', 3) + //Número da parcela
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_SAIREC_DT_VENCIMENTO.AsString, ' ', 10) + //Data Vencimento
                  TGlobal.GetInstance.PreencherEspacoEsquerda(DeleteChar(',', FormatFloat('###0.00', DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_SAIVALOR_DOCUMENTO.AsCurrency)), '0', 12) + //Valor do titulo
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 819); //Espaços

        //Ciar linha
        UClassExportacaoTekSystem.TXTEscreverLinhaArquivo(vLinha);
        //Proximo registro
        DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_SAI.Next;
      end;
    end;
  finally
    //Fechar Query
    DMExportacaoTekSystem.fdqryLISTA_NF_PAGTO_SAI.Close;
  end;
end;

procedure GerarArquivoParticipantes(pTipoNF: string);
var
  vLinha: string;
begin
  //Abrir Query Participantes
  UClassExportacaoTekSystem.AbrirQueryParticipantes(pTipoNF);
  try
    //Ler os dados da query
    if (DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.RecordCount > 0) then
    begin
      DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.First;
      while not(DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.Eof) do
      begin
        // Fornecedores e Clientes
        vLinha := 'X' +
                  TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTESDEST_CNPJ_CPF.AsString), ' ', 14) +
                  TGlobal.GetInstance.PreencherEspacoDireita(TGlobal.GetInstance.iif(Length(Trim(DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTESDEST_CNPJ_CPF.AsString)) > 11, Trim(DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTESDEST_IE_RG.AsString), 'ISENTO') , ' ', 18) +
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTESDEST_NOME.AsString), 1, 40), ' ', 40) +
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTESDEST_ENDERECO.AsString), 1, 35), ' ', 35) +
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTESDEST_BAIRRO.AsString), 1, 30), ' ', 30) +
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTESCID_NOME.AsString), 1, 30), ' ', 30) +
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTESEST_SIGLA.AsString), 1, 2), ' ', 2) +
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTESDEST_COD_MUNICIPIO.AsString), 1, 7), ' ', 7) +
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTESDEST_CEP.AsString), 1, 8), ' ', 8) +
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTESDEST_TELEFONE.AsString), 1, 12), ' ', 12) +
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 10) +
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 4) +
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTESDEST_NUMERO.AsString), 1, 10), ' ', 10) +
                  TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTESDEST_COMPLEMENTO.AsString), 1, 30), ' ', 30) +
                  TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 680);
        //Ciar linha
        UClassExportacaoTekSystem.TXTEscreverLinhaArquivo(vLinha);
        //Proximo registro
        DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.Next;
      end;
    end;

    //Ler os dados da query
    if (DMExportacaoTekSystem.fdqryLISTA_TRANSP.RecordCount > 0) then
    begin
      DMExportacaoTekSystem.fdqryLISTA_TRANSP.First;
      while not(DMExportacaoTekSystem.fdqryLISTA_TRANSP.Eof) do
      begin
        // Transportadores
        if (DMExportacaoTekSystem.fdqryLISTA_TRANSPTRANSP_CPF_CNPJ.AsString <> EmptyStr) then
        begin
          vLinha := 'X' +
                      TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_TRANSPTRANSP_CPF_CNPJ.AsString), ' ', 14) +
                      TGlobal.GetInstance.PreencherEspacoDireita(Trim(DMExportacaoTekSystem.fdqryLISTA_TRANSPTRANSP_IE_RG.AsString), ' ', 18) +
                      TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_TRANSPTRANSP_RSOCIAL_NOME.AsString), 1, 40), ' ', 40) +
                      TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_TRANSPTRANSP_ENDERECO.AsString), 1, 35), ' ', 35) +
                      TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_TRANSPTRANSP_BAIRRO.AsString), 1, 30), ' ', 30) +
                      TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_TRANSPTRANS_CID_NOME.AsString), 1, 30), ' ', 30) +
                      TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_TRANSPTRANS_EST_SIGLA.AsString), 1, 2), ' ', 2) +
                      TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_TRANSPTRANS_CID_COD_MUNICIPIO.AsString), 1, 7), ' ', 7) +
                      TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_TRANSPTRANSP_CEP.AsString), 1, 8), ' ', 8) +
                      TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_TRANSPTRANSP_TELEFONE.AsString), 1, 12), ' ', 12) +
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 10) +
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 4) +
                      TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_TRANSPTRANSP_NUMERO.AsString), 1, 10), ' ', 10) +
                      TGlobal.GetInstance.PreencherEspacoDireita(Copy(Trim(DMExportacaoTekSystem.fdqryLISTA_TRANSPTRANSP_COMPLEMENTO.AsString), 1, 30), ' ', 30) +
                      TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 680);
            //Ciar linha
            UClassExportacaoTekSystem.TXTEscreverLinhaArquivo(vLinha);
        end;
        //Proximo registro
        DMExportacaoTekSystem.fdqryLISTA_TRANSP.Next;
      end;
    end;
  finally
    DMExportacaoTekSystem.fdqryLISTA_PARTICIPANTES.Close;
    DMExportacaoTekSystem.fdqryLISTA_TRANSP.Close;
  end;
end;

procedure GerarArquivoProdutos(pTipoNF: string);
var
  vLinha: string;
begin
  //Abrir Query Produtos
  UClassExportacaoTekSystem.AbrirQueryProdutos(pTipoNF);
  //Ler os dados da query
  if (DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.RecordCount > 0) then
  begin
    DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.First;
    while not(DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.Eof) do
    begin
      vLinha := 'V' +
                TGlobal.GetInstance.PreencherEspacoDireita(DMExportacaoTekSystem.fdqryLISTA_PRODUTOSPRD_ID.AsString, ' ', 14) +
                TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMExportacaoTekSystem.fdqryLISTA_PRODUTOSPRD_DESCRICAO.AsString, 1, 53), ' ', 53) +
                TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMExportacaoTekSystem.fdqryLISTA_PRODUTOSPRD_UN_VENDA.AsString, 1, 3), ' ', 3) +
                TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 15) +
                DeleteChar(',', TGlobal.GetInstance.PreencherEspacoEsquerda(StringReplace(FormatFloat('000.00', DMExportacaoTekSystem.fdqryLISTA_PRODUTOSPRDT_ICMS_ALIQ.AsCurrency), '.', '', [rfReplaceAll, rfIgnoreCase]), ' ', 5)) +
                DeleteChar(',', TGlobal.GetInstance.PreencherEspacoEsquerda(StringReplace(FormatFloat('000.00', DMExportacaoTekSystem.fdqryLISTA_PRODUTOSPRDT_IPI_ALIQ.AsCurrency), '.', '', [rfReplaceAll, rfIgnoreCase]), ' ', 5)) +
                TGlobal.GetInstance.PreencherEspacoEsquerda(DMExportacaoTekSystem.fdqryLISTA_PRODUTOSPRDT_ICMS_ORIGEM.AsString + DMExportacaoTekSystem.fdqryLISTA_PRODUTOSPRDT_ICMS_CST.AsString, ' ', 3) +
                TGlobal.GetInstance.PreencherEspacoEsquerda(DMExportacaoTekSystem.fdqryLISTA_PRODUTOSPRDT_TIPO_PRODUTO.AsString, '0', 2) +
                TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMExportacaoTekSystem.fdqryLISTA_PRODUTOSNCM_CODIGO.AsString, 1, 8), ' ', 8) +
                TGlobal.GetInstance.PreencherEspacoDireita(' ', ' ', 19) +
                TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMExportacaoTekSystem.fdqryLISTA_PRODUTOSPRD_COD_BARRAS.AsString, 1, 30), ' ', 30) +
                TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMExportacaoTekSystem.fdqryLISTA_PRODUTOSPRD_ID.AsString, 1, 35), ' ', 35) +
                TGlobal.GetInstance.PreencherEspacoEsquerda(DMExportacaoTekSystem.fdqryLISTA_PRODUTOSPRDT_PIS_CST_ENT.AsString, '0', 2) +
                TGlobal.GetInstance.PreencherEspacoEsquerda(DMExportacaoTekSystem.fdqryLISTA_PRODUTOSPRDT_CONFINS_CST_ENT.AsString, '0', 2) +
                TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMExportacaoTekSystem.fdqryLISTA_PRODUTOSPRD_DESCRICAO.AsString, 1, 255), ' ', 255) +
                TGlobal.GetInstance.PreencherEspacoDireita('', ' ', 479);
      //Ciar linha
      UClassExportacaoTekSystem.TXTEscreverLinhaArquivo(vLinha);
      //Proximo registro
      DMExportacaoTekSystem.fdqryLISTA_PRODUTOS.Next;
    end;
  end;
end;

function VerificaNFeInutilizada(pNF: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMExportacaoTekSystem.fdtrnsExportacaoTK;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' Select                                                                                                      ');
    Query.SQL.Add('    tb_nota_fiscal_nfe_inut.nfein_empresa                                                                    ');
    Query.SQL.Add(' from tb_nota_fiscal_nfe_inut                                                                                ');
    Query.SQL.Add(' where                                                                                                       ');
    Query.SQL.Add('       (tb_nota_fiscal_nfe_inut.nfein_empresa = :nfein_empresa)                                              ');
    Query.SQL.Add('    and                                                                                                      ');
    Query.SQL.Add('       (:nf_id between tb_nota_fiscal_nfe_inut.nfein_nr_inicial and tb_nota_fiscal_nfe_inut.nfein_nr_final)  ');
    Query.ParamByName('nfein_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_id').AsInteger         := pNF;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := True
    else
      Result := False;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
