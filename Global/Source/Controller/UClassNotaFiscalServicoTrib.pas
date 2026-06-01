unit UClassNotaFiscalServicoTrib;


interface

uses UClassGlobal, DB, UDMBase, FireDAC.Comp.Client, SysUtils, StrUtils;

type
  TNotaFiscalServicoTrib = class
    class procedure FinalizarCadastroTrib(Botao, Acao: string);
    class procedure IniciarCadastroTrib(Acao: string; pAbertura: TParametro);
    class procedure AbrirQueryTrib(pAbertura: TParametro);
    class procedure ExcluirConhecimentoTrib(pNotaFiscal: integer);
    class procedure CarregarRegraTributaria();
    class procedure CalcularValorRegraTributaria();

    class var
      QryItemAnterior, QryItemNovo: TFDQuery;
  end;


implementation

{ TNotaFiscalEmitidaItemTrib }

uses UDMNotaFiscalServico, UClassAuditoria,
  UClassRegraTributariaCalcular, UClassNotaFiscalServico;

class procedure TNotaFiscalServicoTrib.AbrirQueryTrib(
  pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item Nf
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.Close;
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.ParamByName('nst_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.ParamByName('nst_nota_servico').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.Open;
end;

class procedure TNotaFiscalServicoTrib.CalcularValorRegraTributaria;
var
  vNFRegraTributaria: TRegraTributariaCalcular;
begin
  if not(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.Active) then
    Exit;

  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_APLICADA.AsInteger > 0) then
    Exit;

  vNFRegraTributaria := TRegraTributariaCalcular.Create;
  try
    vNFRegraTributaria.REGRA_PRODUTO := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_NAT.AsInteger;
    vNFRegraTributaria.NAT_OP := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NATUREZA_OPERACAO.AsInteger;
    vNFRegraTributaria.CIDADE := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.AsInteger;
    vNFRegraTributaria.REGIME_DEST := 'T';
    vNFRegraTributaria.QTDE_TRIB := 1;
    vNFRegraTributaria.VALOR_TOTAL := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_TOTAL.AsCurrency;
    vNFRegraTributaria.VALOR_IMPOSTOS := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_PIS.AsCurrency
                                       + DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_COFINS.AsCurrency
                                       + DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsCurrency;

    vNFRegraTributaria.REGRA_APLICADA := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_APLICADA.AsInteger;

    // IBS CBS
    vNFRegraTributaria.IBS_CBS_CST := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CST.AsString;
    vNFRegraTributaria.IBS_CBS_CLASS_TRIB := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CLASS_TRIB.AsString;

    //IBS UF
    vNFRegraTributaria.IBS_UF_ALIQ := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_ALIQ.AsCurrency;
    vNFRegraTributaria.IBS_UF_EFET_ALIQ := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_EFET_ALIQ.AsCurrency;
    vNFRegraTributaria.IBS_UF_DIF_ALIQ := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_DIF_ALIQ.AsCurrency;
    vNFRegraTributaria.IBS_UF_RED := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_RED.AsCurrency;

    //IBS Mun
    vNFRegraTributaria.IBS_MUN_ALIQ := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_ALIQ.AsCurrency;
    vNFRegraTributaria.IBS_MUN_EFET_ALIQ := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_EFET_ALIQ.AsCurrency;
    vNFRegraTributaria.IBS_MUN_DIF_ALIQ := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_DIF_ALIQ.AsCurrency;
    vNFRegraTributaria.IBS_MUN_RED := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_RED.AsCurrency;

    //CBS
    vNFRegraTributaria.CBS_ALIQ := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_CBS_ALIQ.AsCurrency;
    vNFRegraTributaria.CBS_EFET_ALIQ := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_CBS_EFET_ALIQ.AsCurrency;
    vNFRegraTributaria.CBS_DIF_ALIQ := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_CBS_DIF_ALIQ.AsCurrency;
    vNFRegraTributaria.CBS_RED := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_CBS_RED.AsCurrency;

    //Tributação Regular
    vNFRegraTributaria.REG_CST := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_REG_CST.AsString;
    vNFRegraTributaria.REG_CLASS_TRIB := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_REG_CLASS_TRIB.AsString;
    vNFRegraTributaria.REG_CBS_ALIQ := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_REG_IBS_UF_ALIQ.AsCurrency;
    vNFRegraTributaria.REG_CBS_ALIQ := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_REG_IBS_MUN_ALIQ.AsCurrency;
    vNFRegraTributaria.REG_CBS_ALIQ := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_REG_CBS_ALIQ.AsCurrency;

    // Compra Governamental
    vNFRegraTributaria.GOV_IBS_UF_ALIQ := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_GOV_IBS_UF_ALIQ.AsCurrency;
    vNFRegraTributaria.GOV_IBS_MUN_ALIQ := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_GOV_IBS_MUN_ALIQ.AsCurrency;
    vNFRegraTributaria.GOV_CBS_ALIQ := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_GOV_CBS_ALIQ.AsCurrency;

    vNFRegraTributaria.CalcularValores();

    // IBS CBS
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CST.AsString := vNFRegraTributaria.IBS_CBS_CST;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CLASS_TRIB.AsString := vNFRegraTributaria.IBS_CBS_CLASS_TRIB;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_BC.AsCurrency := vNFRegraTributaria.IBS_CBS_BC;

    //IBS UF
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_EFET_ALIQ.AsCurrency := vNFRegraTributaria.IBS_UF_EFET_ALIQ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_DIF_VALOR.AsCurrency := vNFRegraTributaria.IBS_UF_DIF_VALOR;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_VALOR_DEV.AsCurrency := vNFRegraTributaria.IBS_UF_VALOR_DEV;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_VALOR.AsCurrency := vNFRegraTributaria.IBS_UF_VALOR;

    //IBS Mun
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_EFET_ALIQ.AsCurrency := vNFRegraTributaria.IBS_MUN_EFET_ALIQ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_DIF_VALOR.AsCurrency := vNFRegraTributaria.IBS_MUN_DIF_VALOR;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_VALOR_DEV.AsCurrency := vNFRegraTributaria.IBS_MUN_VALOR_DEV;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_VALOR.AsCurrency := vNFRegraTributaria.IBS_MUN_VALOR;

    //IBS
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_VALOR.AsCurrency := vNFRegraTributaria.IBS_VALOR;

    //CBS
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_CBS_EFET_ALIQ.AsCurrency := vNFRegraTributaria.CBS_EFET_ALIQ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_CBS_DIF_VALOR.AsCurrency := vNFRegraTributaria.CBS_DIF_VALOR;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_CBS_VALOR_DEV.AsCurrency := vNFRegraTributaria.CBS_VALOR_DEV;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_CBS_VALOR.AsCurrency := vNFRegraTributaria.CBS_VALOR;

    //Tributação Regular
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_REG_IBS_UF_VALOR.AsCurrency := vNFRegraTributaria.REG_IBS_UF_VALOR;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_REG_IBS_MUN_VALOR.AsCurrency := vNFRegraTributaria.REG_IBS_MUN_VALOR;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_REG_CBS_VALOR.AsCurrency := vNFRegraTributaria.REG_CBS_VALOR;

    // Compra Governamental
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_GOV_IBS_UF_VALOR.AsCurrency := vNFRegraTributaria.GOV_IBS_UF_VALOR ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_GOV_IBS_MUN_VALOR.AsCurrency := vNFRegraTributaria.GOV_IBS_MUN_VALOR ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_GOV_CBS_VALOR.AsCurrency := vNFRegraTributaria.GOV_CBS_VALOR ;

  finally
    FreeAndNil(vNFRegraTributaria);
  end;
end;

class procedure TNotaFiscalServicoTrib.CarregarRegraTributaria;
var
  vNFRegraTributaria: TRegraTributariaCalcular;
begin
  if not(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.Active) then
    Exit;

  vNFRegraTributaria := TRegraTributariaCalcular.Create;
  try
    vNFRegraTributaria.REGRA_PRODUTO := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_NAT.AsInteger;
    vNFRegraTributaria.NAT_OP := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NATUREZA_OPERACAO.AsInteger;
    vNFRegraTributaria.REGRA_NAT_OP := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_NAT.AsInteger;
    vNFRegraTributaria.CIDADE := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.AsInteger;
    vNFRegraTributaria.REGIME_DEST := 'T';
    vNFRegraTributaria.QTDE_TRIB := 1;
    vNFRegraTributaria.VALOR_TOTAL := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_TOTAL.AsCurrency;
    vNFRegraTributaria.VALOR_IMPOSTOS := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_PIS.AsCurrency
                                       + DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_COFINS.AsCurrency
                                       + DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS.AsCurrency;

    vNFRegraTributaria.BuscarRegra();
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_APLICADA.AsInteger := vNFRegraTributaria.REGRA_APLICADA;


    // IBS CBS
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CST.AsString := vNFRegraTributaria.IBS_CBS_CST;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CLASS_TRIB.AsString := vNFRegraTributaria.IBS_CBS_CLASS_TRIB;

    //IBS UF
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_ALIQ.AsCurrency := vNFRegraTributaria.IBS_UF_ALIQ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_EFET_ALIQ.AsCurrency := vNFRegraTributaria.IBS_UF_EFET_ALIQ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_DIF_ALIQ.AsCurrency := vNFRegraTributaria.IBS_UF_DIF_ALIQ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_RED.AsCurrency := vNFRegraTributaria.IBS_UF_RED;

    //IBS Mun
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_ALIQ.AsCurrency := vNFRegraTributaria.IBS_MUN_ALIQ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_EFET_ALIQ.AsCurrency := vNFRegraTributaria.IBS_MUN_EFET_ALIQ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_DIF_ALIQ.AsCurrency := vNFRegraTributaria.IBS_MUN_DIF_ALIQ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_RED.AsCurrency := vNFRegraTributaria.IBS_MUN_RED;

    //CBS
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_CBS_ALIQ.AsCurrency := vNFRegraTributaria.CBS_ALIQ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_CBS_EFET_ALIQ.AsCurrency := vNFRegraTributaria.CBS_EFET_ALIQ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_CBS_DIF_ALIQ.AsCurrency := vNFRegraTributaria.CBS_DIF_ALIQ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_CBS_RED.AsCurrency := vNFRegraTributaria.CBS_RED;

    //Tributação Regular
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_REG_CST.AsString := vNFRegraTributaria.REG_CST;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_REG_CLASS_TRIB.AsString := vNFRegraTributaria.REG_CLASS_TRIB;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_REG_IBS_UF_ALIQ.AsCurrency := vNFRegraTributaria.REG_CBS_ALIQ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_REG_IBS_MUN_ALIQ.AsCurrency := vNFRegraTributaria.REG_CBS_ALIQ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_REG_CBS_ALIQ.AsCurrency := vNFRegraTributaria.REG_CBS_ALIQ;


    // Compra Governamental
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_GOV_IBS_UF_ALIQ.AsCurrency := vNFRegraTributaria.GOV_IBS_UF_ALIQ ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_GOV_IBS_MUN_ALIQ.AsCurrency := vNFRegraTributaria.GOV_IBS_MUN_ALIQ ;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_GOV_CBS_ALIQ.AsCurrency := vNFRegraTributaria.GOV_CBS_ALIQ ;


  finally
    FreeAndNil(vNFRegraTributaria);
  end;
end;

class procedure TNotaFiscalServicoTrib.ExcluirConhecimentoTrib(
  pNotaFiscal: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalServico.fdtrnsNotaFiscalServico;

    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_servico_trib             ');
    Query.SQL.Add(' where (nst_empresa = :nst_empresa) and       ');
    Query.SQL.Add('      (nst_nota_servico = :nst_nota_servico)  ');
    Query.ParamByName('nst_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nst_nota_servico').AsInteger := pNotaFiscal;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TNotaFiscalServicoTrib.FinalizarCadastroTrib(Botao,
  Acao: string);
var
  mensagem: string;
  vNotaID, vNotaNumero: string; // Variavel para armazenar ID e Nome para Auditoria
  vProximoCod: String;
  vTamanhoCodigo: Integer;
begin
  if not(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.Active) then
    Exit;

  if (Botao = 'CON') then
  begin
    vNotaID   := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsString;
    vNotaNumero := 'CT-e: ' + DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString;
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A') then
    begin
      // Gravar Nota Item
      if (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.State in [dsEdit, dsInsert]) then
       DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Nota Fiscal
      if (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.Active) and
         (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_NOTA_SERVICO.AsInteger > 0) then
            DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (UClassNotaFiscalServico.vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB;
      UClassAuditoria.AuditarQuery('TB_NOTA_SERVICO', 'NOTA FISCAL SERVICO',
                                   vNotaID, vNotaNumero, Acao, getNow, QryItemAnterior, QryItemNovo,
                                   DMNotaFiscalServico.fdtrnsNotaFiscalServico, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.State in [dsEdit, dsInsert]) then
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.Cancel;
  end;
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.Close;
end;

class procedure TNotaFiscalServicoTrib.IniciarCadastroTrib(Acao: string;
  pAbertura: TParametro);
begin
  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.Close;
  if (Acao = 'I') then
  begin
    if (TGlobal.getinstance.EmpnReformaTributaria <> 'S') then
      Exit;

    // 1 - Abrir o dataset
    TNotaFiscalServicoTrib.AbrirQueryTrib(pAbertura);

    // 2 - Incluir o novo registro
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_NOTA_SERVICO.AsInteger := pAbertura.pInteger01;

    // 4 - Preecher os campos chave
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    TNotaFiscalServicoTrib.AbrirQueryTrib(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    if (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.RecordCount > 0) then
     DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.Edit
    else
    begin
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.Insert;
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_NOTA_SERVICO.AsInteger := pAbertura.pInteger01;
    end;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMNotaFiscalServico.fdtrnsNotaFiscalServico;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.add(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIB.SQL.Text);
    QryItemAnterior.ParamByName('nst_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('nst_nota_servico').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    TNotaFiscalServicoTrib.AbrirQueryTrib(pAbertura);
  end;
end;

end.

