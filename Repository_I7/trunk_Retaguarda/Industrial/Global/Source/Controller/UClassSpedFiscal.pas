unit UClassSpedFiscal;

interface

uses ACBrSpedFiscal, ACBrEFDBlocos, UClassGlobal, System.SysUtils,
     ACBrUtil, ACBrEFDBloco_0, ACBrEFDBloco_0_Class, ACBrEFDBloco_C, ACBrEFDBloco_C_Class, ACBrEFDBloco_H,
     ACBrEFDBloco_D_Class, ACBrEFDBloco_E_Class, ACBrEFDBloco_H_Class, System.StrUtils, Forms, DB, Dialogs, FireDAC.Comp.Client,
     UDMBase, UClassUnidadeMedida, UDMSpedFiscal, System.Variants, System.Classes,
     Vcl.Controls, ACBrEFDBloco_K_Class, System.DateUtils;

function ConvTipoProduto(pTipoProduto: string): TACBrTipoItem;
function ConvCodSituacao(pStatus: string): TACBrSituacaoDocto;
function ConvTipoPag(pGeraFinanceiro, pEntrada: string; pNumeroParcelas: Integer): TACBrTipoPagamento;
function ConvTipoOperacaoVeic(pTipoOpVeic: Integer): TACBrTipoOperacaoVeiculo;
function ConvMotivoInv(pMotivo: string): TACBrMotInv;
function ConvTipoAssinante(pTipoAssinante: Integer): TACBrTipoAssinante;

procedure AbrirQueryLista;
procedure FecharQueryLista;
procedure AbrirQuerySpedFiscal(pAbertura: TParametro);
procedure AbrirQuerySpedFiscalConfig();
procedure FecharQuerySpedFiscalConfig();
procedure AbrirQueryPesquisaInventario();
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure IniciarCadastroConfig(Acao: string);
procedure FinalizarCadastro(Botao, Acao: string);
procedure FinalizarCadastroConfig(Botao, Acao: string);
function ProximoIdSpedFiscal(): Integer;
function ProximoIdSpedFiscalConfig(): Integer;
procedure MostrarProcessoBloco(pMsg: string);

procedure GerarSpedFiscal(pDtInicial, pDtFinal, pDtInventario: TDate; pMes, pAno: Integer; pMotivoInventario: string; pLocal: string = '');
procedure AtualizaDadosGeracaoSped();
function DeleteChar(const Ch: Char; const S: string): string;
procedure GravarUnidade(pUn: string);

procedure AbrirQueryLista1601(pAbertura1601: TParametro);
procedure AbrirQuerySpedFiscal1601(pAbertura: TParametro);
procedure IniciarCadastro1601(Acao: string; pAbertura: TParametro);
procedure FinalizarCadastro1601(Botao, Acao: string);
function ProximoIdSpedFiscal1601(): Integer;

procedure AbrirQueryBloco0_Reg0100();
procedure AbrirQueryBloco0_Reg0150();
procedure AbrirQueryBloco0_Reg0190();
procedure AbrirQueryBloco0_Reg0200();
procedure AbrirQueryBloco0_Reg0220(pProduto: integer);
procedure AbrirQueryBloco0_Reg0400();
procedure AbrirQueryBloco0_Reg0450();

procedure Bloco0;
procedure MontarRegistro0000(pBloco0: TBloco_0);
procedure MontarRegistro0001(pBloco0: TBloco_0);
procedure MontarRegistro0005(pBloco0: TBloco_0);
procedure MontarRegistro0100(pBloco0: TBloco_0);
procedure MontarRegistro0150(pBloco0: TBloco_0);
procedure MontarRegistro0190(pBloco0: TBloco_0);
procedure MontarRegistro0200(pBloco0: TBloco_0);
procedure MontarRegistro0400(pBloco0: TBloco_0);
procedure MontarRegistro0450(pBloco0: TBloco_0);

procedure AbrirQueryBlocoC_RegC100();
procedure AbrirQueryBlocoC_RegC113(pId: Integer);
procedure AbrirQueryBlocoC_RegC170(pNotaId: integer); // Query cotém dados c175 também
procedure AbrirQueryBlocoC_RegC190(pNotaId, pAtividade: integer);
procedure AbrirQueryBlocoC_RegC300();
procedure AbrirQueryBlocoC_RegC320(pDataVenda: TDate);
procedure AbrirQueryBlocoC_RegC321(pAliquota: Currency; pTributacao: string; pDataVenda: TDate);
procedure AbrirQueryBlocoC_RegC400();
procedure AbrirQueryBlocoC_RegC405(pECF: Integer);
procedure AbrirQueryBlocoC_RegC420(pECF, pReducao: Integer);
procedure AbrirQueryBlocoC_RegC425(pECF: Integer; pAliquota: String; pData: TDate);
procedure AbrirQueryBlocoC_RegC490(pECF: Integer; pAliquota: String; pData: TDate);
procedure AbrirQueryBlocoC_RegC500();
procedure AbrirQueryBlocoC_RegC590(pNotaId: integer);

procedure BlocoC;

procedure MontarRegistroC001(pBlocoC: TBloco_C);
procedure MontarRegistroC100(pBlocoC: TBloco_C);
procedure MontarRegistroC113(pBlocoC: TBloco_C; pId: Integer);
procedure MontarRegistroC170(pBlocoC: TBloco_C);
procedure MontarRegistroC175(pBlocoC: TBloco_C);

procedure MontarRegistroC190(pBlocoC: TBloco_C; pUF: string = '');
procedure MontarRegistroC300(pBlocoC: TBloco_C);
procedure MontarRegistroC320(pBlocoC: TBloco_C; pDataVenda: TDate);
procedure MontarRegistroC321(pBlocoC: TBloco_C; pAliquota: Currency; pTributacao: string; pDataVenda: TDate);
procedure MontarRegistroC400(pBlocoC: TBloco_C);
procedure MontarRegistroC405(pBlocoC: TBloco_C);
procedure MontarRegistroC420(pBlocoC: TBloco_C);
procedure MontarRegistroC425(pAliquota: String; pBlocoC: TBloco_C);
procedure MontarRegistroC490(pAliquota: String; pBlocoC: TBloco_C);
procedure MontarRegistroC500(pBlocoC: TBloco_C);
procedure MontarRegistroC590(pBlocoC: TBloco_C);

procedure AbrirQueryBlocoD_RegD100();
procedure AbrirQueryBlocoD_RegD100_Emitido();
procedure AbrirQueryBlocoD_RegD190(pNotaId: integer);
procedure AbrirQueryBlocoD_RegD190_Emitido(pCteId: integer);
procedure AbrirQueryBlocoD_RegD500();
procedure AbrirQueryBlocoD_RegD590(pNotaId: integer);
procedure BlocoD;
procedure MontarRegistroD001(pBlocoD: TBloco_D);
procedure MontarRegistroD100(pBlocoD: TBloco_D);
procedure MontarRegistroD100_Emitido(pBlocoD: TBloco_D);
procedure MontarRegistroD190(pBlocoD: TBloco_D);
procedure MontarRegistroD190_Emitido(pBlocoD: TBloco_D);
procedure MontarRegistroD500(pBlocoD: TBloco_D);
procedure MontarRegistroD590(pBlocoD: TBloco_D);

procedure AbrirQueryBlocoE_RegE510();
procedure BlocoE;
procedure MontarRegistroE001(pBlocoE: TBloco_E);
procedure MontarRegistroE100(pBlocoE: TBloco_E);
procedure MontarRegistroE110(pBlocoE: TBloco_E);
procedure MontarRegistroE111(pBlocoE: TBloco_E);
procedure MontarRegistroE116(pBlocoE: TBloco_E);
procedure MontarRegistroE200(pBlocoE: TBloco_E);
procedure MontarRegistroE210(pBlocoE: TBloco_E);
procedure MontarRegistroE510(pBlocoE: TBloco_E);
procedure LocalizarUFBlogoE_RegE210(pUF: string);
procedure SomarBlocoE_RegE210(pCFOP: string; pValorICMSST: Currency);
procedure SomarBlocoE_RegE110(pEntradaSaida, pCFOP: string; pValorICMS: Currency);

procedure BlocoH;
procedure AbrirQueryBlocoH_RegH005();
procedure AbrirQueryBlocoH_RegH010();
procedure MontarRegistroH001(pBlocoH: TBloco_H);
procedure MontarRegistroH005(pBlocoH: TBloco_H);
procedure MontarRegistroH010(pBlocoH: TBloco_H);
procedure MontarRegistroH020(pBlocoH: TBloco_H);

procedure BlocoK;
procedure AbrirQueryBlocoK_RegK100();
procedure AbrirQueryBlocoK_RegK200();
procedure MontarRegistroK001(pBlocoK: TBloco_K);
procedure MontarRegistroK100(pBlocoK: TBloco_K);
procedure MontarRegistroK200(pBlocoK: TBloco_K);

procedure Bloco1;
procedure AbrirQueryBloco1_Reg1920();

function VerificarSeDevolucao(pCfop: string; pFinalidade: integer): Boolean;

implementation

uses UManSpedFiscal, UClassBanco;

var
  vDtInicial, vDtFinal, vDtInventario, vDataIni, vDataFim: TDate;
  vMes, vAno: Integer;
  vTotalCredICMS, vTotalDebICMS: Currency; // Variável para informar no Bloco E regostro E100
  vBCIcms, vVlrIcms, vBCST, vVlrST, vVlrOutras, vVlrSTFCP: Currency;
  vMotivoinventario: string;
  ParametroAbertura: TParametro;
  Hint: THintWindow;

function ConvTipoProduto(pTipoProduto: string): TACBrTipoItem;
begin
  case AnsiIndexStr(UpperCase(pTipoProduto), ['00', '01','02', '03', '04', '05', '06', '07', '08', '09', '10', '99']) of
    0 : Result := tiMercadoriaRevenda;       // 00 – Mercadoria para Revenda
    1 : Result := tiMateriaPrima;            // 01 – Matéria-Prima;
    2 : Result := tiEmbalagem;               // 02 – Embalagem;
    3 : Result := tiProdutoProcesso;         // 03 – Produto em Processo;
    4 : Result := tiProdutoAcabado;          // 04 – Produto Acabado;
    5 : Result := tiSubproduto;              // 05 – Subproduto;
    6 : Result := tiProdutoIntermediario;    // 06 – Produto Intermediário;
    7 : Result := tiMaterialConsumo;         // 07 – Material de Uso e Consumo;
    8 : Result := tiAtivoImobilizado;        // 08 – Ativo Imobilizado;
    9 : Result := tiServicos;                // 09 – Serviços;
    10: Result := tiOutrosInsumos;           // 10 – Outros Insumos;
    11: Result := tiOutras;                  // 99 – Outras
  end;
end;

function ConvCodSituacao(pStatus: string): TACBrSituacaoDocto;
begin
  case AnsiIndexStr(UpperCase(pStatus), ['T', '01', 'C', '03', 'N', '05', '06', '07', '08', 'E', 'D']) of
    0 : Result := sdRegular;             //  00 Documento regular
    1 : Result := sdExtempRegular;       //  01 Documento regular extemporâneo
    2 : Result := sdCancelado;           //  02 Documento cancelado
    3 : Result := sdCanceladoExtemp;     //  03 Documento cancelado extemporâneo
    4 : Result := sdDoctoDenegado;       //  04 NF-e ou CT-e - Denegado
    5 : Result := sdDoctoNumInutilizada; //  05 NF-e ou CT-e - Numeração inutilizada
    6 : Result := sdFiscalCompl;         //  06 Documento Fiscal Complementar
    7 : Result := sdExtempCompl;         //  07 Documento Fiscal Complementar extemporâneo.
    8 : Result := sdRegimeEspecNEsp;     //  08 Documento Fiscal emitido com base em Regime Especial ou Norma Específica
    9 : Result := sdRegular;             //  00 Documento regular
    10 : Result := sdRegular;             //  00 Documento regular
  end;
end;

function ConvTipoPag(pGeraFinanceiro, pEntrada: string; pNumeroParcelas: Integer): TACBrTipoPagamento;
begin
  if (pGeraFinanceiro = 'S') then
  begin
    if ((pEntrada = 'S') and (pNumeroParcelas <= 1)) then
      Result := tpVista
    else
      Result := tpPrazo;
  end
  else
   Result := tpOutros;
end;

function ConvTipoOperacaoVeic(pTipoOpVeic: Integer): TACBrTipoOperacaoVeiculo;
begin
  case (pTipoOpVeic) of
    1 : Result :=  tovVendaPConcess;  // 0 - Venda para concessionária
    2 : Result :=  tovFaturaDireta;   // 1 - Faturamento direto
    3 : Result :=  tovVendaDireta;    // 2 - Venda direta
    4 : Result :=  tovVendaDConcess;  // 3 - Venda da concessionária
    0 : Result :=  tovVendaOutros;    // 9 - Outros
  end;
end;

function ConvMotivoInv(pMotivo: string): TACBrMotInv;
begin
  case AnsiIndexStr(UpperCase(pMotivo), ['01', '02','03', '04', '05']) of
    0 :  Result := miFinalPeriodo;             // 01 – No final no período;
    1 :  Result := miMudancaTributacao;        // 02 – Na mudança de forma de tributação da mercadoria (ICMS);
    2 :  Result := miBaixaCadastral;           // 03 – Na solicitação da baixa cadastral, paralisação temporária e outras situações;
    3 :  Result := miRegimePagamento;          // 04 – Na alteração de regime de pagamento – condição do contribuinte;
    4 :  Result := miDeterminacaoFiscos;       // 05 – Por determinação dos fiscos.
  end;
end;

function ConvTipoAssinante(pTipoAssinante: Integer): TACBrTipoAssinante;
begin
  case (pTipoAssinante) of
    0 : Result :=  assOutros;               // 6 - Outros
    1 : Result :=  assComercialIndustrial;  // 1 - Comercial/Industrial
    2 : Result :=  assPodrPublico;          // 2 - Poder Público
    3 : Result :=  assResidencial;          // 3 - Residencial/Pessoa física
    4 : Result :=  assPublico;              // 4 - Público
    5 : Result :=  assSemiPublico;          // 5 - Semi-Público
    6 : Result :=  assOutros;               // 6 - Outros
  end;
end;

procedure AbrirQueryLista;
begin
  DMSpedFiscal.fdqryLISTA_SPED_FISCAL.Close;
  DMSpedFiscal.fdqryLISTA_SPED_FISCAL.ParamByName('spf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryLISTA_SPED_FISCAL.Open;
end;

procedure FecharQueryLista;
begin
  DMSpedFiscal.fdqryLISTA_SPED_FISCAL.Close;
  if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
    DMSpedFiscal.fdtrnsSpedFiscal.Commit;
end;

procedure AbrirQuerySpedFiscal(pAbertura: TParametro);
begin
  //Abro Configuração Sped
  AbrirQuerySpedFiscalConfig;
  //Abrir inventários gerados
  AbrirQueryPesquisaInventario();
  //Abrir query 1601
  AbrirQueryLista1601(pAbertura);
  //Abrir Query
  DMSpedFiscal.fdqryTB_SPED_FISCAL.Close;
  DMSpedFiscal.fdqryTB_SPED_FISCAL.ParamByName('spf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryTB_SPED_FISCAL.ParamByName('spf_id').AsInteger := pAbertura.pInteger01;
  DMSpedFiscal.fdqryTB_SPED_FISCAL.Open;
end;

procedure AbrirQuerySpedFiscalConfig();
begin
  DMSpedFiscal.fdqrySPED_FISCAL_CONFIG.Close;
  DMSpedFiscal.fdqrySPED_FISCAL_CONFIG.ParamByName('spfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqrySPED_FISCAL_CONFIG.Open;
end;

procedure AbrirQueryPesquisaInventario();
begin
  DMSpedFiscal.fdqryPESQUISA_INVENTARIO.Close;
  DMSpedFiscal.fdqryPESQUISA_INVENTARIO.ParamByName('inv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryPESQUISA_INVENTARIO.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMSpedFiscal.fdtrnsSpedFiscal.StartTransaction;
  DMSpedFiscal.fdqryTB_SPED_FISCAL.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuerySpedFiscal(pAbertura);

    // 2 - Incluir o novo registro
    DMSpedFiscal.fdqryTB_SPED_FISCAL.Insert;

    // 3 - Buscar o próximo id
    DMSpedFiscal.fdqryTB_SPED_FISCALSPF_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ID.AsInteger := UClassSpedFiscal.ProximoIdSpedFiscal;
    DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ATUALIZADO.AsString := 'N';
    DMSpedFiscal.fdqryTB_SPED_FISCALSPF_GERAR_BLOCO_H.AsString := 'N';
    DMSpedFiscal.fdqryTB_SPED_FISCALSPF_GERAR_BLOCO_K.AsString := 'N';
    DMSpedFiscal.fdqryTB_SPED_FISCALSPF_FINALIDADE.AsInteger := 0;
    DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ATIVIDADE.AsInteger := 2;

    // 4 - Preecher os campos chave
  end;
  if ((Acao = 'A') or (Acao = 'G')) then
  begin
    // 1 - Abrir o dataset
    AbrirQuerySpedFiscal(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMSpedFiscal.fdqryTB_SPED_FISCAL.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuerySpedFiscal(pAbertura);
  end;
end;

procedure IniciarCadastroConfig(Acao: string);
begin
  DMSpedFiscal.fdtrnsSpedFiscal.StartTransaction;
  DMSpedFiscal.fdqrySPED_FISCAL_CONFIG.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    AbrirQuerySpedFiscalConfig;

    // 2 - Incluir o novo registro
    DMSpedFiscal.fdqrySPED_FISCAL_CONFIG.Insert;

    // 3 - Buscar o próximo id
    DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_ID.AsInteger := UClassSpedFiscal.ProximoIdSpedFiscalConfig;

    // 4 - Preecher os campos chave
    DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_PERFIL.AsString := 'B';
    DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_GER_REG_NF.AsString := 'S';
    DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_GER_REG_CUPONS.AsString := 'S';
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuerySpedFiscalConfig;
    // 2 - Colocar o dataset em modo de edição
    DMSpedFiscal.fdqrySPED_FISCAL_CONFIG.Edit;

    if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_NATUREZA_OPERACAO.AsString = EmptyStr) then
      DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_NATUREZA_OPERACAO.AsString := 'S';
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuerySpedFiscalConfig;
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') or (Acao = 'G') then
    begin
      if (DMSpedFiscal.fdqryTB_SPED_FISCAL.State in [dsEdit, dsInsert]) then
        DMSpedFiscal.fdqryTB_SPED_FISCAL.Post;
      if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
        DMSpedFiscal.fdtrnsSpedFiscal.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMSpedFiscal.fdqryTB_SPED_FISCAL.Delete;
      if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
        DMSpedFiscal.fdtrnsSpedFiscal.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMSpedFiscal.fdqryTB_SPED_FISCAL.State in [dsEdit]) then
      DMSpedFiscal.fdqryTB_SPED_FISCAL.Cancel;
    if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
      DMSpedFiscal.fdtrnsSpedFiscal.Rollback;
  end;
  DMSpedFiscal.fdqryTB_SPED_FISCAL.Close;
  DMSpedFiscal.fdqrySPED_FISCAL_CONFIG.Close;
end;

procedure FinalizarCadastroConfig(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIG.State in [dsEdit, dsInsert]) then
        DMSpedFiscal.fdqrySPED_FISCAL_CONFIG.Post;
      if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
        DMSpedFiscal.fdtrnsSpedFiscal.Commit;
    end
  end;
  if (Botao = 'CAN') then
  begin
    if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIG.State in [dsEdit]) then
      DMSpedFiscal.fdqrySPED_FISCAL_CONFIG.Cancel;
    if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
      DMSpedFiscal.fdtrnsSpedFiscal.Rollback;
  end;
  DMSpedFiscal.fdqrySPED_FISCAL_CONFIG.Close;
end;

function ProximoIdSpedFiscal(): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMSpedFiscal.fdtrnsSpedFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_sped_fiscal.spf_id), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_sped_fiscal                                           ');
    Query.SQL.Add('where                                                         ');
    Query.SQL.Add('  (tb_sped_fiscal.spf_empresa = :spf_empresa)                 ');
    Query.ParamByName('spf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function ProximoIdSpedFiscalConfig(): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMSpedFiscal.fdtrnsSpedFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_sped_fiscal_config.spfc_id), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_sped_fiscal_config                                            ');
    Query.SQL.Add('where                                                                 ');
    Query.SQL.Add('  (tb_sped_fiscal_config.spfc_empresa = :spfc_empresa)                ');
    Query.ParamByName('spfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

//Incluir 1601
procedure AbrirQueryLista1601(pAbertura1601: TParametro);
begin
  //Abrir Query
  DMSpedFiscal.fdqryLISTA_1601.Close;
  DMSpedFiscal.fdqryLISTA_1601.ParamByName('sfd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryLISTA_1601.ParamByName('sfd_sped_fiscal').AsInteger := pAbertura1601.pInteger01;
  DMSpedFiscal.fdqryLISTA_1601.Open;
end;

procedure AbrirQuerySpedFiscal1601(pAbertura: TParametro);
begin
  // Abrir Query Lookup Banco
  UClassBanco.AbrirQueryLista;

  //Abrir Query
  DMSpedFiscal.fdqryTB_1601.Close;
  DMSpedFiscal.fdqryTB_1601.ParamByName('sfd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryTB_1601.ParamByName('sfd_sped_fiscal').AsInteger := pAbertura.pInteger01;
  DMSpedFiscal.fdqryTB_1601.ParamByName('sfd_sequencial').AsInteger := pAbertura.pInteger02;
  DMSpedFiscal.fdqryTB_1601.Open;
end;

procedure IniciarCadastro1601(Acao: string; pAbertura: TParametro);
begin
  DMSpedFiscal.fdtrnsSpedFiscal.StartTransaction;
  DMSpedFiscal.fdqryTB_1601.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuerySpedFiscal1601(pAbertura);

    // 2 - Incluir o novo registro
    DMSpedFiscal.fdqryTB_1601.Insert;

    // 3 - Buscar o próximo id
    DMSpedFiscal.fdqryTB_1601SFD_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMSpedFiscal.fdqryTB_1601SFD_SEQUENCIAL.AsInteger := UClassSpedFiscal.ProximoIdSpedFiscal1601;
    DMSpedFiscal.fdqryTB_1601SFD_SPED_FISCAL.AsInteger := DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ID.AsInteger;

    // 4 - Preecher os campos chave
  end;
  if ((Acao = 'A') or (Acao = 'G')) then
  begin
    // 1 - Abrir o dataset
    AbrirQuerySpedFiscal1601(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMSpedFiscal.fdqryTB_1601.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuerySpedFiscal1601(pAbertura);
  end;
end;

procedure FinalizarCadastro1601(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') or (Acao = 'G') then
    begin
      if (DMSpedFiscal.fdqryTB_1601.State in [dsEdit, dsInsert]) then
        DMSpedFiscal.fdqryTB_1601.Post;
      if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
        DMSpedFiscal.fdtrnsSpedFiscal.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMSpedFiscal.fdqryTB_1601.Delete;
      if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
        DMSpedFiscal.fdtrnsSpedFiscal.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMSpedFiscal.fdqryTB_1601.State in [dsEdit]) then
      DMSpedFiscal.fdqryTB_1601.Cancel;
    if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
      DMSpedFiscal.fdtrnsSpedFiscal.Rollback;
  end;
  DMSpedFiscal.fdqryTB_1601.Close;
end;

function ProximoIdSpedFiscal1601(): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMSpedFiscal.fdtrnsSpedFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_sped_fiscal_1601.sfd_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_sped_fiscal_1601                                                   ');
    Query.SQL.Add('where                                                                      ');
    Query.SQL.Add('  (tb_sped_fiscal_1601.sfd_empresa = :sfd_empresa)                         ');
    Query.SQL.Add(' and                                                                       ');
    Query.SQL.Add('  (tb_sped_fiscal_1601.sfd_sped_fiscal = :sfd_sped_fiscal)                 ');
    Query.ParamByName('sfd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('sfd_sped_fiscal').AsInteger := DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ID.AsInteger;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure GerarSpedFiscal(pDtInicial, pDtFinal, pDtInventario: TDate; pMes, pAno: Integer; pMotivoInventario: string; pLocal: string = '');
begin
  // Limpar variaveis e Memory Table usados para armazenar calculos pro BLOCO E
  vTotalCredICMS := 0;
  vTotalDebICMS := 0;

  if not(DMSpedFiscal.fdmtbBlocoE_RegE210.Active) then
    DMSpedFiscal.fdmtbBlocoE_RegE210.Open;

  DMSpedFiscal.fdmtbBlocoE_RegE210.EmptyDataSet;

  vDtInicial := pDtInicial;
  vDtFinal := pDtFinal;
  vDtInventario := pDtInventario;
  vDataIni := pDtInicial;
  vDataFim := pDtFinal;
  vMes := pMes;
  vAno := pAno;

  //vGeraInventario := pGerarInventario;
  vMotivoinventario := pMotivoInventario;

  if (not (DirectoryExists(TGlobal.GetInstance.EmpCaminhoDocFiscais + 'SpedFiscal\'))) then
    CreateDir(TGlobal.GetInstance.EmpCaminhoDocFiscais + 'SpedFiscal\');

  DMSpedFiscal.ACBrSPEDFiscal.Path := TGlobal.GetInstance.EmpCaminhoDocFiscais + 'SpedFiscal\';

  DMSpedFiscal.ACBrSPEDFiscal.Arquivo := 'SpedFiscal' +
                                         '-' +
                                         TGlobal.GetInstance.EmpCnpj +
                                         '-' +
                                         TGlobal.GetInstance.RetornaMesPorExtenso(vMes) +
                                         '-' +
                                         FormatFloat('0000', vAno) +
                                         '.txt';

  DMSpedFiscal.ACBrSPEDFiscal.DT_INI := vDtInicial;
  DMSpedFiscal.ACBrSPEDFiscal.DT_FIN := vDtFinal;

  try
    UClassSpedFiscal.MostrarProcessoBloco('Gerando bloco 0');
    UClassSpedFiscal.Bloco0;

    UClassSpedFiscal.MostrarProcessoBloco('Gerando bloco C');
    UClassSpedFiscal.BlocoC;

    UClassSpedFiscal.MostrarProcessoBloco('Gerando bloco D');
    UClassSpedFiscal.BlocoD;

    UClassSpedFiscal.MostrarProcessoBloco('Gerando bloco E');
    UClassSpedFiscal.BlocoE;

    if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_GERAR_BLOCO_H.AsString = 'S') then
    begin
      UClassSpedFiscal.MostrarProcessoBloco('Gerando bloco H');
      UClassSpedFiscal.BlocoH;
    end;

    if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_GERAR_BLOCO_K.AsString = 'S') then
    begin
      UClassSpedFiscal.MostrarProcessoBloco('Gerando bloco K');
      UClassSpedFiscal.BlocoK;
    end;

    UClassSpedFiscal.MostrarProcessoBloco('Gerando bloco 1');
    UClassSpedFiscal.Bloco1;

    UClassSpedFiscal.MostrarProcessoBloco('Sped Fiscal gerado com sucesso.');
    DMSpedFiscal.ACBrSPEDFiscal.SaveFileTXT;
  finally
    FreeAndNil(Hint);
  end;
  // Fechar Memory Table que armazena calculos pro BLOCO E
  DMSpedFiscal.fdmtbBlocoE_RegE210.Close;
end;

procedure AbrirQueryBloco0_Reg0100();
begin
  DMSpedFiscal.fdqryBloco0_Reg0100.Close;
  DMSpedFiscal.fdqryBloco0_Reg0100.ParamByName('econ_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBloco0_Reg0100.Open;
end;

procedure AbrirQueryBloco0_Reg0150();
begin
  DMSpedFiscal.fdqryBloco0_Reg0150.Close;
  DMSpedFiscal.fdqryBloco0_Reg0150.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBloco0_Reg0150.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBloco0_Reg0150.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedFiscal.fdqryBloco0_Reg0150.Open;

  //Ct-e emitidos
  DMSpedFiscal.fdqryBloco0_Reg0150_Emitido.Close;
  DMSpedFiscal.fdqryBloco0_Reg0150_Emitido.ParamByName('cte_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBloco0_Reg0150_Emitido.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBloco0_Reg0150_Emitido.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedFiscal.fdqryBloco0_Reg0150_Emitido.Open;
end;

procedure AbrirQueryBloco0_Reg0190();
begin
  DMSpedFiscal.fdqryBloco0_Reg0190.Close;
  DMSpedFiscal.fdqryBloco0_Reg0190.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBloco0_Reg0190.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBloco0_Reg0190.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedFiscal.fdqryBloco0_Reg0190.Open;
end;

procedure AbrirQueryBloco0_Reg0200();
var
  SqlPadrao: String;
begin
  DMSpedFiscal.fdqryBloco0_Reg0200.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMSpedFiscal.fdqryBloco0_Reg0200);
  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Clear;
  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add(SqlPadrao);
  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add(' where (tb_produto.prd_empresa = :prd_empresa)                                                                                                                                                                    ');
//  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add(' and                                                                                                                                                                                                              ');
//  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('   (tb_produto_tributo.prdt_tipo_produto <> ''07'')                                                                                                                                                               ');
  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add(' and                                                                                                                                                                                                              ');
  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add(' (tb_produto.prd_id in ( select tb_nota_fiscal_item.nfi_produto from tb_nota_fiscal_item                                                                                                                          ');
  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                 left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)                 ');
  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                 left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id)   ');
  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                 where                                                                                                                                                                            ');
  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                   (tb_nota_fiscal_item.nfi_empresa = :prd_empresa)                                                                                                                               ');
  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                 and                                                                                                                                                                              ');
  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                   (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :data_final)                                                                                                           ');
  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                 and                                                                                                                                                                              ');
  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                   (tb_natureza_operacao.nop_emitir_receber = ''R'')                                                                                                                              ');
  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                 and                                                                                                                                                                              ');
  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                   (tb_nota_fiscal.nf_modelo in (''55'', ''01'', ''1B'', ''04'', ''65''))                                                                                                         ');
  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                               )                                                                                                                                                                                  ');

  if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_GER_REG_CUPONS.AsString = 'S') then
  begin
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add(' or                                                                                                                                                                                                               ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add(' (tb_produto.prd_id in ( select tb_cupom_fiscal_item.cfii_produto from tb_cupom_fiscal_item                                                                                                                       ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                 left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)       ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                 left outer join tb_ecf on (tb_cupom_fiscal.cfi_empresa = tb_ecf.ecf_empresa) and (tb_cupom_fiscal.cfi_ecf = tb_ecf.ecf_id)                                                       ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                 where                                                                                                                                                                            ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                   (tb_cupom_fiscal_item.cfii_empresa = :prd_empresa)                                                                                                                             ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                 and                                                                                                                                                                              ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                   (tb_cupom_fiscal.cfi_dt_emissao between :data_inicial and :data_final)                                                                                                         ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                 and                                                                                                                                                                              ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                   (tb_cupom_fiscal.cfi_situacao <> ''C'')                                                                                                                                        ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                 and                                                                                                                                                                              ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                   (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                                                                                                                                  ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                 and                                                                                                                                                                              ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                   (tb_ecf.ecf_status <> ''I'')                                                                                                                                                   ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                       )                                                                                                                                                                                          ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add(' )                                                                                                                                                                                                                ');
  end;

  //Se pedir para gerar o inventário
  if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_COD_INVENTARIO.AsInteger > 0) then
  begin
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('or                                                          ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('    (tb_produto.prd_id in (                                    ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                            select distinct (tb_inventario_item.invi_produto)              ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                            from tb_inventario_item                                        ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                            where                                                          ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                ((tb_inventario_item.invi_empresa = :prd_empresa)          ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                              and                                                          ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                (tb_inventario_item.invi_inventario = :invi_inventario)    ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                              and                                                          ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                (tb_inventario_item.invi_produto = tb_produto.prd_id)      ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                              and                                                          ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                                (tb_inventario_item.invi_qtde_calculado > 0))              ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('                          )                                                                ');
    DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add('    )                                                          ');
  end;

  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.Add(' )                                                            ');

  DMSpedFiscal.fdqryBloco0_Reg0200.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBloco0_Reg0200.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBloco0_Reg0200.ParamByName('data_final').AsDate := vDtFinal;

  if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_COD_INVENTARIO.AsInteger > 0) then
    DMSpedFiscal.fdqryBloco0_Reg0200.ParamByName('invi_inventario').AsInteger := DMSpedFiscal.fdqryTB_SPED_FISCALSPF_COD_INVENTARIO.AsInteger;

  DMSpedFiscal.fdqryBloco0_Reg0200.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql0200.txt');

  DMSpedFiscal.fdqryBloco0_Reg0200.Open;
end;

procedure AbrirQueryBloco0_Reg0220(pProduto: integer);
begin
  DMSpedFiscal.fdqryBloco0_Reg0220.Close;
  DMSpedFiscal.fdqryBloco0_Reg0220.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBloco0_Reg0220.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBloco0_Reg0220.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedFiscal.fdqryBloco0_Reg0220.ParamByName('nfi_produto').AsInteger := pProduto;
  DMSpedFiscal.fdqryBloco0_Reg0220.Open;
end;

procedure AbrirQueryBloco0_Reg0400();
begin
  DMSpedFiscal.fdqryBloco0_Reg0400.Close;
  DMSpedFiscal.fdqryBloco0_Reg0400.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBloco0_Reg0400.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBloco0_Reg0400.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedFiscal.fdqryBloco0_Reg0400.Open;
end;

procedure AbrirQueryBloco0_Reg0450();
begin
  DMSpedFiscal.fdqryBloco0_Reg0450.Close;
  DMSpedFiscal.fdqryBloco0_Reg0450.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBloco0_Reg0450.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBloco0_Reg0450.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedFiscal.fdqryBloco0_Reg0450.Open;
end;


procedure Bloco0();
begin
  // BLOCO 0: ABERTURA, IDENTIFICAÇÃO E REFERÊNCIAS.

  //  REGISTRO 0000: ABERTURA DO ARQUIVO DIGITAL E IDENTIFICAÇÃO DA ENTIDADE
  UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro 0000');
  UClassSpedFiscal.MontarRegistro0000(DMSpedFiscal.ACBrSpedFiscal.Bloco_0);

  // REGISTRO 0001: ABERTURA DO BLOCO 0
  UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro 0001');
  UClassSpedFiscal.MontarRegistro0001(DMSpedFiscal.ACBrSpedFiscal.Bloco_0);

  //  REGISTRO 0005: DADOS COMPLEMENTARES DA ENTIDADE
  UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro 0005');
  UClassSpedFiscal.MontarRegistro0005(DMSpedFiscal.ACBrSpedFiscal.Bloco_0);

  //  REGISTRO 0100: DADOS DO CONTABILISTA
  UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro 0100');
  UClassSpedFiscal.MontarRegistro0100(DMSpedFiscal.ACBrSpedFiscal.Bloco_0);

  // Registro 0150 - Participantes (Clientes e Forncedores)
  UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro 0150');
  UClassSpedFiscal.MontarRegistro0150(DMSpedFiscal.ACBrSpedFiscal.Bloco_0);

  // Alterado 03-02-2015 0190 informado a medida que for aparecendo as un nos outros registros
  // REGISTRO 0190: IDENTIFICAÇÃO DAS UNIDADES DE MEDIDA
  //UClassSpedFiscal.MontarRegistro0190(DMSpedFiscal.ACBrSpedFiscal.Bloco_0);

  // REGISTRO 0200: TABELA DE IDENTIFICAÇÃO DO ITEM (PRODUTO E SERVIÇOS)
  UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro 0200');
  UClassSpedFiscal.MontarRegistro0200(DMSpedFiscal.ACBrSpedFiscal.Bloco_0);

  // REGISTRO 0400: TABELA DE NATUREZA DA OPERAÇÃO/PRESTAÇÃO
  UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro 0400');
  UClassSpedFiscal.MontarRegistro0400(DMSpedFiscal.ACBrSpedFiscal.Bloco_0);

  if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_ALIQUOTA_APURACAO.AsCurrency > 0) then
  begin
    // Registro 0450: Tabela de Informação Complementar do Documento Fiscal
    UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro 0450');
    UClassSpedFiscal.MontarRegistro0450(DMSpedFiscal.ACBrSpedFiscal.Bloco_0);
  end;
end;

procedure MontarRegistro0000(pBloco0: TBloco_0);
var
  vAno: Integer;
begin
  // REGISTRO 0000: ABERTURA DO ARQUIVO DIGITAL E IDENTIFICAÇÃO DA ENTIDADE
  with pBloco0.Registro0000New do
  begin
    vAno := YearOf(vDataIni);

    case vAno of
      2016 : COD_VER := StrToCodVer('010');
      2017 : COD_VER := StrToCodVer('011');
      2018 : COD_VER := StrToCodVer('012');
      2019 : COD_VER := StrToCodVer('013');
      2020 : COD_VER := StrToCodVer('014');
      2021 : COD_VER := StrToCodVer('015');
      2022 : COD_VER := StrToCodVer('016');
      2023 : COD_VER := StrToCodVer('017');
      2024 : COD_VER := StrToCodVer('018');
      2025 : COD_VER := StrToCodVer('019');
      2026 : COD_VER := StrToCodVer('020');
      2027 : COD_VER := StrToCodVer('021');
      2028 : COD_VER := StrToCodVer('022');
      2029 : COD_VER := StrToCodVer('023');
      2030 : COD_VER := StrToCodVer('024');
    end;

    if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_FINALIDADE.AsInteger = 0) then
      COD_FIN := raOriginal
    else
      COD_FIN := raSubstituto;

    NOME := Trim(TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpRazao_social));
    CNPJ := Trim(TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpCnpj));
    UF := TGlobal.GetInstance.EstSigla;
    IE := Trim(TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpIe));
    COD_MUN := StrtoInt(TGlobal.GetInstance.CidCodigoMunicipio);
    IM := '';
    SUFRAMA := '';

    if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_PERFIL.AsString = 'A') then
      IND_PERFIL := pfPerfilA
    else
    if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_PERFIL.AsString = 'B') then
      IND_PERFIL := pfPerfilB
    else
    if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_PERFIL.AsString = 'C') then
      IND_PERFIL := pfPerfilC
    else
    if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_PERFIL.AsString = 'D') then
      IND_PERFIL := pfPerfilD;

    if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ATIVIDADE.AsInteger = 0) then
      IND_ATIV := atIndustrial
    else
      IND_ATIV := atOutros;
  end;
end;

procedure MontarRegistro0001(pBloco0: TBloco_0);
begin
  // REGISTRO 0001: ABERTURA DO BLOCO 0
  with pBloco0.Registro0001New do
  begin
    IND_MOV := imComDados;
  end;

  if (TGlobal.GetInstance.EmpTipoEmpresa = 'I') then
  begin
    // REGISTRO 0002: CLASSIFICAÇÃO DO ESTABELECIMENTO INDUSTRIAL OU EQUIPARADO A INDUSTRIAL
    with pBloco0.Registro0002New do
    begin
      CLAS_ESTAB_IND := TGlobal.GetInstance.EmpClassificaoIPI;
    end;
  end;
end;

procedure MontarRegistro0005(pBloco0: TBloco_0);
begin
//  REGISTRO 0005: DADOS COMPLEMENTARES DA ENTIDADE
  with pBloco0.Registro0005New do
  begin
    FANTASIA    := Trim(TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpFantasia));
    CEP         := TGlobal.GetInstance.EmpCep;
    ENDERECO    := Trim(TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpEndereco));
    NUM         := Trim(TGlobal.GetInstance.EmpNumero);
    COMPL       := Trim(TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpComplemento));
    BAIRRO      := Trim(TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpBairro));
    FONE := TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpTelefone);
    FAX := TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpFax);
    EMAIL := Trim(TGlobal.GetInstance.EmpEmail);
  end;
end;

procedure MontarRegistro0100(pBloco0: TBloco_0);
begin
// REGISTRO 0100: DADOS DO CONTABILISTA
  UClassSpedFiscal.AbrirQueryBloco0_Reg0100;
  with pBloco0.Registro0100New do
  begin
    NOME     := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0100ECON_NOME.AsString));
    CPF      := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0100ECON_CPF.AsString));
    CRC      := Trim(DMSpedFiscal.fdqryBloco0_Reg0100ECON_CRC.AsString);
    CNPJ     := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0100ECON_CNPJ.AsString));
    CEP      := Trim(DMSpedFiscal.fdqryBloco0_Reg0100ECON_CEP.AsString);
    ENDERECO := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0100ECON_ENDERECO.AsString));
    NUM      := Trim(DMSpedFiscal.fdqryBloco0_Reg0100ECON_NUMERO.AsString);
    COMPL    := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0100ECON_COMPLEMENTO.AsString));
    BAIRRO   := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0100ECON_BAIRRO.AsString));
    FONE     := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0100ECON_TELEFONE.AsString));
    FAX      := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0100ECON_FAX.AsString));
    EMAIL    := Trim(DMSpedFiscal.fdqryBloco0_Reg0100ECON_EMAIL.AsString);
    if (DMSpedFiscal.fdqryBloco0_Reg0100CID_CODIGO_MUNICIPIO.AsString <> EmptyStr) then
      COD_MUN  := DMSpedFiscal.fdqryBloco0_Reg0100CID_CODIGO_MUNICIPIO.AsInteger;
  end;
  DMSpedFiscal.fdqryBloco0_Reg0100.Close;
end;

procedure MontarRegistro0150(pBloco0: TBloco_0);
var
  vCodMun: integer;
begin
  vCodMun := 0;
  // Registro 0150 - Participantes (Clientes e Forncedores)
  UClassSpedFiscal.AbrirQueryBloco0_Reg0150;
  DMSpedFiscal.fdqryBloco0_Reg0150.First;
  while not (DMSpedFiscal.fdqryBloco0_Reg0150.Eof) do
  begin
    if (DMSpedFiscal.fdqryBloco0_Reg0150DEST_CNPJ_CPF.AsString <> EmptyStr) then
    begin
      with pBloco0.Registro0150new do
      begin
        if (DMSpedFiscal.fdqryBloco0_Reg0150DEST_COD_MUNICIPIO.AsString = EmptyStr) then
          vCodMun := 9999999
        else
          vCodMun := DMSpedFiscal.fdqryBloco0_Reg0150DEST_COD_MUNICIPIO.AsInteger;
        // ex: cliente = C10707745616 fornecedor = F10707745616
        COD_PART := Trim(DMSpedFiscal.fdqryBloco0_Reg0150NOP_DESTINATARIO_REMETENTE.AsString + TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0150DEST_CNPJ_CPF.AsString));
        NOME     := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0150DEST_NOME.AsString));
        COD_PAIS := '1058';
        COD_MUN  := vCodMun;
        SUFRAMA  := '';
        ENDERECO := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0150DEST_ENDERECO.AsString));
        NUM      := Trim(DMSpedFiscal.fdqryBloco0_Reg0150DEST_NUMERO.AsString);
        COMPL    := Trim(TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.RemovePalavra(DMSpedFiscal.fdqryBloco0_Reg0150DEST_COMPLEMENTO.AsString, sLineBreak)));
        BAIRRO   := Trim(TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.RemovePalavra(DMSpedFiscal.fdqryBloco0_Reg0150DEST_BAIRRO.AsString, sLineBreak)));
        // Se for pessoa Juridica
        if (DMSpedFiscal.fdqryBloco0_Reg0150DEST_TIPO_PESSOA.AsString = 'J') then
        begin
          CNPJ := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0150DEST_CNPJ_CPF.AsString));
          if (Trim(DMSpedFiscal.fdqryBloco0_Reg0150DEST_IE_RG.AsString) <> 'ISENTO') then
            IE   := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0150DEST_IE_RG.AsString));
        end
        else
        if (DMSpedFiscal.fdqryBloco0_Reg0150DEST_TIPO_PESSOA.AsString = 'F') then
          CPF := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0150DEST_CNPJ_CPF.AsString));
      end;
    end;

    DMSpedFiscal.fdqryBloco0_Reg0150.Next;
  end;

  //Participante Ct-e Emitido
  DMSpedFiscal.fdqryBloco0_Reg0150_Emitido.First;
  while not (DMSpedFiscal.fdqryBloco0_Reg0150_Emitido.Eof) do
  begin
    if (DMSpedFiscal.fdqryBloco0_Reg0150_EmitidoDEST_CNPJ_CPF.AsString <> EmptyStr) then
    begin
      with pBloco0.Registro0150new do
      begin
        if (DMSpedFiscal.fdqryBloco0_Reg0150_EmitidoDEST_COD_MUNICIPIO.AsString = EmptyStr) then
          vCodMun := 9999999
        else
          vCodMun := DMSpedFiscal.fdqryBloco0_Reg0150_EmitidoDEST_COD_MUNICIPIO.AsInteger;

        COD_PART := Trim('T' + TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0150_EmitidoDEST_CNPJ_CPF.AsString));
        NOME     := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0150_EmitidoDEST_NOME.AsString));
        COD_PAIS := '1058';
        COD_MUN  := vCodMun;
        SUFRAMA  := '';
        ENDERECO := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0150_EmitidoDEST_ENDERECO.AsString));
        NUM      := Trim(DMSpedFiscal.fdqryBloco0_Reg0150_EmitidoDEST_NUMERO.AsString);
        COMPL    := Trim(TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.RemovePalavra(DMSpedFiscal.fdqryBloco0_Reg0150DEST_COMPLEMENTO.AsString, sLineBreak)));
        BAIRRO   := Trim(TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.RemovePalavra(DMSpedFiscal.fdqryBloco0_Reg0150DEST_BAIRRO.AsString, sLineBreak)));

        // Se for pessoa Juridica
        if (DMSpedFiscal.fdqryBloco0_Reg0150_EmitidoDEST_TIPO_PESSOA.AsString = 'J') then
        begin
          CNPJ := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0150_EmitidoDEST_CNPJ_CPF.AsString));
          if (Trim(DMSpedFiscal.fdqryBloco0_Reg0150_EmitidoDEST_IE_RG.AsString) <> 'ISENTO') then
            IE   := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0150_EmitidoDEST_IE_RG.AsString));
        end
        else
        if (DMSpedFiscal.fdqryBloco0_Reg0150_EmitidoDEST_TIPO_PESSOA.AsString = 'F') then
          CPF := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0150_EmitidoDEST_CNPJ_CPF.AsString));
      end;
    end;
    DMSpedFiscal.fdqryBloco0_Reg0150_Emitido.Next;
  end;

  //Registro 1601
  if (DMSpedFiscal.fdqryLISTA_1601.RecordCount > 0) then
  begin
    DmSpedFiscal.fdqryLISTA_1601.First;
    while not(DmSpedFiscal.fdqryLISTA_1601.Eof) do
    begin
      if not(DMSpedFiscal.fdqryLISTA_1601SFD_COD_PART_IP.AsString = EmptyStr) then
      begin
        with pBloco0.Registro0150new do
        begin
          if (DMSpedFiscal.fdqryLISTA_1601BCO_COD_MUN_PAG.AsString = EmptyStr) then
            vCodMun := 9999999
          else
            vCodMun := DMSpedFiscal.fdqryLISTA_1601BCO_COD_MUN_PAG.AsInteger;

          COD_PART := Trim('P' + TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryLISTA_1601BCO_CNPJ_PAG.AsString));
          NOME     := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryLISTA_1601BCO_NOME_PAG.AsString));
          COD_PAIS := '1058';
          COD_MUN  := vCodMun;
          SUFRAMA  := '';
          ENDERECO := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryLISTA_1601BCO_END_PAG.AsString));
          NUM      := Trim(DMSpedFiscal.fdqryLISTA_1601BCO_NUM_PAG.AsString);
          COMPL    := Trim(TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.RemovePalavra(DMSpedFiscal.fdqryLISTA_1601BCO_COM_PAG.AsString, sLineBreak)));
          BAIRRO   := Trim(TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.RemovePalavra(DMSpedFiscal.fdqryLISTA_1601BCO_BAI_PAG.AsString, sLineBreak)));
          CNPJ := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryLISTA_1601BCO_CNPJ_PAG.AsString));
          if (Trim(DMSpedFiscal.fdqryLISTA_1601BCO_IE_PAG.AsString) <> 'ISENTO') then
            IE := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryLISTA_1601BCO_IE_PAG.AsString));
        end;
      end;

      if not(DMSpedFiscal.fdqryLISTA_1601SFD_COD_PART_IT.AsString = EmptyStr) then
      begin
        with pBloco0.Registro0150new do
        begin
          if (DMSpedFiscal.fdqryLISTA_1601BCO_COD_MUN_INT.AsString = EmptyStr) then
            vCodMun := 9999999
          else
            vCodMun := DMSpedFiscal.fdqryLISTA_1601BCO_COD_MUN_INT.AsInteger;

          COD_PART := Trim('I' + TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryLISTA_1601BCO_CNPJ_INT.AsString));
          NOME     := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryLISTA_1601BCO_NOME_INT.AsString));
          COD_PAIS := '1058';
          COD_MUN  := vCodMun;
          SUFRAMA  := '';
          ENDERECO := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryLISTA_1601BCO_END_INT.AsString));
          NUM      := Trim(DMSpedFiscal.fdqryLISTA_1601BCO_NUM_INT.AsString);
          COMPL    := Trim(TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.RemovePalavra(DMSpedFiscal.fdqryLISTA_1601BCO_COM_INT.AsString, sLineBreak)));
          BAIRRO   := Trim(TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.RemovePalavra(DMSpedFiscal.fdqryLISTA_1601BCO_BAI_INT.AsString, sLineBreak)));
          CNPJ := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryLISTA_1601BCO_CNPJ_INT.AsString));
          if (Trim(DMSpedFiscal.fdqryLISTA_1601BCO_IE_INT.AsString) <> 'ISENTO') then
            IE := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryLISTA_1601BCO_IE_INT.AsString));
        end;
      end;

      DmSpedFiscal.fdqryLISTA_1601.Next;
    end;
  end;

  DMSpedFiscal.fdqryBloco0_Reg0150.Close;
  DMSpedFiscal.fdqryBloco0_Reg0150_Emitido.Close;
end;

procedure MontarRegistro0190(pBloco0: TBloco_0);
begin
// REGISTRO 0190: IDENTIFICAÇÃO DAS UNIDADES DE MEDIDA
  UClassSpedFiscal.AbrirQueryBloco0_Reg0190;
  DMSpedFiscal.fdqryBloco0_Reg0190.First;
  while not (DMSpedFiscal.fdqryBloco0_Reg0190.Eof) do
  begin
    with pBloco0.Registro0190New do
    begin
      UNID  := Copy(Trim(DMSpedFiscal.fdqryBloco0_Reg0190NFI_UNIDADE.AsString), 1, 6);
      DESCR := Trim(DMSpedFiscal.fdqryBloco0_Reg0190UN_DESCRICAO.AsString);
    end;
    DMSpedFiscal.fdqryBloco0_Reg0190.Next
  end;
  DMSpedFiscal.fdqryBloco0_Reg0190.Close;
end;

procedure MontarRegistro0200(pBloco0: TBloco_0);
var
  vUnidade, vUniDesc: string;
begin
  // REGISTRO 0200: TABELA DE IDENTIFICAÇÃO DO ITEM (PRODUTO E SERVIÇOS)
  UClassSpedFiscal.AbrirQueryBloco0_Reg0200;
  DMSpedFiscal.fdqryBloco0_Reg0200.First;
  while not (DMSpedFiscal.fdqryBloco0_Reg0200.Eof) do
  begin
    with pBloco0.Registro0200New do
    begin
      if DMSpedFiscal.fdqryBloco0_Reg0200PRD_ID.AsInteger = 6181104 then
        Sleep(10);


      COD_ITEM      := DMSpedFiscal.fdqryBloco0_Reg0200PRD_ID.AsString;
      DESCR_ITEM    := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0200PRD_DESCRICAO.AsString));
      COD_BARRA     := Trim(DMSpedFiscal.fdqryBloco0_Reg0200PRD_COD_BARRAS.AsString);
      COD_ANT_ITEM  := '';
      UNID_INV      := Copy(Trim(DMSpedFiscal.fdqryBloco0_Reg0200PRD_UN_VENDA.AsString), 1, 6);
      TIPO_ITEM     := UclassSpedFiscal.ConvTipoProduto(DMSpedFiscal.fdqryBloco0_Reg0200PRDT_TIPO_PRODUTO.AsString);
      COD_NCM       := DMSpedFiscal.fdqryBloco0_Reg0200NCM_CODIGO.AsString;
      EX_IPI        := '';
      COD_GEN       := DMSpedFiscal.fdqryBloco0_Reg0200NCM_GENERO.AsString;
      COD_LST       := '';
      ALIQ_ICMS     := DMSpedFiscal.fdqryBloco0_Reg0200PRDT_ICMS_ALIQ.AsCurrency;
      CEST          := DMSpedFiscal.fdqryBloco0_Reg0200PRDT_CEST.AsString;

      // Verificar existencia unidade medida se não existir incluir no Registro 0190
      if not(pBloco0.Registro0001.Registro0190.LocalizaRegistro(Copy(Trim(DMSpedFiscal.fdqryBloco0_Reg0200PRD_UN_VENDA.AsString), 1, 6))) then
      begin
        with pBloco0.Registro0190New do
        begin
          UNID  := Copy(Trim(DMSpedFiscal.fdqryBloco0_Reg0200PRD_UN_VENDA.AsString), 1, 6);
          DESCR := UClassUnidadeMedida.RetornarDadosUnidadeMedida(Trim(DMSpedFiscal.fdqryBloco0_Reg0200PRD_UN_VENDA.AsString)).UnDescricao;
        end;
      end;

      //Registro 0220
      UClassSpedFiscal.AbrirQueryBloco0_Reg0220(DMSpedFiscal.fdqryBloco0_Reg0200PRD_ID.AsInteger);

      if (DMSpedFiscal.fdqryBloco0_Reg0220.RecordCount > 0) then
      begin
        DMSpedFiscal.fdqryBloco0_Reg0220.First;
        while not(DMSpedFiscal.fdqryBloco0_Reg0220.Eof) do
        begin
          with pBloco0.Registro0220New do
          begin
            vUnidade := Copy(DMSpedFiscal.fdqryBloco0_Reg0220NFI_UNIDADE.AsString, 1, 6);

            vUniDesc := DMSpedFiscal.fdqryBloco0_Reg0220UN_DESCRICAO.AsString;
//                        ' COM ' +
//                        StringReplace(DMSpedFiscal.fdqryBloco0_Reg0220NFI_QTDE_CONVERSAO.AsString, ',', '.', [rfReplaceAll, rfIgnoreCase]);

            // Verificar existencia unidade medida se não existir incluir no Registro 0190
            if not(pBloco0.Registro0001.Registro0190.LocalizaRegistro(Trim(vUnidade))) then
            begin
              with pBloco0.Registro0190New do
              begin
                UNID  := Trim(vUnidade);
                DESCR := vUniDesc;
              end;
            end;

            UNID_CONV := vUnidade;

            FAT_CONV  := DMSpedFiscal.fdqryBloco0_Reg0220NFI_QTDE_CONVERSAO.AsCurrency
          end;
          DMSpedFiscal.fdqryBloco0_Reg0220.Next;
        end;
      end
      else
      begin
        with pBloco0.Registro0220New do
        begin
          vUnidade := Copy(Trim(DMSpedFiscal.fdqryBloco0_Reg0200PRD_UN_VENDA.AsString), 1, 6);
          vUniDesc := UClassUnidadeMedida.RetornarDadosUnidadeMedida(Trim(DMSpedFiscal.fdqryBloco0_Reg0200PRD_UN_VENDA.AsString)).UnDescricao;

          UNID_CONV := vUnidade;
          FAT_CONV  := 1;
        end;
      end;

    end;
    DMSpedFiscal.fdqryBloco0_Reg0200.Next;
  end;
  DMSpedFiscal.fdqryBloco0_Reg0200.Close;
end;

procedure MontarRegistro0400(pBloco0: TBloco_0);
begin
  // REGISTRO 0400: TABELA DE NATUREZA DA OPERAÇÃO/PRESTAÇÃO
  UClassSpedFiscal.AbrirQueryBloco0_Reg0400;
  DMSpedFiscal.fdqryBloco0_Reg0400.First;
  while not(DMSpedFiscal.fdqryBloco0_Reg0400.Eof) do
  begin
    with pBloco0.Registro0400New do
    begin
      COD_NAT := DMSpedFiscal.fdqryBloco0_Reg0400NOP_ID.AsString;
      DESCR_NAT := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBloco0_Reg0400NOP_DESCRICAO_NF.AsString));
    end;
    DMSpedFiscal.fdqryBloco0_Reg0400.Next;
  end;
  DMSpedFiscal.fdqryBloco0_Reg0400.Close;
end;

procedure MontarRegistro0450(pBloco0: TBloco_0);
var
  vOBS: string;
begin
  // Registro 0450: Tabela de Informação Complementar do Documento Fiscal
  UClassSpedFiscal.AbrirQueryBloco0_Reg0450;
  DMSpedFiscal.fdqryBloco0_Reg0450.First;
  while not(DMSpedFiscal.fdqryBloco0_Reg0450.Eof) do
  begin
    { Retirando as quebras de linha em campos blob }
    vOBS := StringReplace(DMSpedFiscal.fdqryBloco0_Reg0450TEXTO.AsString, #$D#$A, '', [rfReplaceAll]);

    { Retirando as quebras de linha em campos blob }
    vOBS := StringReplace(vOBS, #13#10, '', [rfReplaceAll]);

    with pBloco0.Registro0450New do
    begin
      COD_INF := DMSpedFiscal.fdqryBloco0_Reg0450CODIGO.AsString;
      TXT := vOBS;
    end;

    //Registro 0460 da EFD-ICMS/IPI - Tabela de Observações do Lançamento Fiscal
    if ((TGlobal.GetInstance.EmpCnpj = DMSpedFiscal.fdqryBloco0_Reg0450DEST_CNPJ_CPF.AsString) and
       (DMSpedFiscal.fdqryBloco0_Reg0450MODELO.AsString = '55'))
    then
    begin
      with pBloco0.Registro0460New do
      begin
        COD_OBS := DMSpedFiscal.fdqryBloco0_Reg0450CODIGO.AsString;
        TXT := vOBS;
      end;
    end;

    DMSpedFiscal.fdqryBloco0_Reg0450.Next;
  end;
  DMSpedFiscal.fdqryBloco0_Reg0450.Close;
end;

procedure AbrirQueryBlocoC_RegC100();
begin
  DMSpedFiscal.fdqryBlocoC_RegC100.Close;
  DMSpedFiscal.fdqryBlocoC_RegC100.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoC_RegC100.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBlocoC_RegC100.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedFiscal.fdqryBlocoC_RegC100.Open;
end;

procedure AbrirQueryBlocoC_RegC170(pNotaId: integer); // Query cotém dados c175 também
begin
  DMSpedFiscal.fdqryBlocoC_RegC170.Close;
  DMSpedFiscal.fdqryBlocoC_RegC170.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoC_RegC170.ParamByName('nfi_nota_fiscal').AsInteger := pNotaId;
  DMSpedFiscal.fdqryBlocoC_RegC170.ParamByName('pVaiConverter').AsString := IfThen(DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CONVERTER_CST.AsString = 'S', 'S', 'N');
  DMSpedFiscal.fdqryBlocoC_RegC170.Open;
end;

procedure AbrirQueryBlocoC_RegC190(pNotaId, pAtividade: integer);
begin
  DMSpedFiscal.fdqryBlocoC_RegC190.Close;
  DMSpedFiscal.fdqryBlocoC_RegC190.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoC_RegC190.ParamByName('nfi_nota_fiscal').AsInteger := pNotaId;
  DMSpedFiscal.fdqryBlocoC_RegC190.ParamByName('pAtividade').AsInteger := pAtividade;
  DMSpedFiscal.fdqryBlocoC_RegC190.ParamByName('pVaiConverter').AsString := IfThen(DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CONVERTER_CST.AsString = 'S', 'S', 'N');
  DMSpedFiscal.fdqryBlocoC_RegC190.Open;
end;

procedure AbrirQueryBlocoC_RegC113(pId: Integer);
begin
  DMSpedFiscal.fdqryBlocoC_RegC113.Close;
  DMSpedFiscal.fdqryBlocoC_RegC113.ParamByName('nfr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoC_RegC113.ParamByName('nfr_nota_fiscal').AsInteger := pId;
  DMSpedFiscal.fdqryBlocoC_RegC113.Open;
end;

procedure AbrirQueryBlocoC_RegC300();
begin
  DMSpedFiscal.fdqryBlocoC_RegC300.Close;
  DMSpedFiscal.fdqryBlocoC_RegC300.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoC_RegC300.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBlocoC_RegC300.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedFiscal.fdqryBlocoC_RegC300.Open;
end;

procedure AbrirQueryBlocoC_RegC320(pDataVenda: TDate);
begin
  DMSpedFiscal.fdqryBlocoC_RegC320.Close;
  DMSpedFiscal.fdqryBlocoC_RegC320.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoC_RegC320.ParamByName('data_venda').AsDate := pDataVenda;
  DMSpedFiscal.fdqryBlocoC_RegC320.Open;
end;

procedure AbrirQueryBlocoC_RegC321(pAliquota: Currency; pTributacao: string; pDataVenda: TDate);
begin
  DMSpedFiscal.fdqryBlocoC_RegC321.Close;
  DMSpedFiscal.fdqryBlocoC_RegC321.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoC_RegC321.ParamByName('data_venda').AsDate := pDataVenda;
  DMSpedFiscal.fdqryBlocoC_RegC321.ParamByName('nfci_aliquota').AsCurrency := pAliquota;
  DMSpedFiscal.fdqryBlocoC_RegC321.ParamByName('nfci_Tributacao').AsString := pTributacao;
  DMSpedFiscal.fdqryBlocoC_RegC321.Open;
end;

procedure AbrirQueryBlocoC_RegC400();
begin
  DMSpedFiscal.fdqryBlocoC_RegC400.Close;
  DMSpedFiscal.fdqryBlocoC_RegC400.ParamByName('rdz_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoC_RegC400.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBlocoC_RegC400.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedFiscal.fdqryBlocoC_RegC400.Open;
end;

procedure AbrirQueryBlocoC_RegC405(pECF: Integer);
begin
  DMSpedFiscal.fdqryBlocoC_RegC405.Close;
  DMSpedFiscal.fdqryBlocoC_RegC405.ParamByName('rdz_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoC_RegC405.ParamByName('rdz_ecf').AsInteger := pECF;
  DMSpedFiscal.fdqryBlocoC_RegC405.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBlocoC_RegC405.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedFiscal.fdqryBlocoC_RegC405.Open;
end;

procedure AbrirQueryBlocoC_RegC420(pECF, pReducao: Integer);
begin
  DMSpedFiscal.fdqryBlocoC_RegC420.Close;
  DMSpedFiscal.fdqryBlocoC_RegC420.ParamByName('rdzi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoC_RegC420.ParamByName('rdzi_red').AsInteger := pReducao;
  DMSpedFiscal.fdqryBlocoC_RegC420.ParamByName('rdzi_ecf').AsInteger := pEcf;
  DMSpedFiscal.fdqryBlocoC_RegC420.Open;
end;

procedure AbrirQueryBlocoC_RegC425(pECF: Integer; pAliquota: string; pData: TDate);
var
  SqlPadrao: String;
begin
  DMSpedFiscal.fdqryBlocoC_RegC425.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMSpedFiscal.fdqryBlocoC_RegC425);
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Clear;
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add(SqlPadrao);
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add(' where                                                                                                                                                                                                            ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('   (                                                                                                                                                                                                              ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('     (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                                                                                                                                                          ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('   and                                                                                     ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('      (tb_cupom_fiscal.cfi_situacao <> ''C'')                                              ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('   and                                                                                                                                                                                                            ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('     (tb_cupom_fiscal.cfi_ecf = :cfi_ecf)                                                                                                                                                                         ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('   and                                                                                                                                                                                                            ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('     (tb_cupom_fiscal.cfi_dt_emissao = :cfi_dt_emissao)                                                                                                                                                           ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('   and                                                                                                                                                                                                            ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('     (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                                                                                                                                                                 ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('   and                                                                                                                                                                                                            ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('     (tb_cupom_fiscal_item.cfii_situacao <> ''N'')                                                                                                                                                                 ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('   and                                                                                                                                                                                                            ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('     ((tb_cupom_fiscal_item.cfii_Tributacao = :cfii_Aliquota_Inteiro)                                                                                                                                             ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('   or                                                                                                                                                                                                             ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('     (tb_cupom_fiscal_item.cfii_Tributacao = :cfii_Aliquota_Fracao))                                                                                                                                              ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('   )                                                                                                                                                                                                              ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add(' group by tb_cupom_fiscal_item.cfii_produto, tb_cupom_fiscal_item.cfii_unidade,                                                                                                                                   ');
  DMSpedFiscal.fdqryBlocoC_RegC425.SQL.Add('          tb_produto_tributo.prdt_pis_aliq_sai, tb_produto_tributo.prdt_confins_aliq_sai                                                                                                                                       ');

  DMSpedFiscal.fdqryBlocoC_RegC425.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoC_RegC425.ParamByName('cfi_dt_emissao').AsDate := pData;
  DMSpedFiscal.fdqryBlocoC_RegC425.ParamByName('cfi_ecf').AsInteger := pECF;
  DMSpedFiscal.fdqryBlocoC_RegC425.ParamByName('cfii_Aliquota_Inteiro').AsString := pAliquota;
  if ((pAliquota <> 'F') and (pAliquota <> 'I') and (pAliquota <> 'N')) then
    DMSpedFiscal.fdqryBlocoC_RegC425.ParamByName('cfii_Aliquota_Fracao').AsString := StringReplace(FormatFloat('#0.00', StrToCurr(pAliquota)), ',','.', [rfReplaceAll, rfIgnoreCase]);
  DMSpedFiscal.fdqryBlocoC_RegC425.Open;
end;

//procedure AbrirQueryBlocoC_RegC460();
//begin
//  DMSpedFiscal.fdqryBlocoC_RegC460.Close;
//  DMSpedFiscal.fdqryBlocoC_RegC460.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMSpedFiscal.fdqryBlocoC_RegC460.ParamByName('dt_emissao').AsDate := DMSpedFiscal.fdqryBlocoC_RegC405RDZ_DATA_MOVIMENTO.AsDateTime;
//  DMSpedFiscal.fdqryBlocoC_RegC460.Open;
//end;

//procedure AbrirQueryBlocoC_RegC470();
//begin
//  DMSpedFiscal.fdqryBlocoC_RegC470.Close;
//  DMSpedFiscal.fdqryBlocoC_RegC470.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMSpedFiscal.fdqryBlocoC_RegC470.ParamByName('dt_emissao').AsDate := DMSpedFiscal.fdqryBlocoC_RegC405RDZ_DATA_MOVIMENTO.AsDateTime;
//  DMSpedFiscal.fdqryBlocoC_RegC470.Open;
//end;

procedure AbrirQueryBlocoC_RegC490(pECF: Integer; pAliquota: String; pData: TDate);
var
  SqlPadrao: String;
begin
  DMSpedFiscal.fdqryBlocoC_RegC490.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMSpedFiscal.fdqryBlocoC_RegC490);
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Clear;
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add(SqlPadrao);
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add(' where                                                                                     ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('   (                                                                                       ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('      (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)                                         ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('   and                                                                                     ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('      (tb_cupom_fiscal.cfi_situacao <> ''C'')                                              ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('   and                                                                                     ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('      (tb_cupom_fiscal.cfi_ecf = :cfi_ecf)                                                 ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('   and                                                                                     ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('      (tb_cupom_fiscal.cfi_dt_emissao = :data_emissao)                                     ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('   and                                                                                     ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('      (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                                         ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('   and                                                                                     ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('      (tb_cupom_fiscal_item.cfii_situacao <> ''N'')                                         ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('   and                                                                                     ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('      ((tb_cupom_fiscal_item.cfii_Tributacao = :cfii_Aliquota_Inteiro)                     ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('   or                                                                                      ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('      (tb_cupom_fiscal_item.cfii_Tributacao = :cfii_Aliquota_Fracao))                      ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add('   )                                                                                       ');
  DMSpedFiscal.fdqryBlocoC_RegC490.SQL.Add(' Group by cfii_tributacao, tb_cupom_fiscal_item.cfii_aliquota                              ');

  DMSpedFiscal.fdqryBlocoC_RegC490.Close;
  DMSpedFiscal.fdqryBlocoC_RegC490.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoC_RegC490.ParamByName('data_emissao').AsDate := pData; //DMSpedFiscal.fdqryBlocoC_RegC405RDZ_DATA_MOVIMENTO.AsDateTime;
  DMSpedFiscal.fdqryBlocoC_RegC490.ParamByName('cfi_ecf').AsInteger := pECF;
  DMSpedFiscal.fdqryBlocoC_RegC490.ParamByName('cfii_Aliquota_Inteiro').AsString := pAliquota;
  if ((pAliquota <> 'F') and (pAliquota <> 'I') and (pAliquota <> 'N')) then
    DMSpedFiscal.fdqryBlocoC_RegC490.ParamByName('cfii_Aliquota_Fracao').AsString := StringReplace(FormatFloat('#0.00', StrToCurr(pAliquota)), ',','.', [rfReplaceAll, rfIgnoreCase]);
  DMSpedFiscal.fdqryBlocoC_RegC490.Open;
end;

procedure AbrirQueryBlocoC_RegC500();
begin
  DMSpedFiscal.fdqryBlocoC_RegC500.Close;
  DMSpedFiscal.fdqryBlocoC_RegC500.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoC_RegC500.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBlocoC_RegC500.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedFiscal.fdqryBlocoC_RegC500.Open;
end;

procedure AbrirQueryBlocoC_RegC590(pNotaId: integer);
begin
  DMSpedFiscal.fdqryBlocoC_RegC590.Close;
  DMSpedFiscal.fdqryBlocoC_RegC590.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoC_RegC590.ParamByName('nfi_nota_fiscal').AsInteger := pNotaId;
  DMSpedFiscal.fdqryBlocoC_RegC590.Open;
end;

procedure BlocoC();
begin
  // BLOCO C: DOCUMENTOS FISCAIS I - MERCADORIAS (ICMS/IPI)

  //  REGISTRO C001: ABERTURA DO BLOCO C
  UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro C001');
  UClassSpedFiscal.MontarRegistroC001(DMSpedFiscal.ACBrSpedFiscal.Bloco_C);

  if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_GER_REG_NF.AsString = 'S') then
  begin
    // REGISTRO C100: NOTA FISCAL (CÓDIGO 01), NOTA FISCAL AVULSA (CÓDIGO 1B),
    // NOTA FISCAL DE PRODUTOR (CÓDIGO 04), NF-e (CÓDIGO 55) e NFC-e (CÓDIGO 65).
    UClassSpedFiscal.MontarRegistroC100(DMSpedFiscal.ACBrSpedFiscal.Bloco_C);

    // Registro C300: RESUMO DIÁRIO DAS NOTAS FISCAIS DE VENDA A CONSUMIDOR.
    UclassSpedFiscal.MontarRegistroC300(DMSpedFiscal.ACBrSpedFiscal.Bloco_C);
  end;

  if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_GER_REG_CUPONS.AsString = 'S') then
  begin
    // Registro C400: EQUIPAMENTO ECF (CÓDIGO 02, 2D e 60)..
    UclassSpedFiscal.MontarRegistroC400(DMSpedFiscal.ACBrSpedFiscal.Bloco_C);
  end;

  if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_GER_REG_NF.AsString = 'S') then
  begin
    // REGISTRO C500: NOTA FISCAL (CÓDIGO 06, 29, 28).
    UClassSpedFiscal.MontarRegistroC500(DMSpedFiscal.ACBrSpedFiscal.Bloco_C);
  end;
end;

procedure MontarRegistroC001(pBlocoC: TBloco_C);
begin
  with pBlocoC.RegistroC001New do
  begin
    // c100 - Cabeçalho NFe
    UClassSpedFiscal.AbrirQueryBlocoC_RegC100;
    // c400 - Cupom Fiscal
    UClassSpedFiscal.AbrirQueryBlocoC_RegC400();
    // c500 - Notas energia, agua e gas
    UClassSpedFiscal.AbrirQueryBlocoC_RegC500();
    // Se query estiver com ou sem registros
    if ((DMSpedFiscal.fdqryBlocoC_RegC100.RecordCount + DMSpedFiscal.fdqryBlocoC_RegC400.RecordCount + DMSpedFiscal.fdqryBlocoC_RegC500.RecordCount) > 0) then
      IND_MOV := imComDados
    else
      IND_MOV := imSemDados;
  end;
end;

procedure MontarRegistroC100(pBlocoC: TBloco_C);
var
  pBloco0: TBloco_0;
begin
  //Este registro deve ser gerado para cada documento fiscal código 01, 1B, 04, 55 e 65, conforme item 4.1.1 do Ato
  //COTEPE/ICMS nº 09, de 18 de abril de 2008, registrando a entrada ou saída de produtos ou outras situações que envolvam
  //a emissão dos documentos fiscais mencionados

  DMSpedFiscal.fdqryBlocoC_RegC100.First;
  while not(DMSpedFiscal.fdqryBlocoC_RegC100.Eof) do
  begin
    with pBlocoC.RegistroC100New do
    begin
      UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro C100');
      vVlrOutras := 0;
      vBCIcms    := 0;
      vBCST      := 0;
      vVlrIcms   := 0;
      vVlrST     := 0;
      vVlrSTFCP  := 0;

      if (DMSpedFiscal.fdqryBlocoC_RegC100NF_NUMERO.AsString = '586') then
        Sleep(10);

      IND_EMIT := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoC_RegC100NOP_EMITIR_RECEBER.AsString = 'E', edEmissaoPropria, edTerceiros);

      if (ExtractFileName(Application.ExeName) = 'MinasRio.exe') then
      begin
        IND_OPER := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoC_RegC100NOP_TIPO.AsString = 'S', tpSaidaPrestacao, tpEntradaAquisicao);
      end
      else
      begin
        if (DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger = 4) then
        begin
          if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_NATUREZA_OPERACAO.AsString = 'N') then
            IND_OPER := tpEntradaAquisicao
          else
            IND_OPER := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoC_RegC100NOP_TIPO.AsString = 'S', tpSaidaPrestacao, tpEntradaAquisicao);
        end
        else
          IND_OPER := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoC_RegC100NOP_TIPO.AsString = 'S', tpSaidaPrestacao, tpEntradaAquisicao);
      end;

      COD_MOD  := DMSpedFiscal.fdqryBlocoC_RegC100NF_MODELO.AsString;
      COD_SIT  := UClassSpedFiscal.ConvCodSituacao(DMSpedFiscal.fdqryBlocoC_RegC100NF_STATUS.AsString);

      if ((DMSpedFiscal.fdqryBlocoC_RegC100DEST_REGIME.AsString = 'M') and
         (DMSpedFiscal.fdqryBlocoC_RegC100NF_STATUS.AsString <> 'C'))
      then
        COD_SIT  := UClassSpedFiscal.ConvCodSituacao('08');

      SER      := TGlobal.GetInstance.PreencherEspacoEsquerda(Trim(DMSpedFiscal.fdqryBlocoC_RegC100NF_SERIE.AsString), '0', 3);
      NUM_DOC  := Trim(DMSpedFiscal.fdqryBlocoC_RegC100NF_NUMERO.AsString);

      if (((DMSpedFiscal.fdqryBlocoC_RegC100NF_MODELO.AsString = '55') or
           (DMSpedFiscal.fdqryBlocoC_RegC100NF_MODELO.AsString = '65')) And
          (DMSpedFiscal.fdqryBlocoC_RegC100FOR_TIPO_PESSOA.AsString <> 'F'))
      then
        CHV_NFE  := Trim(DMSpedFiscal.fdqryBlocoC_RegC100NFE_CHAVE_ACESSO.AsString);

      // Se nota for Emitida DT_DOC = DT_EMISSAO se nota for recebido, DT_EMISSAO = Data de Entrada e DATA_SAIDA = Data emissão pelo Fornecedor
      DT_DOC   := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoC_RegC100NOP_EMITIR_RECEBER.AsString = 'E', DMSpedFiscal.fdqryBlocoC_RegC100NF_DT_EMISSAO.AsDateTime, DMSpedFiscal.fdqryBlocoC_RegC100NF_DATA_SAIDA.AsDateTime);
      DT_E_S   := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoC_RegC100NOP_EMITIR_RECEBER.AsString = 'E', DMSpedFiscal.fdqryBlocoC_RegC100NF_DT_EMISSAO.AsDateTime, DMSpedFiscal.fdqryBlocoC_RegC100NF_DT_EMISSAO.AsDateTime);;

      if not (UClassSpedFiscal.ConvCodSituacao(DMSpedFiscal.fdqryBlocoC_RegC100NF_STATUS.AsString) in [sdCancelado, sdCanceladoExtemp, sdDoctoDenegado]) then
      begin
        if (DMSpedFiscal.fdqryBlocoC_RegC100NF_MODELO.AsString <> '65') then
          COD_PART := Trim(DMSpedFiscal.fdqryBlocoC_RegC100NOP_DESTINATARIO_REMETENTE.AsString + DMSpedFiscal.fdqryBlocoC_RegC100DEST_CNPJ_CPF.AsString);

        VL_DOC   := DMSpedFiscal.fdqryBlocoC_RegC100NF_VALOR_TOTAL.AsCurrency;

        IND_PGTO := UClassSpedFiscal.ConvTipoPag(DMSpedFiscal.fdqryBlocoC_RegC100NOP_GERA_FINANCEIRO.AsString,
                                                 DMSpedFiscal.fdqryBlocoC_RegC100FPG_ENTRADA.AsString,
                                                 DMSpedFiscal.fdqryBlocoC_RegC100FPG_NR_PARCELAS.AsInteger);

        VL_DESC := DMSpedFiscal.fdqryBlocoC_RegC100NF_VALOR_DESCONTO.AsCurrency;
        VL_ABAT_NT := 0;
        VL_MERC := DMSpedFiscal.fdqryBlocoC_RegC100NF_VALOR_PRODUTOS.AsCurrency;

        if DMSpedFiscal.fdqryBlocoC_RegC100NF_NUMERO.AsString = '59614' then
         Sleep(10);

        IND_FRT := tfNenhum;  // Preencher vazio

        case DMSpedFiscal.fdqryBlocoC_RegC100NF_TIPO_FRETE.AsInteger of
          0: IND_FRT := tfPorContaEmitente;            // 0 - Contratação do Frete por conta do Remetente (CIF)
          1: IND_FRT := tfPorContaDestinatario;        // 1 - Contratação do Frete por conta do Destinatário (FOB)
          2: IND_FRT := tfPorContaTerceiros;           // 2 - Contratação do Frete por conta de Terceiros
          3: IND_FRT := tfProprioPorContaRemetente;    // 3 - Transporte Próprio por conta do Remetente
          4: IND_FRT := tfProprioPorContaDestinatario; // 4 - Transporte Próprio por conta do Destinatário
          9: IND_FRT := tfSemCobrancaFrete;            // 9 - Sem Ocorrência de Transporte
        end;

        VL_FRT         := DMSpedFiscal.fdqryBlocoC_RegC100NF_VALOR_FRETE.AsCurrency;
        VL_SEG         := DMSpedFiscal.fdqryBlocoC_RegC100NF_VALOR_SEGURO.AsCurrency;
        VL_OUT_DA      := DMSpedFiscal.fdqryBlocoC_RegC100NF_VALOR_DESPESAS.AsCurrency;;

        VL_IPI         := DMSpedFiscal.fdqryBlocoC_RegC100NF_VALOR_IPI.AsCurrency;

        if not(DMSpedFiscal.fdqryBlocoC_RegC100NF_MODELO.AsString = '65') then
        begin
          VL_PIS         := DMSpedFiscal.fdqryBlocoC_RegC100NF_VALOR_PIS.AsCurrency;   // Verificar
          VL_COFINS      := DMSpedFiscal.fdqryBlocoC_RegC100NF_VALOR_COFINS.AsCurrency;   // Verificar
        end
        else
        begin
          VL_PIS         := 0;   // Verificar
          VL_COFINS      := 0;   // Verificar
        end;

        VL_PIS_ST      := 0;   // Verificar
        VL_COFINS_ST   := 0;   // Verificar

        // Registro C113 da EFD-ICMS/IPI - Documento fiscal referenciado
        if not(DMSpedFiscal.fdqryBlocoC_RegC100NF_DADOS_ADICIONAIS.AsString = EmptyStr) then
        begin
          if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_ALIQUOTA_APURACAO.AsCurrency > 0) then
          begin
            UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro C110');
            With pBlocoC.RegistroC110New do
            begin
              COD_INF := DMSpedFiscal.fdqryBlocoC_RegC100NF_ID.AsString;
              TXT_COMPL := '';

              if not(DMSpedFiscal.fdqryBlocoC_RegC100NF_NFE_REFERENCIADA.AsString = EmptyStr) then
              begin
                UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro C113');
                UClassSpedFiscal.MontarRegistroC113(pBlocoC, DMSpedFiscal.fdqryBlocoC_RegC100NF_ID.AsInteger);
              end;
            end;
          end;
        end;

        if (DMSpedFiscal.fdqryBlocoC_RegC100NOP_EMITIR_RECEBER.AsString = 'R')
          and ((DMSpedFiscal.fdqryBlocoC_RegC100NF_MODELO.AsString = '55')
          or (DMSpedFiscal.fdqryBlocoC_RegC100NF_MODELO.AsString = '01')
          or (DMSpedFiscal.fdqryBlocoC_RegC100NF_MODELO.AsString = '1B')
          or (DMSpedFiscal.fdqryBlocoC_RegC100NF_MODELO.AsString = '04'))
        then
        begin
          // REGISTRO C170: ITENS DO DOCUMENTO (CÓDIGO 01, 1B, 04 e 55).
          UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro C170');
          UClassSpedFiscal.MontarRegistroC170(pBlocoC);
        end;

        // REGISTRO C190: REGISTRO ANALÍTICO DO DOCUMENTO (CÓDIGO 01, 1B, 04, 55 e 65).
        UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro C190');
        UClassSpedFiscal.MontarRegistroC190(pBlocoC, DMSpedFiscal.fdqryBlocoC_RegC100Dest_UF.AsString);

        //Registro C195 da EFD-ICMS/IPI - Observações do lançamento fiscal (Códigos 01, 1B, 04 e 55)
        if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_ALIQUOTA_APURACAO.AsCurrency > 0) then
        begin
          if ((TGlobal.GetInstance.EmpCnpj = DMSpedFiscal.fdqryBlocoC_RegC100DEST_CNPJ_CPF.AsString) and
             (DMSpedFiscal.fdqryBlocoC_RegC100NF_MODELO.AsString = '55'))
          then
          begin
            with pBlocoC.RegistroC195New do
            begin
              COD_OBS := DMSpedFiscal.fdqryBlocoC_RegC100NF_ID.AsString;
            end;
          end;
        end;

        if (vBCIcms > 0) then
          VL_BC_ICMS     := vBCIcms;

        if (vVlrIcms > 0) then
          VL_ICMS        := vVlrIcms;

        if (vBCST > 0) then
          VL_BC_ICMS_ST  := vBCST;

        if (vVlrST > 0) then
          VL_ICMS_ST     := vVlrST + vVlrSTFCP;

        if (vVlrOutras > 0) then
          VL_OUT_DA      := vVlrOutras;
      end;
    end;



    DMSpedFiscal.fdqryBlocoC_RegC100.Next;
  end;
  DMSpedFiscal.fdqryBlocoC_RegC100.Close;
end;

procedure MontarRegistroC170(pBlocoC: TBloco_C);
var
  vSeqItem: Integer;
  vUniDesc: string;
begin
  // REGISTRO C170: ITENS DO DOCUMENTO (CÓDIGO 01, 1B, 04 e 55).
  //Registro obrigatório para discriminar os itens da nota fiscal (mercadorias e/ou serviços constantes em notas
  //conjugadas), inclusive em operações de entrada de mercadorias acompanhadas de Nota Fiscal Eletrônica (NF-e) de emissão
  //de terceiros
//  if (DMSpedFiscal.fdqryBlocoC_RegC100NF_NUMERO.AsInteger = 559) then
//    Sleep(1);

  UClassSpedFiscal.AbrirQueryBlocoC_RegC170(DMSpedFiscal.fdqryBlocoC_RegC100NF_ID.AsInteger);
  DMSpedFiscal.fdqryBlocoC_RegC170.First;
  vSeqItem := 0;
  while not(DMSpedFiscal.fdqryBlocoC_RegC170.Eof) do
  begin

    if (DMSpedFiscal.fdqryBlocoC_RegC100NF_NUMERO.AsInteger = 746943) then
      Sleep(1);

    vSeqItem := vSeqItem + 1;

    with pBlocoC.RegistroC170New do //Inicio Adicionar os Itens:
    begin
      NUM_ITEM := IntToStrZero(vSeqItem,3);
      COD_ITEM := Trim(DMSpedFiscal.fdqryBlocoC_RegC170NFI_PRODUTO.AsString);
      DESCR_COMPL := Trim(TGlobal.GetInstance.RemoveMascara(DMSpedFiscal.fdqryBlocoC_RegC170NFI_DESCRICAO.AsString));
      QTD         := DMSpedFiscal.fdqryBlocoC_RegC170NFI_QUANTIDADE.AsCurrency;

      //Pego a unidade e vejo se é de conversão
      vUniDesc    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_UNIDADE.AsString;

      if (DMSpedFiscal.fdqryBlocoC_RegC170NFI_QTDE_CONVERSAO.AsCurrency > 0) then
        Sleep(1);

      //if not(DMSpedFiscal.fdqryBlocoC_RegC170NFI_FATOR_CONVERSAO.AsString = EmptyStr) then
      if (DMSpedFiscal.fdqryBlocoC_RegC170NFI_QTDE_CONVERSAO.AsCurrency > 1) then
        vUniDesc := Copy(DMSpedFiscal.fdqryBlocoC_RegC170NFI_UNIDADE.AsString +
                         FormatCurr('#####0.####', DMSpedFiscal.fdqryBlocoC_RegC170NFI_QTDE_CONVERSAO.AsCurrency), 1, 6);
//      else
//        vUniDesc := DMSpedFiscal.fdqryBlocoC_RegC170NFI_UNIDADE.AsString + '1';


      UNID        := vUniDesc;
      VL_ITEM     := DMSpedFiscal.fdqryBlocoC_RegC170NFI_VALOR_SUB_TOTAL.AsCurrency;
      VL_DESC     := DMSpedFiscal.fdqryBlocoC_RegC170NFI_VALOR_DESCONTO.AsCurrency;
      IND_MOV     := mfSim;   // VERIFICAR
      CST_ICMS    := DMSpedFiscal.fdqryBlocoC_RegC170CST.AsString;
      CFOP          := DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString;
      COD_NAT       := DMSpedFiscal.fdqryBlocoC_RegC170NF_NATUREZA_OPERACAO.AsString;
      VL_BC_ICMS    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_BC.AsCurrency;
      ALIQ_ICMS     := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
      VL_ICMS       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_VALOR.AsCurrency;

      if ((DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString = '5929') or
          (DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString = '6929'))
      then
      begin
        VL_BC_ICMS    := 0;
        ALIQ_ICMS     := 0;
        VL_ICMS       := 0;
        VL_BC_ICMS_ST := 0;
        ALIQ_ST       := 0;
        VL_ICMS_ST    := 0;
      end
      else
      begin
        if ((DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString = '1403') or
            (DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString = '2403'))
        then
        begin
          if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ATIVIDADE.AsInteger = 1) then
          begin
            if (DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency > 0) then
            begin
              VL_BC_ICMS_ST := 0;
              ALIQ_ST       := 0;
              VL_ICMS_ST    := 0;

              if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CONVERTER_CST.AsString = 'S') then
              begin
                if ((DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString = '10') or
                    (DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString = '60') or
                    (DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString = '70'))
                then
                begin
                  VL_BC_ICMS    := 0;
                  ALIQ_ICMS     := 0;
                  VL_ICMS       := 0;
                end;
              end
              else
              begin
                if (DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString = '60') then
                begin
                  VL_BC_ICMS    := 0;
                  ALIQ_ICMS     := 0;
                  VL_ICMS       := 0;
                end
                else
                begin
                  if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                            DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
                     (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
                  then
                  begin
                    VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                    ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                    VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
                  end
                  else
                  if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                             DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
                  then
                  begin
                    VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                    ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                    VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
                  end
                  else
                  begin
                    VL_BC_ICMS_ST := 0;
                    ALIQ_ST       := 0;
                    VL_ICMS_ST    := 0;
                  end;
                end;
              end;
            end
            else
            begin
              if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                        DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
                 (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
              then
              begin
                VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
              end
              else
              if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                         DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
              then
              begin
                VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
              end
              else
              begin
                VL_BC_ICMS_ST := 0;
                ALIQ_ST       := 0;
                VL_ICMS_ST    := 0;
              end;
            end;
          end
          else
          begin
            if (DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency > 0) then
            begin
              VL_BC_ICMS_ST := 0;
              ALIQ_ST       := 0;
              VL_ICMS_ST    := 0;

              if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CONVERTER_CST.AsString = 'S') then
              begin
                if ((DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString = '10') or
                    (DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString = '60') or
                    (DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString = '70'))
                then
                begin
                  VL_BC_ICMS    := 0;
                  ALIQ_ICMS     := 0;
                  VL_ICMS       := 0;
                end;
              end
              else
              begin
                if (DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString = '60') then
                begin
                  VL_BC_ICMS    := 0;
                  ALIQ_ICMS     := 0;
                  VL_ICMS       := 0;
                end
                else
                begin
                  if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                            DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
                     (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
                  then
                  begin
                    VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                    ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                    VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
                  end
                  else
                  if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                             DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
                  then
                  begin
                    VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                    ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                    VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
                  end
                  else
                  begin
                    VL_BC_ICMS_ST := 0;
                    ALIQ_ST       := 0;
                    VL_ICMS_ST    := 0;
                  end;
                end;
              end;
            end
            else
            begin
              if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                        DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
                 (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
              then
              begin
                VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
              end
              else
              if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                         DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
              then
              begin
                VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
              end
              else
              begin
                VL_BC_ICMS_ST := 0;
                ALIQ_ST       := 0;
                VL_ICMS_ST    := 0;
              end;
            end;
          end;
        end
        else
        begin
          if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ATIVIDADE.AsInteger = 1) then
          begin
            if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CONVERTER_CST.AsString = 'S') then
            begin
              if (DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency > 0) then
              begin
                VL_BC_ICMS_ST := 0;
                ALIQ_ST       := 0;
                VL_ICMS_ST    := 0;
                if ((DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString = '10') or
                    (DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString = '60') or
                    (DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString = '70'))
                then
                begin
                  VL_BC_ICMS    := 0;
                  ALIQ_ICMS     := 0;
                  VL_ICMS       := 0;
                end
                else
                begin
                  if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                            DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
                     (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
                  then
                  begin
                    VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                    ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                    VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
                  end
                  else
                  if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                             DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
                  then
                  begin
                    VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                    ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                    VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
                  end
                  else
                  begin
                    VL_BC_ICMS_ST := 0;
                    ALIQ_ST       := 0;
                    VL_ICMS_ST    := 0;
                  end;
                end;
              end
              else
              begin
                VL_BC_ICMS_ST := 0;
                ALIQ_ST       := 0;
                VL_ICMS_ST    := 0;
                if (DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString = '60') then
                begin
                  VL_BC_ICMS    := 0;
                  ALIQ_ICMS     := 0;
                  VL_ICMS       := 0;
                end
                else
                begin
                  if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                            DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
                     (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
                  then
                  begin
                    VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                    ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                    VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
                  end
                  else
                  if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                             DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
                  then
                  begin
                    VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                    ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                    VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
                  end
                  else
                  begin
                    VL_BC_ICMS_ST := 0;
                    ALIQ_ST       := 0;
                    VL_ICMS_ST    := 0;
                  end;
                end;
              end;
            end
            else
            begin
              if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                        DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
                 (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
              then
              begin
                VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
              end
              else
              if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                         DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
              then
              begin
                VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
              end
              else
              begin
                VL_BC_ICMS_ST := 0;
                ALIQ_ST       := 0;
                VL_ICMS_ST    := 0;
              end;
            end;
          end
          else
          begin
            if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CONVERTER_CST.AsString = 'S') then
            begin
              if (DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency > 0) then
              begin
                VL_BC_ICMS_ST := 0;
                ALIQ_ST       := 0;
                VL_ICMS_ST    := 0;
                if ((DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString = '10') or
                    (DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString = '60') or
                    (DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString = '70'))
                then
                begin
                  VL_BC_ICMS    := 0;
                  ALIQ_ICMS     := 0;
                  VL_ICMS       := 0;
                end
                else
                begin
                  if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                            DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
                     (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
                  then
                  begin
                    VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                    ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                    VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
                  end
                  else
                  if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                             DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
                  then
                  begin
                    VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                    ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                    VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
                  end
                  else
                  begin
                    VL_BC_ICMS_ST := 0;
                    ALIQ_ST       := 0;
                    VL_ICMS_ST    := 0;
                  end;
                end;
              end
              else
              begin
                VL_BC_ICMS_ST := 0;
                ALIQ_ST       := 0;
                VL_ICMS_ST    := 0;
                if (DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString = '60') then
                begin
                  VL_BC_ICMS    := 0;
                  ALIQ_ICMS     := 0;
                  VL_ICMS       := 0;
                end
                else
                begin
                  if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                            DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
                     (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
                  then
                  begin
                    VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                    ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                    VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
                  end
                  else
                  if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                             DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
                  then
                  begin
                    VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                    ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                    VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
                  end
                  else
                  begin
                    VL_BC_ICMS_ST := 0;
                    ALIQ_ST       := 0;
                    VL_ICMS_ST    := 0;
                  end;
                end;
              end;
            end
            else
            begin
              if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                        DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
                 (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
              then
              begin
                VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
              end
              else
              if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC170NFI_CFOP.AsString,
                                                         DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
              then
              begin
                VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
                ALIQ_ST       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
                VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
              end
              else
              begin
                VL_BC_ICMS_ST := 0;
                ALIQ_ST       := 0;
                VL_ICMS_ST    := 0;
              end;
            end;
          end;
        end;

        IND_APUR      := iaMensal;
        CST_IPI       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_IPI_CST.AsString;
        VL_BC_IPI     := DMSpedFiscal.fdqryBlocoC_RegC170NFI_VALOR_SUB_TOTAL.AsCurrency;
        ALIQ_IPI      := DMSpedFiscal.fdqryBlocoC_RegC170NFI_IPI_ALIQ.AsCurrency;
        VL_IPI        := DMSpedFiscal.fdqryBlocoC_RegC170NFI_IPI_VALOR.AsCurrency;

        CST_PIS       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_PIS_CST.AsString;
        CST_COFINS       := DMSpedFiscal.fdqryBlocoC_RegC170NFI_CONFINS_CST.AsString;

        if not(DMSpedFiscal.fdqryBlocoC_RegC100NF_MODELO.AsString = '65') then
        begin
          VL_BC_PIS     := DMSpedFiscal.fdqryBlocoC_RegC170NFI_PIS_BC.AsCurrency;
          ALIQ_PIS_PERC := DMSpedFiscal.fdqryBlocoC_RegC170NFI_PIS_ALIQ.AsCurrency;
          VL_PIS           := DMSpedFiscal.fdqryBlocoC_RegC170NFI_PIS_VALOR.AsCurrency;
          VL_BC_COFINS     := DMSpedFiscal.fdqryBlocoC_RegC170NFI_CONFINS_BC.AsCurrency;
          ALIQ_COFINS_PERC := DMSpedFiscal.fdqryBlocoC_RegC170NFI_CONFINS_ALIQ.AsCurrency;
          VL_COFINS        := DMSpedFiscal.fdqryBlocoC_RegC170NFI_CONFINS_VALOR.AsCurrency;
        end
        else
        begin
          VL_BC_PIS        := 0;
          ALIQ_PIS_PERC    := 0;
          VL_PIS           := 0;
          VL_BC_COFINS     := 0;
          ALIQ_COFINS_PERC := 0;
          VL_COFINS        := 0;
        end;
      end;

      COD_CTA          := '000';   //VERIFICAR
    end;
    // Se for do tipo Veiculo
    if (DMSpedFiscal.fdqryBlocoC_RegC170NFI_TIPO_PRODUTO.AsString = 'V') then
    begin
      UClassSpedFiscal.MontarRegistroC175(pBlocoC);
    end;
    DMSpedFiscal.fdqryBlocoC_RegC170.Next;
  end;
  DMSpedFiscal.fdqryBlocoC_RegC170.Close;
end;

procedure MontarRegistroC175(pBlocoC: TBloco_C);
begin
  // REGISTRO C175: OPERAÇÕES COM VEÍCULOS NOVOS (CÓDIGO 01 e 55).
  with pBlocoC.RegistroC175New do
  begin
    IND_VEIC_OPER := UClassSpedFiscal.ConvTipoOperacaoVeic(1);
    //CNPJ := '';
    //UF := 18;
    CHASSI_VEIC := DMSpedFiscal.fdqryBlocoC_RegC170NFIV_CHASSI.AsString;
  end;
end;

procedure MontarRegistroC113(pBlocoC: TBloco_C; pId: Integer);
begin
  //  Registro C113 da EFD-ICMS/IPI - Documento fiscal referenciado
  //  Este registro tem por objetivo informar, detalhadamente, outros documentos fiscais que tenham sido mencionados nas informações
  //  complementares do documento que está sendo escriturado no registro C100,
  //  exceto cupons fiscais, que devem ser informados no registro C114.
  //  Exemplos: nota fiscal de remessa de mercadoria originária de venda para entrega futura e nota fiscal de devolução de compras.
  UClassSpedFiscal.AbrirQueryBlocoC_RegC113(pId);
  DMSpedFiscal.fdqryBlocoC_RegC113.First;
  if (DMSpedFiscal.fdqryBlocoC_RegC113.RecordCount > 0) then
  begin
    while not(DMSpedFiscal.fdqryBlocoC_RegC113.Eof) do
    begin
      with pBlocoC.RegistroC113New do
      begin
        IND_OPER := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoC_RegC113DEST_IND_OPER.AsString = '0', tpEntradaAquisicao, tpSaidaPrestacao);
        IND_EMIT := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoC_RegC113DEST_IND_EMIT.AsString = '0', edTerceiros, edEmissaoPropria);
        COD_PART := Trim(DMSpedFiscal.fdqryBlocoC_RegC113NOP_DESTINATARIO_REMETENTE.AsString +
                         DMSpedFiscal.fdqryBlocoC_RegC113DEST_CNPJ_CPF.AsString);
        COD_MOD := DMSpedFiscal.fdqryBlocoC_RegC113NF_MODELO.AsString;
        SER := DMSpedFiscal.fdqryBlocoC_RegC113NF_SERIE.AsString;
        NUM_DOC := DMSpedFiscal.fdqryBlocoC_RegC113NF_NUMERO.AsString;
        DT_DOC := DMSpedFiscal.fdqryBlocoC_RegC113NF_DT_EMISSAO.AsDateTime;
        CHV_DOCe := DMSpedFiscal.fdqryBlocoC_RegC100NFE_CHAVE_ACESSO.AsString;
      end;
      DMSpedFiscal.fdqryBlocoC_RegC113.next;
    end;
  end;
end;

procedure MontarRegistroC190(pBlocoC: TBloco_C; pUF: string);
var
  vRegistroC190: TRegistroC190;
begin
//  if (DMSpedFiscal.fdqryBlocoC_RegC100NF_NUMERO.AsInteger = 442623) then
//    Sleep(1);
  //  REGISTRO C190: REGISTRO ANALÍTICO DO DOCUMENTO (CÓDIGO 01, 1B, 04, 55 e 65).
  //  Este registro tem por objetivo representar a escrituração dos documentos fiscais totalizados por CST, CFOP e Alíquota de ICMS.
  UClassSpedFiscal.AbrirQueryBlocoC_RegC190(DMSpedFiscal.fdqryBlocoC_RegC100NF_ID.AsInteger,
                                            DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ATIVIDADE.AsInteger);
  DMSpedFiscal.fdqryBlocoC_RegC190.Last;
  DMSpedFiscal.fdqryBlocoC_RegC190.First;
  while not(DMSpedFiscal.fdqryBlocoC_RegC190.Eof) do
  begin
    if (DMSpedFiscal.fdqryBlocoC_RegC100NF_NUMERO.AsString = '59614') then
      Sleep(10);


    vRegistroC190 :=  pBlocoC.RegistroC190New;
    with vRegistroC190 do
    begin
      CST_ICMS      := DMSpedFiscal.fdqryBlocoC_RegC190CST.AsString;
      CFOP          := DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString;
      ALIQ_ICMS     := DMSpedFiscal.fdqryBlocoC_RegC190NFI_ICMS_ALIQ.AsCurrency;
      VL_OPR        := Abs(DMSpedFiscal.fdqryBlocoC_RegC190VLR_OP.AsCurrency);
      VL_BC_ICMS    := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS.AsCurrency;
      VL_ICMS       := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS.AsCurrency;

      if ((DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString = '1403') or
          (DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString = '2403'))
      then
      begin
        if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ATIVIDADE.AsInteger = 1) then
        begin
          if (DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency > 0) then
          begin
            if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CONVERTER_CST.AsString = 'S') then
            begin
              if ((Copy(DMSpedFiscal.fdqryBlocoC_RegC190CST.AsString, 2, 2) = '10') or
                 (Copy(DMSpedFiscal.fdqryBlocoC_RegC190CST.AsString, 2, 2) = '60') or
                 (Copy(DMSpedFiscal.fdqryBlocoC_RegC190CST.AsString, 2, 2) = '70'))
              then
              begin
                vBCIcms       := vBCIcms + 0;
                vVlrIcms      := vVlrIcms + 0;
              end
              else
              begin
                vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS.AsCurrency;
                vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS.AsCurrency;
              end;
            end
            else
            begin
              if (Copy(DMSpedFiscal.fdqryBlocoC_RegC190CST.AsString, 2, 2) = '60') then
              begin
                vBCIcms       := vBCIcms + 0;
                vVlrIcms      := vVlrIcms + 0;
                vBCST         := vBCST + 0;
                vVlrST        := vVlrST + 0;
                vVlrSTFCP     := vVlrSTFCP + 0;
                vVlrOutras    := vVlrOutras + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                VL_BC_ICMS    := 0;
                ALIQ_ICMS     := 0;
                VL_ICMS       := 0;
                VL_BC_ICMS_ST := 0;
                VL_ICMS_ST    := 0;
              end
              else
              begin
                vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS.AsCurrency;
                vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS.AsCurrency;
                vVlrOutras    := vVlrOutras + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;

                if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString,
                                                          DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
                   (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
                then
                begin
                  vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                  vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                  VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                  VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                end
                else
                if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString,
                                                             DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
                then
                begin
                  vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                  vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                  VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                  VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                end
                else
                begin
                  vBCST         := vBCST + 0;
                  vVlrST        := vVlrST + 0;
                  vVlrSTFCP     := vVlrSTFCP + 0;
                  VL_BC_ICMS_ST := VL_BC_ICMS_ST + 0;
                  VL_ICMS_ST    := VL_ICMS_ST + 0;
                end;
              end;
            end;
          end
          else
          begin
            vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS.AsCurrency;
            vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS.AsCurrency;
            vVlrOutras    := vVlrOutras + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;

            if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString,
                                                      DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
               (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
            then
            begin
              vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
              vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
              VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
              VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
            end
            else
            if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString,
                                                         DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
            then
            begin
              vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
              vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
              VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
              VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
            end
            else
            begin
              vBCST         := vBCST + 0;
              vVlrST        := vVlrST + 0;
              vVlrSTFCP     := vVlrSTFCP + 0;
              VL_BC_ICMS_ST := VL_BC_ICMS_ST + 0;
              VL_ICMS_ST    := VL_ICMS_ST + 0;
            end;
          end;
        end
        else
        begin
          if (DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency > 0) then
          begin
            if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CONVERTER_CST.AsString = 'S') then
            begin
              if ((Copy(DMSpedFiscal.fdqryBlocoC_RegC190CST.AsString, 2, 2) = '10') or
                 (Copy(DMSpedFiscal.fdqryBlocoC_RegC190CST.AsString, 2, 2) = '60') or
                 (Copy(DMSpedFiscal.fdqryBlocoC_RegC190CST.AsString, 2, 2) = '70'))
              then
              begin
                vBCIcms       := vBCIcms + 0;
                vVlrIcms      := vVlrIcms + 0;
              end
              else
              begin
                vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS.AsCurrency;
                vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS.AsCurrency;
              end;
            end
            else
            begin
              if (Copy(DMSpedFiscal.fdqryBlocoC_RegC190CST.AsString, 2, 2) = '60') then
              begin
                vBCIcms       := vBCIcms + 0;
                vVlrIcms      := vVlrIcms + 0;
                vBCST         := vBCST + 0;
                vVlrST        := vVlrST + 0;
                vVlrSTFCP     := vVlrSTFCP + 0;
                vVlrOutras    := vVlrOutras + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                VL_BC_ICMS    := 0;
                ALIQ_ICMS     := 0;
                VL_ICMS       := 0;
                VL_BC_ICMS_ST := 0;
                VL_ICMS_ST    := 0;
              end
              else
              begin
                vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS.AsCurrency;
                vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS.AsCurrency;
                vVlrOutras    := vVlrOutras + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;

                if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString,
                                                          DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
                   (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
                then
                begin
                  vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                  vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                  VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                  VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                end
                else
                if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString,
                                                             DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
                then
                begin
                  vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                  vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                  VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                  VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                end
                else
                begin
                  vBCST         := vBCST + 0;
                  vVlrST        := vVlrST + 0;
                  vVlrSTFCP     := vVlrSTFCP + 0;
                  VL_BC_ICMS_ST := VL_BC_ICMS_ST + 0;
                  VL_ICMS_ST    := VL_ICMS_ST + 0;
                end;
              end;
            end;
          end
          else
          begin
            vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS.AsCurrency;
            vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS.AsCurrency;
            vVlrOutras    := vVlrOutras + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;

            if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString,
                                                      DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
               (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
            then
            begin
              vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
              vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
              VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
              VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
            end
            else
            if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString,
                                                         DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
            then
            begin
              vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
              vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
              VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
              VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
            end
            else
            begin
              vBCST         := vBCST + 0;
              vVlrST        := vVlrST + 0;
              vVlrSTFCP     := vVlrSTFCP + 0;
              VL_BC_ICMS_ST := VL_BC_ICMS_ST + 0;
              VL_ICMS_ST    := VL_ICMS_ST + 0;
            end;
          end;
        end;
      end
      else
      begin
        if ((DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString = '5929') or
            (DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString = '6929'))
        then
        begin
          vBCIcms       := vBCIcms + 0;
          vVlrIcms      := vVlrIcms + 0;
          vBCST         := vBCST + 0;
          vVlrST        := vVlrST + 0;
          vVlrSTFCP     := vVlrSTFCP + 0;
          vVlrOutras    := vVlrOutras + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
          VL_BC_ICMS    := VL_BC_ICMS + 0;
          ALIQ_ICMS     := ALIQ_ICMS + 0;
          VL_ICMS       := VL_ICMS + 0;
          VL_BC_ICMS_ST := VL_BC_ICMS_ST + 0;
          VL_ICMS_ST    := VL_ICMS_ST + 0;
        end
        else
        begin
          if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ATIVIDADE.AsInteger = 1) then
          begin
            if (DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency > 0) then
            begin
              if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CONVERTER_CST.AsString = 'S') then
              begin
                if ((Copy(DMSpedFiscal.fdqryBlocoC_RegC190CST.AsString, 2, 2) = '10') or
                    (Copy(DMSpedFiscal.fdqryBlocoC_RegC190CST.AsString, 2, 2) = '60') or
                    (Copy(DMSpedFiscal.fdqryBlocoC_RegC190CST.AsString, 2, 2) = '70'))
                then
                begin
                  vBCIcms       := vBCIcms + 0;
                  vVlrIcms      := vVlrIcms + 0;
                  vBCST         := vBCST + 0;
                  vVlrST        := vVlrST + 0;
                  vVlrSTFCP     := vVlrSTFCP + 0;
                  vVlrOutras    := vVlrOutras + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                  VL_BC_ICMS    := VL_BC_ICMS + 0;
                  ALIQ_ICMS     := ALIQ_ICMS + 0;
                  VL_ICMS       := VL_ICMS + 0;
                  VL_BC_ICMS_ST := VL_BC_ICMS_ST + 0;
                  VL_ICMS_ST    := VL_ICMS_ST + 0;
                end
                else
                begin
                  vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS.AsCurrency;
                  vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS.AsCurrency;
                  vVlrOutras    := vVlrOutras + 0;

                  if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString,
                                                            DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
                     (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
                  then
                  begin
                    vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                    vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                    VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                    VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                  end
                  else
                  if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString,
                                                               DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
                  then
                  begin
                    vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                    vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                    VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                    VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                  end
                  else
                  begin
                    vBCST         := vBCST + 0;
                    vVlrST        := vVlrST + 0;
                    vVlrSTFCP     := vVlrSTFCP + 0;
                    VL_BC_ICMS_ST := VL_BC_ICMS_ST + 0;
                    VL_ICMS_ST    := VL_ICMS_ST + 0;
                  end;
                end;
              end
              else
              begin
                if (Copy(DMSpedFiscal.fdqryBlocoC_RegC190CST.AsString, 2, 2) = '60') then
                begin
                  vBCIcms       := vBCIcms + 0;
                  vVlrIcms      := vVlrIcms + 0;
                  vBCST         := vBCST + 0;
                  vVlrST        := vVlrST + 0;
                  vVlrSTFCP     := vVlrSTFCP + 0;
                  vVlrOutras    := vVlrOutras + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                  VL_BC_ICMS    := VL_BC_ICMS + 0;
                  ALIQ_ICMS     := ALIQ_ICMS + 0;
                  VL_ICMS       := VL_ICMS + 0;
                  VL_BC_ICMS_ST := VL_BC_ICMS_ST + 0;
                  VL_ICMS_ST    := VL_ICMS_ST + 0;
                end
                else
                begin
                  vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS.AsCurrency;
                  vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS.AsCurrency;
                  vVlrOutras    := vVlrOutras + 0;

                  if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString,
                                                            DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
                     (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
                  then
                  begin
                    vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                    vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                    VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                    VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                  end
                  else
                  if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString,
                                                               DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
                  then
                  begin
                    vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                    vVlrST := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;

                    VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;

                    if ((Copy(DMSpedFiscal.fdqryBlocoC_RegC190CST.AsString, 2, 2) = '10') and
                       (DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString = '6403') and
                       (pUF = 'RJ'))
                    then
                    begin
                      VL_ICMS_ST := (DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency +
                                          DMSpedFiscal.fdqryBlocoC_RegC190VLR_FCP_ST.AsCurrency);
                      vVlrSTFCP := vVlrSTFCP + DMSpedFiscal.fdqryBlocoC_RegC190VLR_FCP_ST.AsCurrency;
                    end
                    else
                      VL_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                  end
                  else
                  begin
                    vBCST         := vBCST + 0;
                    vVlrST        := vVlrST + 0;
                    vVlrSTFCP     := vVlrSTFCP + 0;
                    VL_BC_ICMS_ST := VL_BC_ICMS_ST + 0;
                    VL_ICMS_ST    := VL_ICMS_ST + 0;
                  end;
                end;
              end;
            end
            else
            begin
              vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS.AsCurrency;
              vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS.AsCurrency;
              vVlrOutras    := vVlrOutras + 0;

              if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString,
                                                        DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
                 (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
              then
              begin
                vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
              end
              else
              if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString,
                                                           DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
              then
              begin
                vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
                VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
                VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
              end
              else
              begin
                vBCST         := vBCST + 0;
                vVlrST        := vVlrST + 0;
                vVlrSTFCP     := vVlrSTFCP + 0;
                VL_BC_ICMS_ST := VL_BC_ICMS_ST + 0;
                VL_ICMS_ST    := VL_ICMS_ST + 0;
              end;
            end;
          end
          else
          begin
            vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS.AsCurrency;
            vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS.AsCurrency;
            vVlrOutras    := vVlrOutras + 0;

            if ((UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString,
                                                      DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True) and
               (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INFORMAR_DEVOLUCAO.AsString = 'S'))
            then
            begin
              vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
              vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
              VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
              VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
            end
            else
            if not(UClassSpedFiscal.VerificarSeDevolucao(DMSpedFiscal.fdqryBlocoC_RegC190NFI_CFOP.AsString,
                                                         DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
            then
            begin
              vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
              vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
              VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS_ST.AsCurrency;
              VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC190VLR_ICMS_ST.AsCurrency;
            end
            else
            begin
              vBCST         := vBCST + 0;
              vVlrST        := vVlrST + 0;
              vVlrSTFCP     := vVlrSTFCP + 0;
              VL_BC_ICMS_ST := VL_BC_ICMS_ST + 0;
              VL_ICMS_ST    := VL_ICMS_ST + 0;
            end;
          end;
        end;
      end;

      if (DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS.AsCurrency > 0) then
        VL_RED_BC     := Abs(DMSpedFiscal.fdqryBlocoC_RegC190VLR_OP.AsCurrency - DMSpedFiscal.fdqryBlocoC_RegC190VLR_BC_ICMS.AsCurrency)
      else
        VL_RED_BC     := 0;

      VL_IPI        := DMSpedFiscal.fdqryBlocoC_RegC190VLR_IPI.AsCurrency;
      COD_OBS       := '';

      // Somar Valores ICMS para informar Bloco E
      if (VL_ICMS > 0) then
        UClassSpedFiscal.SomarBlocoE_RegE110(DMSpedFiscal.fdqryBlocoC_RegC100NOP_TIPO.AsString , CFOP, VL_ICMS);

      // Somar Valores ICMSST para informar Bloco E
      if (VL_ICMS_ST > 0) then
        UClassSpedFiscal.SomarBlocoE_RegE210(CFOP, VL_ICMS_ST);

    end;
    DMSpedFiscal.fdqryBlocoC_RegC190.Next;
  end;
  DMSpedFiscal.fdqryBlocoC_RegC190.Close;
end;

procedure MontarRegistroC300(pBlocoC: TBloco_C);
var
  vRegistroC300: TRegistroC300;
begin
  UClassSpedFiscal.AbrirQueryBlocoC_RegC300();
  DMSpedFiscal.fdqryBlocoC_RegC300.First;
  while not(DMSpedFiscal.fdqryBlocoC_RegC300.Eof) do
  begin
    vRegistroC300 :=  pBlocoC.RegistroC300New;
    with vRegistroC300 do
    begin
      UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro C300');
      COD_MOD     := '02';
      SER         := 'D';
      NUM_DOC_INI := DMSpedFiscal.fdqryBlocoC_RegC300NFC_ID_MIN.AsString;
      NUM_DOC_FIN := DMSpedFiscal.fdqryBlocoC_RegC300NFC_ID_MAX.AsString;
      DT_DOC      := DMSpedFiscal.fdqryBlocoC_RegC300NFC_DT_VENDA.AsDateTime;
      VL_DOC      := DMSpedFiscal.fdqryBlocoC_RegC300NFCI_VALOR_TOTAL.AsCurrency;
      VL_PIS      := DMSpedFiscal.fdqryBlocoC_RegC300NFCI_VALOR_PIS.AsCurrency;
      VL_COFINS   := DMSpedFiscal.fdqryBlocoC_RegC300NFCI_VALOR_COFINS.AsCurrency;
    end;
    // REGISTRO C320: REGISTRO ANALÍTICO DO RESUMO DIÁRIO DAS NOTAS FISCAIS DE VENDA A CONSUMIDOR (CÓDIGO 02).
    UclassSpedFiscal.MontarRegistroC320(DMSpedFiscal.ACBrSpedFiscal.Bloco_C, DMSpedFiscal.fdqryBlocoC_RegC300NFC_DT_VENDA.AsDateTime);
    DMSpedFiscal.fdqryBlocoC_RegC300.Next;
  end;
  DMSpedFiscal.fdqryBlocoC_RegC300.Close;
end;

procedure MontarRegistroC320(pBlocoC: TBloco_C; pDataVenda: TDate);
var
  vRegistroC320: TRegistroC320;
begin
  UClassSpedFiscal.AbrirQueryBlocoC_RegC320(pDataVenda);
  DMSpedFiscal.fdqryBlocoC_RegC320.First;
  while not(DMSpedFiscal.fdqryBlocoC_RegC320.Eof) do
  begin
    vRegistroC320 :=  pBlocoC.RegistroC320New;
    with vRegistroC320 do
    begin
      UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro C320');
      CST_ICMS   := TGlobal.GetInstance.PreencherEspacoEsquerda(DMSpedFiscal.fdqryBlocoC_RegC320PRDT_ICMS_CST.AsString, '0',3);
      CFOP       := '5929';
      ALIQ_ICMS  := DMSpedFiscal.fdqryBlocoC_RegC320PRDT_ICMS_ALIQ.AsCurrency;
      VL_OPR     := DMSpedFiscal.fdqryBlocoC_RegC320NFCI_VALOR_TOTAL.AsCurrency;
      if (DMSpedFiscal.fdqryBlocoC_RegC320PRDT_ICMS_ALIQ.AsCurrency > 0) then
      begin
        VL_BC_ICMS := DMSpedFiscal.fdqryBlocoC_RegC320NFCI_VALOR_TOTAL.AsCurrency;
        VL_ICMS    := TGlobal.GetInstance.Arredondar(((DMSpedFiscal.fdqryBlocoC_RegC320NFCI_VALOR_TOTAL.AsCurrency * DMSpedFiscal.fdqryBlocoC_RegC320PRDT_ICMS_ALIQ.AsCurrency) / 100), 2);
      end;
    end;
    // REGISTRO C321: ITENS DO RESUMO DIÁRIO DOS DOCUMENTOS (CÓDIGO 02).
    UclassSpedFiscal.MontarRegistroC321(DMSpedFiscal.ACBrSpedFiscal.Bloco_C, DMSpedFiscal.fdqryBlocoC_RegC320PRDT_ICMS_ALIQ.AsCurrency, DMSpedFiscal.fdqryBlocoC_RegC320NFCI_TRIBUTACAO.AsString, pDataVenda);
    DMSpedFiscal.fdqryBlocoC_RegC320.Next;
  end;
  DMSpedFiscal.fdqryBlocoC_RegC320.Close;
end;

procedure MontarRegistroC321(pBlocoC: TBloco_C; pAliquota: Currency; pTributacao: string; pDataVenda: TDate);
var
  vRegistroC321: TRegistroC321;
begin
  UClassSpedFiscal.AbrirQueryBlocoC_RegC321(pAliquota, pTributacao, pDataVenda);
  DMSpedFiscal.fdqryBlocoC_RegC321.First;
  while not(DMSpedFiscal.fdqryBlocoC_RegC321.Eof) do
  begin
    vRegistroC321 :=  pBlocoC.RegistroC321New;
    with vRegistroC321 do
    begin
      UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro C321');
      COD_ITEM    := DMSpedFiscal.fdqryBlocoC_RegC321NFCI_PRODUTO.AsString;
      QTD         := DMSpedFiscal.fdqryBlocoC_RegC321NFCI_QUANTIDADE.AsCurrency;
      UNID        := DMSpedFiscal.fdqryBlocoC_RegC321NFCI_UNIDADE.AsString;
      VL_ITEM     := DMSpedFiscal.fdqryBlocoC_RegC321NFCI_VALOR_TOTAL.AsCurrency;
      if (DMSpedFiscal.fdqryBlocoC_RegC321NFCI_ALIQUOTA.AsCurrency > 0) then
      begin
        VL_BC_ICMS := DMSpedFiscal.fdqryBlocoC_RegC321NFCI_VALOR_TOTAL.AsCurrency;
        VL_ICMS    := TGlobal.GetInstance.Arredondar(((DMSpedFiscal.fdqryBlocoC_RegC321NFCI_VALOR_TOTAL.AsCurrency * DMSpedFiscal.fdqryBlocoC_RegC321NFCI_ALIQUOTA.AsCurrency) / 100), 2);
      end;
      VL_PIS      := DMSpedFiscal.fdqryBlocoC_RegC321NFCI_VALOR_PIS.AsCurrency;
      VL_COFINS   := DMSpedFiscal.fdqryBlocoC_RegC321NFCI_VALOR_COFINS.AsCurrency;
      // Somar Valores ICMS para informar Bloco E
      if (VL_ICMS > 0) then
        UClassSpedFiscal.SomarBlocoE_RegE110('S' ,'5929', VL_ICMS);
    end;
    DMSpedFiscal.fdqryBlocoC_RegC321.Next;
  end;
  DMSpedFiscal.fdqryBlocoC_RegC321.Close;
end;

procedure MontarRegistroC400(pBlocoC: TBloco_C);
var
  vRegistroC400: TRegistroC400;
begin
  DMSpedFiscal.fdqryBlocoC_RegC400.First;
  while not(DMSpedFiscal.fdqryBlocoC_RegC400.Eof) do
  begin
    vRegistroC400 :=  pBlocoC.RegistroC400New;
    with vRegistroC400 do
    begin
      COD_MOD := '2D';
      case (DMSpedFiscal.fdqryBlocoC_RegC400ECF_MODELO.AsInteger) of
        0  : ECF_MOD := 'NENHUM';
        1  : ECF_MOD := 'NAOFISCAL';
        2  : ECF_MOD := 'BEMATECH';
        3  : ECF_MOD := 'SWEDA';
        4  : ECF_MOD := 'DARUMA';
        5  : ECF_MOD := 'SCHALTER';
        6  : ECF_MOD := 'MECAF';
        7  : ECF_MOD := 'YANCO';
        8  : ECF_MOD := 'DATAREGIS';
        9  : ECF_MOD := 'URANO';
        10 : ECF_MOD := 'CASH';
        11 : ECF_MOD := 'QUATTRO';
        12 : ECF_MOD := 'FISCNET';
        13 : ECF_MOD := 'EPSON';
        14 : ECF_MOD := 'NCR';
        15 : ECF_MOD := 'SWEDASTX';
      end;
      ECF_FAB := DMSpedFiscal.fdqryBlocoC_RegC400ECF_NUMERO_SERIE.AsString;
      ECF_CX  := DMSpedFiscal.fdqryBlocoC_RegC400ECF_NUMERO_CX.AsString;
      UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro C400 ' + ' - ' +
                                            DMSpedFiscal.fdqryBlocoC_RegC400ECF_NUMERO_SERIE.AsString + ' - ' +
                                            FormatFloat('000', DMSpedFiscal.fdqryBlocoC_RegC400RDZ_ECF.AsInteger));
    end;

    // Registro C405: Reduções Z referentes às impressoras fiscais cadastradas.
    UclassSpedFiscal.MontarRegistroC405(DMSpedFiscal.ACBrSpedFiscal.Bloco_C);

     DMSpedFiscal.fdqryBlocoC_RegC400.Next;
  end;
  DMSpedFiscal.fdqryBlocoC_RegC400.Close;
end;

procedure MontarRegistroC405(pBlocoC: TBloco_C);
var  {Apresentar as informações da Redução Z de cada equipamento ECF em funcionamento.}
  vRegistroC405: TRegistroC405;
begin
  UClassSpedFiscal.AbrirQueryBlocoC_RegC405(DMSpedFiscal.fdqryBlocoC_RegC400RDZ_ECF.AsInteger);
  DMSpedFiscal.fdqryBlocoC_RegC405.First;
  while not(DMSpedFiscal.fdqryBlocoC_RegC405.Eof) do
  begin
    vRegistroC405 :=  pBlocoC.RegistroC405New;
    with vRegistroC405 do
    begin
      UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro C405 - ' +
                                            DMSpedFiscal.fdqryBlocoC_RegC400ECF_NUMERO_SERIE.AsString + ' - ' +
                                            DMSpedFiscal.fdqryBlocoC_RegC405RDZ_DATA_MOVIMENTO.AsString + ' - ' +
                                            FormatFloat('000', DMSpedFiscal.fdqryBlocoC_RegC400RDZ_ECF.AsInteger));
      DT_DOC      := DMSpedFiscal.fdqryBlocoC_RegC405RDZ_DATA_MOVIMENTO.AsDateTime;
      CRO         := DMSpedFiscal.fdqryBlocoC_RegC405RDZ_CRO.AsInteger;
      CRZ         := DMSpedFiscal.fdqryBlocoC_RegC405RDZ_CRZ.AsInteger;
      NUM_COO_FIN := DMSpedFiscal.fdqryBlocoC_RegC405RDZ_COO.AsInteger;
      GT_FIN      := DMSpedFiscal.fdqryBlocoC_RegC405RDZ_GRANDE_TOTAL.AsCurrency;
      VL_BRT      := DMSpedFiscal.fdqryBlocoC_RegC405RDZ_VENDA_BRUTA.AsCurrency;
    end;

    // Registro C420: Totalizadores Parciais das Reduções Z.
    UclassSpedFiscal.MontarRegistroC420(DMSpedFiscal.ACBrSpedFiscal.Bloco_C);

    DMSpedFiscal.fdqryBlocoC_RegC405.Next;
  end;
  DMSpedFiscal.fdqryBlocoC_RegC405.Close;
end;

procedure MontarRegistroC420(pBlocoC: TBloco_C);
var
  vRegistroC420: TRegistroC420;
  vAliquota: string;
begin
  UClassSpedFiscal.AbrirQueryBlocoC_RegC420(DMSpedFiscal.fdqryBlocoC_RegC400RDZ_ECF.AsInteger,
                                            DMSpedFiscal.fdqryBlocoC_RegC405RDZ_ID.AsInteger);
  DMSpedFiscal.fdqryBlocoC_RegC420.First;
  while not(DMSpedFiscal.fdqryBlocoC_RegC420.Eof) do
  begin
    UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro C420 - ' +
                                          DMSpedFiscal.fdqryBlocoC_RegC400ECF_NUMERO_SERIE.AsString + ' - ' +
                                          DMSpedFiscal.fdqryBlocoC_RegC405RDZ_DATA_MOVIMENTO.AsString + ' - ' +
                                          FormatFloat('000', DMSpedFiscal.fdqryBlocoC_RegC400RDZ_ECF.AsInteger));
    if (DMSpedFiscal.fdqryBlocoC_RegC420RDZI_TIPO.AsString = 'T') or
       (DMSpedFiscal.fdqryBlocoC_RegC420RDZI_INDICE.AsString = 'FF') or
       (DMSpedFiscal.fdqryBlocoC_RegC420RDZI_INDICE.AsString = 'II') or
       (DMSpedFiscal.fdqryBlocoC_RegC420RDZI_INDICE.AsString = 'NN') then
    begin
      if (DMSpedFiscal.fdqryBlocoC_RegC420RDZI_TOTAL.AsCurrency > 0) then
      begin
        vRegistroC420 :=  pBlocoC.RegistroC420New;
        with vRegistroC420 do
        begin
          if DMSpedFiscal.fdqryBlocoC_RegC420RDZI_TIPO.AsString = 'T' then
          begin
            NR_TOT := DMSpedFiscal.fdqryBlocoC_RegC420RDZI_INDICE.AsInteger;
            COD_TOT_PAR := 'T' + TGlobal.GetInstance.RemovePalavra(FormatFloat('00.00', DMSpedFiscal.fdqryBlocoC_RegC420RDZI_ALIQUOTA.AsCurrency), ',');
            VLR_ACUM_TOT := DMSpedFiscal.fdqryBlocoC_RegC420RDZI_TOTAL.AsCurrency;
          end
          else
          if DMSpedFiscal.fdqryBlocoC_RegC420RDZI_INDICE.AsString = 'FF' then
          begin
            COD_TOT_PAR := 'F1';
            VLR_ACUM_TOT := DMSpedFiscal.fdqryBlocoC_RegC420RDZI_TOTAL.AsCurrency;
          end
          else
          if DMSpedFiscal.fdqryBlocoC_RegC420RDZI_INDICE.AsString = 'II' then
          begin
            COD_TOT_PAR := 'I1';
            VLR_ACUM_TOT := DMSpedFiscal.fdqryBlocoC_RegC420RDZI_TOTAL.AsCurrency;
          end
          else
          if DMSpedFiscal.fdqryBlocoC_RegC420RDZI_INDICE.AsString = 'NN' then
          begin
            COD_TOT_PAR := 'N1';
            VLR_ACUM_TOT := DMSpedFiscal.fdqryBlocoC_RegC420RDZI_TOTAL.AsCurrency;
          end;
        end;
        // Registro C425: Resumo dos Itens do Movimento Diário por Redução Z. PERFIL B
//        if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_PERFIL.AsString = 'B') then
//        begin
        if (DMSpedFiscal.fdqryBlocoC_RegC420RDZI_TIPO.AsString = 'T') then
          vAliquota := CurrToStr(DMSpedFiscal.fdqryBlocoC_RegC420RDZI_ALIQUOTA.AsCurrency)
        else
        if (DMSpedFiscal.fdqryBlocoC_RegC420RDZI_INDICE.AsString = 'FF') then
          vAliquota := 'F'
        else
        if (DMSpedFiscal.fdqryBlocoC_RegC420RDZI_INDICE.AsString = 'II') then
          vAliquota := 'I'
        else
        if (DMSpedFiscal.fdqryBlocoC_RegC420RDZI_INDICE.AsString = 'NN') then
          vAliquota := 'N';
        UclassSpedFiscal.MontarRegistroC425(vAliquota, DMSpedFiscal.ACBrSpedFiscal.Bloco_C);
      end;
    end;
    DMSpedFiscal.fdqryBlocoC_RegC420.Next;
  end;

  if (DMSpedFiscal.fdqryBlocoC_RegC405RDZ_ICMS_CANCELAMENTO.AsCurrency > 0) then
  begin
    vRegistroC420 :=  pBlocoC.RegistroC420New;
    with vRegistroC420 do
    begin
      COD_TOT_PAR := 'Can-T';
      VLR_ACUM_TOT := DMSpedFiscal.fdqryBlocoC_RegC405RDZ_ICMS_CANCELAMENTO.AsCurrency;
    end;
  end;

  if (DMSpedFiscal.fdqryBlocoC_RegC405RDZ_ICMS_DESCONTO.AsCurrency > 0) then
  begin
    vRegistroC420 :=  pBlocoC.RegistroC420New;
    with vRegistroC420 do
    begin
      COD_TOT_PAR := 'DT';
      VLR_ACUM_TOT := DMSpedFiscal.fdqryBlocoC_RegC405RDZ_ICMS_DESCONTO.AsCurrency;
    end;
  end;

  if (DMSpedFiscal.fdqryBlocoC_RegC405RDZ_ICMS_ACRESCIMO.AsCurrency > 0) then
  begin
    vRegistroC420 :=  pBlocoC.RegistroC420New;
    with vRegistroC420 do
    begin
      COD_TOT_PAR := 'AT';
      VLR_ACUM_TOT := DMSpedFiscal.fdqryBlocoC_RegC405RDZ_ICMS_ACRESCIMO.AsCurrency;
    end;
  end;

  DMSpedFiscal.fdqryBlocoC_RegC420.Close;
end;

procedure MontarRegistroC425(pAliquota: string; pBlocoC: TBloco_C);
var
  vRegistroC425: TRegistroC425;
begin
  UClassSpedFiscal.AbrirQueryBlocoC_RegC425(DMSpedFiscal.fdqryBlocoC_RegC400RDZ_ECF.AsInteger,
                                            pAliquota,
                                            DMSpedFiscal.fdqryBlocoC_RegC405RDZ_DATA_MOVIMENTO.AsDateTime);
  DMSpedFiscal.fdqryBlocoC_RegC425.First;
  while not(DMSpedFiscal.fdqryBlocoC_RegC425.Eof) do
  begin
    UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro C425 - ' +
                                           DMSpedFiscal.fdqryBlocoC_RegC400ECF_NUMERO_SERIE.AsString + ' - ' +
                                           DMSpedFiscal.fdqryBlocoC_RegC405RDZ_DATA_MOVIMENTO.AsString + ' - ' +
                                           FormatFloat('000', DMSpedFiscal.fdqryBlocoC_RegC400RDZ_ECF.AsInteger));
    vRegistroC425 :=  pBlocoC.RegistroC425New;
    with vRegistroC425 do
    begin
      COD_ITEM  := DMSpedFiscal.fdqryBlocoC_RegC425CFII_PRODUTO.AsString;
      QTD       := DMSpedFiscal.fdqryBlocoC_RegC425QTD_TOTAL.AsCurrency;
      UNID      := DMSpedFiscal.fdqryBlocoC_RegC425CFII_UNIDADE.AsString;
      VL_ITEM   := Abs(DMSpedFiscal.fdqryBlocoC_RegC425TOTAL_ITEM.AsCurrency);
      {Não possuem valores para estes registros se o cliente gerar o sped pis/cofins}
      if (DMSpedFiscal.fdqryBlocoC_RegC425PRDT_PIS_ALIQ_SAI.AsCurrency > 0) then
        VL_PIS  := Abs(DMSpedFiscal.fdqryBlocoC_RegC425TOTAL_PIS.AsCurrency)
      else
        VL_PIS  := Abs(TGlobal.GetInstance.Arredondar((DMSpedFiscal.fdqryBlocoC_RegC425TOTAL_ITEM.AsCurrency * 1.65) / 100, 2));
      if (DMSpedFiscal.fdqryBlocoC_RegC425PRDT_CONFINS_ALIQ_SAI.AsCurrency > 0) then
        VL_COFINS := Abs(DMSpedFiscal.fdqryBlocoC_RegC425TOTAL_COFINS.AsCurrency)
      else
        VL_COFINS := Abs(TGlobal.GetInstance.Arredondar((DMSpedFiscal.fdqryBlocoC_RegC425TOTAL_ITEM.AsCurrency * 7.6) / 100, 2));
    end;
    DMSpedFiscal.fdqryBlocoC_RegC425.Next;
  end;
  // Registro C490: Documento Fiscal Emitido por ECF.
  UclassSpedFiscal.MontarRegistroC490(pAliquota, DMSpedFiscal.ACBrSpedFiscal.Bloco_C);

  DMSpedFiscal.fdqryBlocoC_RegC425.Close;
end;

procedure MontarRegistroC490(pAliquota: string; pBlocoC: TBloco_C);
var
  vRegistroC490: TRegistroC490;
begin
  UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro C490 - ' +
                                         DMSpedFiscal.fdqryBlocoC_RegC400ECF_NUMERO_SERIE.AsString + ' - ' +
                                         DMSpedFiscal.fdqryBlocoC_RegC405RDZ_DATA_MOVIMENTO.AsString  + ' - ' +
                                         FormatFloat('000', DMSpedFiscal.fdqryBlocoC_RegC400RDZ_ECF.AsInteger));
  UClassSpedFiscal.AbrirQueryBlocoC_RegC490(DMSpedFiscal.fdqryBlocoC_RegC400RDZ_ECF.AsInteger, pAliquota, DMSpedFiscal.fdqryBlocoC_RegC405RDZ_DATA_MOVIMENTO.AsDateTime);
  DMSpedFiscal.fdqryBlocoC_RegC490.First;
  while not(DMSpedFiscal.fdqryBlocoC_RegC490.Eof) do
  begin
    vRegistroC490 :=  pBlocoC.RegistroC490New;
    with vRegistroC490 do
    begin
      if (DMSpedFiscal.fdqryBlocoC_RegC490CFII_ALIQUOTA.AsCurrency > 0) then
      begin
        CFOP     := '5102';
        CST_ICMS := '000';
        VL_BC_ICMS := DMSpedFiscal.fdqryBlocoC_RegC490CFII_VALOR_TOTAL.AsCurrency;
        VL_ICMS    := TGlobal.GetInstance.Arredondar((DMSpedFiscal.fdqryBlocoC_RegC490CFII_VALOR_TOTAL.AsCurrency * DMSpedFiscal.fdqryBlocoC_RegC490CFII_ALIQUOTA.AsCurrency) / 100, 2);
      end
      else
      if (DMSpedFiscal.fdqryBlocoC_RegC490CFII_TRIBUTACAO.AsString = 'I') then
      begin
        CFOP     := '5102';
        CST_ICMS := '040';
      end
      else
      if (DMSpedFiscal.fdqryBlocoC_RegC490CFII_TRIBUTACAO.AsString = 'N') then
      begin
        CFOP     := '5102';
        CST_ICMS := '000';
      end
      else
      if (DMSpedFiscal.fdqryBlocoC_RegC490CFII_TRIBUTACAO.AsString = 'F') then
      begin
        CFOP     := DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CFOP_ST.AsString;
        CST_ICMS := '060';
      end;
      ALIQ_ICMS  := DMSpedFiscal.fdqryBlocoC_RegC490CFII_ALIQUOTA.AsCurrency;
      VL_OPR     := DMSpedFiscal.fdqryBlocoC_RegC490CFII_VALOR_TOTAL.AsCurrency;
      // Somar Valores ICMS para informar Bloco E
      if (VL_ICMS > 0) then
        UClassSpedFiscal.SomarBlocoE_RegE110('S', CFOP, VL_ICMS);

    end;
    DMSpedFiscal.fdqryBlocoC_RegC490.Next;
  end;
  DMSpedFiscal.fdqryBlocoC_RegC490.Close;
end;

{=================================================== FIM DO BLOCO DE CUPONS FISCAIS ==============================================}
procedure MontarRegistroC500(pBlocoC: TBloco_C);
begin
  //Este registro deve ser gerado para cada documento fiscal código 01, 1B, 04, 55 e 65, conforme item 4.1.1 do Ato
  //COTEPE/ICMS nº 09, de 18 de abril de 2008, registrando a entrada ou saída de produtos ou outras situações que envolvam
  //a emissão dos documentos fiscais mencionados

  DMSpedFiscal.fdqryBlocoC_RegC500.First;
  while not(DMSpedFiscal.fdqryBlocoC_RegC500.Eof) do
  begin
    with pBlocoC.RegistroC500New do
    begin
      UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro C500');
      vVlrOutras := 0;
      vBCIcms    := 0;
      vBCST      := 0;
      vVlrIcms   := 0;
      vVlrST     := 0;

      IND_EMIT := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoC_RegC500NOP_EMITIR_RECEBER.AsString = 'E', edEmissaoPropria, edTerceiros);
      IND_OPER := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoC_RegC500NOP_TIPO.AsString = 'S', tpSaidaPrestacao, tpEntradaAquisicao);
      COD_MOD  := DMSpedFiscal.fdqryBlocoC_RegC500NF_MODELO.AsString;
      COD_SIT  := UClassSpedFiscal.ConvCodSituacao(DMSpedFiscal.fdqryBlocoC_RegC500NF_STATUS.AsString);
      SER      := Trim(DMSpedFiscal.fdqryBlocoC_RegC500NF_SERIE.AsString);
      NUM_DOC  := Trim(DMSpedFiscal.fdqryBlocoC_RegC500NF_NUMERO.AsString);

      if not (UClassSpedFiscal.ConvCodSituacao(DMSpedFiscal.fdqryBlocoC_RegC500NF_STATUS.AsString) in [sdCancelado, sdCanceladoExtemp, sdDoctoDenegado]) then
      begin
        COD_PART   := Trim(DMSpedFiscal.fdqryBlocoC_RegC500NOP_DESTINATARIO_REMETENTE.AsString + DMSpedFiscal.fdqryBlocoC_RegC500DEST_CNPJ_CPF.AsString);
        DT_DOC     := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoC_RegC500NOP_EMITIR_RECEBER.AsString = 'E', DMSpedFiscal.fdqryBlocoC_RegC500NF_DT_EMISSAO.AsDateTime, DMSpedFiscal.fdqryBlocoC_RegC500NF_DATA_SAIDA.AsDateTime);
        DT_E_S     := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoC_RegC500NOP_EMITIR_RECEBER.AsString = 'E', DMSpedFiscal.fdqryBlocoC_RegC500NF_DT_EMISSAO.AsDateTime, DMSpedFiscal.fdqryBlocoC_RegC500NF_DT_EMISSAO.AsDateTime);
        VL_DOC     := DMSpedFiscal.fdqryBlocoC_RegC500NF_VALOR_TOTAL.AsCurrency;
        VL_FORN    := DMSpedFiscal.fdqryBlocoC_RegC500NF_VALOR_TOTAL.AsCurrency;
        VL_DESC    := DMSpedFiscal.fdqryBlocoC_RegC500NF_VALOR_DESCONTO.AsCurrency;
        VL_BC_ICMS := DMSpedFiscal.fdqryBlocoC_RegC500NF_VALOR_BC_ICMS.AsCurrency;
        VL_ICMS    := DMSpedFiscal.fdqryBlocoC_RegC500NF_VALOR_ICMS.AsCurrency;
        VL_PIS     := DMSpedFiscal.fdqryBlocoC_RegC500NF_VALOR_PIS.AsCurrency;;   // Verificar
        VL_COFINS  := DMSpedFiscal.fdqryBlocoC_RegC500NF_VALOR_COFINS.AsCurrency;;   // Verificar


        // REGISTRO C590: REGISTRO ANALÍTICO DO DOCUMENTO (CÓDIGO 06, 29, 28).
        UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro C590');
        UClassSpedFiscal.MontarRegistroC590(pBlocoC);

        //Quando for comercio e cst 010 e 070 os valores de st vão para outras despesas
        if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ATIVIDADE.AsInteger = 1) then
        begin
          VL_BC_ICMS     := vBCIcms;
          VL_ICMS        := vVlrIcms;
          VL_BC_ICMS_ST  := vBCST;
          VL_ICMS_ST     := vVlrST;
        end
        else
        begin
          VL_BC_ICMS_ST  := DMSpedFiscal.fdqryBlocoC_RegC500NF_VALOR_BC_ST.AsCurrency;
          VL_ICMS_ST     := DMSpedFiscal.fdqryBlocoC_RegC500NF_VALOR_ST.AsCurrency;
        end;
      end;
    end;
    DMSpedFiscal.fdqryBlocoC_RegC500.Next;
  end;
  DMSpedFiscal.fdqryBlocoC_RegC500.Close;
end;

procedure MontarRegistroC590(pBlocoC: TBloco_C);
var
  vRegistroC590: TRegistroC590;
begin
  //  REGISTRO C590: REGISTRO ANALÍTICO DO DOCUMENTO (CÓDIGO 06, 26, 28).
  //  Este registro tem por objetivo representar a escrituração dos documentos fiscais totalizados por CST, CFOP e Alíquota de ICMS.
  UClassSpedFiscal.AbrirQueryBlocoC_RegC590(DMSpedFiscal.fdqryBlocoC_RegC500NF_ID.AsInteger);
  DMSpedFiscal.fdqryBlocoC_RegC590.First;
  while not(DMSpedFiscal.fdqryBlocoC_RegC590.Eof) do
  begin
    vRegistroC590 :=  pBlocoC.RegistroC590New;
    with vRegistroC590 do
    begin
      CST_ICMS      := DMSpedFiscal.fdqryBlocoC_RegC590CST.AsString;
      CFOP          := DMSpedFiscal.fdqryBlocoC_RegC590NFI_CFOP.AsString;
      ALIQ_ICMS     := DMSpedFiscal.fdqryBlocoC_RegC590NFI_ICMS_ALIQ.AsCurrency;
      VL_OPR        := Abs(DMSpedFiscal.fdqryBlocoC_RegC590VLR_OP.AsCurrency);
      VL_BC_ICMS    := DMSpedFiscal.fdqryBlocoC_RegC590VLR_BC_ICMS.AsCurrency;
      VL_ICMS       := DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS.AsCurrency;

      if ((DMSpedFiscal.fdqryBlocoC_RegC590NFI_CFOP.AsString = '1403') and
         (DMSpedFiscal.fdqryBlocoC_RegC590NFI_CFOP.AsString = '2403'))
      then
      begin
        if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ATIVIDADE.AsInteger = 1) then
        begin
          if (DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS_ST.AsCurrency > 0) then
          begin
            if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CONVERTER_CST.AsString = 'S') then
            begin
              if ((Copy(DMSpedFiscal.fdqryBlocoC_RegC590CST.AsString, 2, 2) = '10') or
                 (Copy(DMSpedFiscal.fdqryBlocoC_RegC590CST.AsString, 2, 2) = '60') or
                 (Copy(DMSpedFiscal.fdqryBlocoC_RegC590CST.AsString, 2, 2) = '70'))
              then
              begin
                vBCIcms       := vBCIcms + 0;
                vVlrIcms      := vVlrIcms + 0;
              end
              else
              begin
                vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoC_RegC590VLR_BC_ICMS.AsCurrency;
                vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS.AsCurrency;
              end;
            end
            else
            begin
              if (Copy(DMSpedFiscal.fdqryBlocoC_RegC590CST.AsString, 2, 2) = '60') then
              begin
                vBCIcms       := vBCIcms + 0;
                vVlrIcms      := vVlrIcms + 0;
              end
              else
              begin
                vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoC_RegC590VLR_BC_ICMS.AsCurrency;
                vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS.AsCurrency;
              end;
            end;

            vBCST         := vBCST + 0;
            vVlrST        := vVlrST + 0;
            vVlrSTFCP     := vVlrSTFCP + 0;
            vVlrOutras    := vVlrOutras + DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS_ST.AsCurrency;
            VL_BC_ICMS    := 0;
            ALIQ_ICMS     := 0;
            VL_ICMS       := 0;
            VL_BC_ICMS_ST := 0;
            VL_ICMS_ST    := 0;
          end
          else
          begin
            vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoC_RegC590VLR_BC_ICMS.AsCurrency;
            vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS.AsCurrency;
            vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC590VLR_BC_ICMS_ST.AsCurrency;;
            vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS_ST.AsCurrency;
            vVlrOutras    := vVlrOutras + DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS_ST.AsCurrency;
            VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC590VLR_BC_ICMS_ST.AsCurrency;
            VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS_ST.AsCurrency;
          end;
        end;
      end
      else
      begin
        if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ATIVIDADE.AsInteger = 1) then
        begin
          if (DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS_ST.AsCurrency > 0) then
          begin
            if ((Copy(DMSpedFiscal.fdqryBlocoC_RegC590CST.AsString, 2, 2) = '10') or
               (Copy(DMSpedFiscal.fdqryBlocoC_RegC590CST.AsString, 2, 2) = '60') or
               (Copy(DMSpedFiscal.fdqryBlocoC_RegC590CST.AsString, 2, 2) = '70'))
            then
            begin
              vBCIcms       := vBCIcms + 0;
              vVlrIcms      := vVlrIcms + 0;
            end
            else
            begin
              vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoC_RegC590VLR_BC_ICMS.AsCurrency;
              vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS.AsCurrency;
            end;
            vBCST         := vBCST + 0;
            vVlrST        := vVlrST + 0;
            vVlrSTFCP     := vVlrSTFCP + 0;
            vVlrOutras    := vVlrOutras + DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS_ST.AsCurrency;
            VL_BC_ICMS    := 0;
            ALIQ_ICMS     := 0;
            VL_ICMS       := 0;
            VL_BC_ICMS_ST := 0;
            VL_ICMS_ST    := 0;
          end
          else
          begin
            vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoC_RegC590VLR_BC_ICMS.AsCurrency;
            vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS.AsCurrency;
            vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC590VLR_BC_ICMS_ST.AsCurrency;
            vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS_ST.AsCurrency;
            vVlrOutras    := 0;
            VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC590VLR_BC_ICMS_ST.AsCurrency;
            VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS_ST.AsCurrency;
          end;
        end
        else
        begin
          vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoC_RegC590VLR_BC_ICMS.AsCurrency;
          vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS.AsCurrency;
          vBCST         := vBCST + DMSpedFiscal.fdqryBlocoC_RegC590VLR_BC_ICMS_ST.AsCurrency;
          vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS_ST.AsCurrency;
          vVlrOutras    := 0;
          VL_BC_ICMS_ST := DMSpedFiscal.fdqryBlocoC_RegC590VLR_BC_ICMS_ST.AsCurrency;
          VL_ICMS_ST    := DMSpedFiscal.fdqryBlocoC_RegC590VLR_ICMS_ST.AsCurrency;
        end;
      end;

      if (DMSpedFiscal.fdqryBlocoC_RegC590VLR_BC_ICMS.AsCurrency > 0) then
        VL_RED_BC     := (DMSpedFiscal.fdqryBlocoC_RegC590VLR_OP.AsCurrency - DMSpedFiscal.fdqryBlocoC_RegC590VLR_BC_ICMS.AsCurrency)
      else
        VL_RED_BC     := 0;

      COD_OBS       := '';

      // Somar Valores ICMS para informar Bloco E
      if (VL_ICMS > 0) then
        UClassSpedFiscal.SomarBlocoE_RegE110(DMSpedFiscal.fdqryBlocoC_RegC500NOP_TIPO.AsString , CFOP, VL_ICMS);

      // Somar Valores ICMSST para informar Bloco E
      if (VL_ICMS_ST > 0) then
        UClassSpedFiscal.SomarBlocoE_RegE210(CFOP, VL_ICMS_ST);

    end;
    DMSpedFiscal.fdqryBlocoC_RegC590.Next;
  end;
  DMSpedFiscal.fdqryBlocoC_RegC590.Close;
end;

{=================================================== FIM DO REGISTRO C500 ==============================================}
procedure AbrirQueryBlocoD_RegD100();
begin
  DMSpedFiscal.fdqryBlocoD_RegD100.Close;
  DMSpedFiscal.fdqryBlocoD_RegD100.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoD_RegD100.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBlocoD_RegD100.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedFiscal.fdqryBlocoD_RegD100.Open;
end;

procedure AbrirQueryBlocoD_RegD100_Emitido();
begin
  DMSpedFiscal.fdqryBlocod_RegD100_Emitido.Close;
  DMSpedFiscal.fdqryBlocod_RegD100_Emitido.ParamByName('cte_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocod_RegD100_Emitido.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBlocod_RegD100_Emitido.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedFiscal.fdqryBlocod_RegD100_Emitido.Open;
end;

procedure AbrirQueryBlocoD_RegD190(pNotaId: integer);
begin
  DMSpedFiscal.fdqryBlocoD_RegD190.Close;
  DMSpedFiscal.fdqryBlocoD_RegD190.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoD_RegD190.ParamByName('nfi_nota_fiscal').AsInteger := pNotaId;
  DMSpedFiscal.fdqryBlocoD_RegD190.Open;
end;

procedure AbrirQueryBlocoD_RegD190_Emitido(pCteId: integer);
begin
  DMSpedFiscal.fdqryBlocoD_RegD190_Emitido.Close;
  DMSpedFiscal.fdqryBlocoD_RegD190_Emitido.ParamByName('cte_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoD_RegD190_Emitido.ParamByName('cte_id').AsInteger := pCteId;
  DMSpedFiscal.fdqryBlocoD_RegD190_Emitido.Open;
end;

procedure AbrirQueryBlocoD_RegD500();
begin
  DMSpedFiscal.fdqryBlocoD_RegD500.Close;
  DMSpedFiscal.fdqryBlocoD_RegD500.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoD_RegD500.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBlocoD_RegD500.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedFiscal.fdqryBlocoD_RegD500.Open;
end;

procedure AbrirQueryBlocoD_RegD590(pNotaId: integer);
begin
  DMSpedFiscal.fdqryBlocoD_RegD590.Close;
  DMSpedFiscal.fdqryBlocoD_RegD590.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoD_RegD590.ParamByName('nfi_nota_fiscal').AsInteger := pNotaId;
  DMSpedFiscal.fdqryBlocoD_RegD590.Open;
end;

procedure BlocoD;
begin
  // BLOCO D: DOCUMENTOS FISCAIS II - SERVIÇOS (ICMS).
  // REGISTRO D001: ABERTURA DO BLOCO D
  UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro D001');
  UClassSpedFiscal.MontarRegistroD001(DMSpedFiscal.ACBrSPEDFiscal.Bloco_D);

  //  REGISTRO D100: NOTA FISCAL DE SERVIÇO DE TRANSPORTE (CÓDIGO 07) E
  //  CONHECIMENTOS DE TRANSPORTE RODOVIÁRIO DE CARGAS (CÓDIGO 08),
  //  CONHECIMENTOS DE TRANSPORTE DE CARGAS AVULSO (CÓDIGO 8B),
  //  AQUAVIÁRIO DE CARGAS (CÓDIGO 09), AÉREO (CÓDIGO 10), FERROVIÁRIO
  //  DE CARGAS (CÓDIGO 11) E MULTIMODAL DE CARGAS (CÓDIGO 26), NOTA
  //  FISCAL DE TRANSPORTE FERROVIÁRIO DE CARGA ( CÓDIGO 27) E
  //  CONHECIMENTO DE TRANSPORTE ELETRÔNICO – CT-e (CÓDIGO 57).
  if (DMSpedFiscal.fdqryBlocoD_RegD100.RecordCount > 0) then
    UClassSpedFiscal.MontarRegistroD100(DMSpedFiscal.ACBrSPEDFiscal.Bloco_D);

  if (DMSpedFiscal.fdqryBlocod_RegD100_Emitido.RecordCount > 0) then
    UClassSpedFiscal.MontarRegistroD100_Emitido(DMSpedFiscal.ACBrSPEDFiscal.Bloco_D);

  //  REGISTRO D500: NOTAS FISCAL DE SERVIÇO DE TELEFONE (22).
  if (DMSpedFiscal.fdqryBlocoD_RegD500.RecordCount > 0) then
    UClassSpedFiscal.MontarRegistroD500(DMSpedFiscal.ACBrSPEDFiscal.Bloco_D);
end;

procedure MontarRegistroD001(pBlocoD: TBloco_D);
begin
  // REGISTRO D100
  UClassSpedFiscal.AbrirQueryBlocoD_RegD100;
  // REGISTRO D100 Emitidos
  UClassSpedFiscal.AbrirQueryBlocoD_RegD100_Emitido;
  // REGISTRO D500: ABERTURA DO BLOCO D
  UClassSpedFiscal.AbrirQueryBlocoD_RegD500;
  with pBlocoD.RegistroD001New do
  begin
    // Se query estiver com ou sem registros
    if ((DMSpedFiscal.fdqryBlocoD_RegD100.RecordCount +
         DMSpedFiscal.fdqryBlocod_RegD100_Emitido.RecordCount +
         DMSpedFiscal.fdqryBlocoD_RegD500.RecordCount) > 0)
    then
      IND_MOV := imComDados
    else
      IND_MOV := imSemDados;
  end;
end;

procedure MontarRegistroD100(pBlocoD: TBloco_D);
begin
  //  REGISTRO D100: NOTA FISCAL DE SERVIÇO DE TRANSPORTE (CÓDIGO 07) E
  //  CONHECIMENTOS DE TRANSPORTE RODOVIÁRIO DE CARGAS (CÓDIGO 08),
  //  CONHECIMENTOS DE TRANSPORTE DE CARGAS AVULSO (CÓDIGO 8B),
  //  AQUAVIÁRIO DE CARGAS (CÓDIGO 09), AÉREO (CÓDIGO 10), FERROVIÁRIO
  //  DE CARGAS (CÓDIGO 11) E MULTIMODAL DE CARGAS (CÓDIGO 26), NOTA
  //  FISCAL DE TRANSPORTE FERROVIÁRIO DE CARGA ( CÓDIGO 27) E
  //  CONHECIMENTO DE TRANSPORTE ELETRÔNICO – CT-e (CÓDIGO 57).

  DMSpedFiscal.fdqryBlocoD_RegD100.First;
  while not(DMSpedFiscal.fdqryBlocoD_RegD100.Eof) do
  begin
    with pBlocoD.RegistroD100New do
    begin
      UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro D100');
      IND_EMIT := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoD_RegD100NOP_EMITIR_RECEBER.AsString = 'E', edEmissaoPropria, edTerceiros);;
      IND_OPER := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoD_RegD100NOP_TIPO.AsString = 'S', tpSaidaPrestacao, tpEntradaAquisicao);
      COD_MOD  := Trim(DMSpedFiscal.fdqryBlocoD_RegD100NF_MODELO.AsString) ;
      COD_SIT  := UClassSpedFiscal.ConvCodSituacao(DMSpedFiscal.fdqryBlocoD_RegD100NF_STATUS.AsString);;
      SER      := Trim(DMSpedFiscal.fdqryBlocoD_RegD100NF_SERIE.AsString);
      NUM_DOC  := Trim(DMSpedFiscal.fdqryBlocoD_RegD100NF_NUMERO.AsString);
      CHV_CTE  := Trim(DMSpedFiscal.fdqryBlocoD_RegD100NFE_CHAVE_ACESSO.AsString);
      COD_MUN_ORIG := Trim(DMSpedFiscal.fdqryBlocoD_RegD100COD_MUNICIPIO_ORIGEM.AsString);
      COD_MUN_DEST := Trim(TGlobal.GetInstance.CidCodigoMunicipio);

      if not (UClassSpedFiscal.ConvCodSituacao(DMSpedFiscal.fdqryBlocoD_RegD100NF_STATUS.AsString) in [sdCancelado, sdCanceladoExtemp, sdDoctoDenegado]) then
      begin
        COD_PART := Trim(DMSpedFiscal.fdqryBlocoD_RegD100NOP_DESTINATARIO_REMETENTE.AsString + DMSpedFiscal.fdqryBlocoD_RegD100DEST_CNPJ_CPF.AsString);
        // Se nota for Emitida DT_DOC = DT_EMISSAO se nota for nota Recebida, DT_EMISSAO = Data de Entrada e DATA_SAIDA = Data emissão pelo Fornecedor
        DT_DOC     := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoD_RegD100NOP_EMITIR_RECEBER.AsString = 'E', DMSpedFiscal.fdqryBlocoD_RegD100NF_DT_EMISSAO.AsDateTime, DMSpedFiscal.fdqryBlocoD_RegD100NF_DATA_SAIDA.AsDateTime);
        DT_A_P     := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoD_RegD100NOP_EMITIR_RECEBER.AsString = 'E', DMSpedFiscal.fdqryBlocoD_RegD100NF_DATA_SAIDA.AsDateTime, DMSpedFiscal.fdqryBlocoD_RegD100NF_DT_EMISSAO.AsDateTime);
        TP_CT_e    := '0'; // Normal
        VL_DOC     := DMSpedFiscal.fdqryBlocoD_RegD100NF_VALOR_TOTAL.AsCurrency;
        VL_DESC    := DMSpedFiscal.fdqryBlocoD_RegD100NF_VALOR_DESCONTO.AsCurrency;
        IND_FRT    := TACBrTipoFrete(DMSpedFiscal.fdqryBlocoD_RegD100NF_TIPO_FRETE.AsInteger);
        VL_DOC     := DMSpedFiscal.fdqryBlocoD_RegD100NF_VALOR_TOTAL.AsCurrency;
        VL_BC_ICMS := DMSpedFiscal.fdqryBlocoD_RegD100NF_VALOR_BC_ICMS.AsCurrency;
        VL_ICMS    := DMSpedFiscal.fdqryBlocoD_RegD100NF_VALOR_ICMS.AsCurrency;;
      end;
      // REGISTRO D190: REGISTRO ANALÍTICO DO DOCUMENTO (CÓDIGO 57).
      UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro D190');
      UClassSpedFiscal.MontarRegistroD190(pBlocoD);
    end;
    DMSpedFiscal.fdqryBlocoD_RegD100.Next;
  end;
  DMSpedFiscal.fdqryBlocoD_RegD100.Close;
end;

procedure MontarRegistroD100_Emitido(pBlocoD: TBloco_D);
begin
  //  REGISTRO D100: NOTA FISCAL DE SERVIÇO DE TRANSPORTE (CÓDIGO 07) E
  //  CONHECIMENTOS DE TRANSPORTE RODOVIÁRIO DE CARGAS (CÓDIGO 08),
  //  CONHECIMENTOS DE TRANSPORTE DE CARGAS AVULSO (CÓDIGO 8B),
  //  AQUAVIÁRIO DE CARGAS (CÓDIGO 09), AÉREO (CÓDIGO 10), FERROVIÁRIO
  //  DE CARGAS (CÓDIGO 11) E MULTIMODAL DE CARGAS (CÓDIGO 26), NOTA
  //  FISCAL DE TRANSPORTE FERROVIÁRIO DE CARGA ( CÓDIGO 27) E
  //  CONHECIMENTO DE TRANSPORTE ELETRÔNICO – CT-e (CÓDIGO 57).

  DMSpedFiscal.fdqryBlocod_RegD100_Emitido.First;
  while not(DMSpedFiscal.fdqryBlocod_RegD100_Emitido.Eof) do
  begin
    with pBlocoD.RegistroD100New do
    begin
      UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro D100 Emitidos');
      COD_SIT  := UClassSpedFiscal.ConvCodSituacao(DMSpedFiscal.fdqryBlocod_RegD100_EmitidoCTE_STATUS.AsString);;
      COD_MOD  := Trim(DMSpedFiscal.fdqryBlocod_RegD100_EmitidoCTE_MODELO.AsString) ;
      SER      := Trim(DMSpedFiscal.fdqryBlocod_RegD100_EmitidoCTE_SERIE.AsString);
      NUM_DOC  := Trim(DMSpedFiscal.fdqryBlocod_RegD100_EmitidoCTE_NUMERO.AsString);
      CHV_CTE  := Trim(DMSpedFiscal.fdqryBlocod_RegD100_EmitidoCTE_CHAVE_ACESSO.AsString);
      IND_EMIT := edEmissaoPropria;
      IND_FRT    := TACBrTipoFrete(6);

      if not (UClassSpedFiscal.ConvCodSituacao(DMSpedFiscal.fdqryBlocod_RegD100_EmitidoCTE_STATUS.AsString) in [sdCancelado, sdCanceladoExtemp, sdDoctoDenegado]) then
      begin
        IND_FRT    := TACBrTipoFrete(DMSpedFiscal.fdqryBlocod_RegD100_EmitidoCTE_TIPO.AsInteger);
        IND_OPER := tpSaidaPrestacao;
        COD_PART := Trim('T' + DMSpedFiscal.fdqryBlocod_RegD100_EmitidoCLI_CNPJ_CPF.AsString);
        // Se nota for Emitida DT_DOC = DT_EMISSAO se nota for nota Recebida, DT_EMISSAO = Data de Entrada e DATA_SAIDA = Data emissão pelo Fornecedor
        DT_DOC     := DMSpedFiscal.fdqryBlocod_RegD100_EmitidoCTE_DT_EMISSAO.AsDateTime;
        DT_A_P     := DMSpedFiscal.fdqryBlocod_RegD100_EmitidoCTE_DT_EMISSAO.AsDateTime;
        TP_CT_e    := '0'; // Normal
        VL_DOC     := DMSpedFiscal.fdqryBlocod_RegD100_EmitidoCTE_VALOR_TOTAL.AsCurrency;
        VL_DESC    := 0;
        VL_DOC     := DMSpedFiscal.fdqryBlocoD_RegD100NF_VALOR_TOTAL.AsCurrency;
        VL_BC_ICMS := DMSpedFiscal.fdqryBlocoD_RegD100NF_VALOR_BC_ICMS.AsCurrency;
        VL_ICMS    := DMSpedFiscal.fdqryBlocoD_RegD100NF_VALOR_ICMS.AsCurrency;
        COD_MUN_ORIG := Trim(DMSpedFiscal.fdqryBlocod_RegD100_EmitidoCID_CODIGO_ORIGEM.AsString);
        COD_MUN_DEST := Trim(DMSpedFiscal.fdqryBlocod_RegD100_EmitidoCID_CODIGO_ORIGEM.AsString);

        // REGISTRO D190: REGISTRO ANALÍTICO DO DOCUMENTO (CÓDIGO 57).
        UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro D190');
        UClassSpedFiscal.MontarRegistroD190_Emitido(pBlocoD);
      end;
    end;
    DMSpedFiscal.fdqryBlocoD_RegD100_Emitido.Next;
  end;
  DMSpedFiscal.fdqryBlocoD_RegD100_Emitido.Close;
end;

procedure MontarRegistroD190(pBlocoD: TBloco_D);
begin
  //  REGISTRO D190: REGISTRO ANALÍTICO DOS DOCUMENTOS (CÓDIGO 57).
  //  Utilizar a Query do registro D190 pois é igual, muda só o parametro passado.
  UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro D190');
  UClassSpedFiscal.AbrirQueryBlocoD_RegD190(DMSpedFiscal.fdqryBlocoD_RegD100NF_ID.AsInteger);
  DMSpedFiscal.fdqryBlocoD_RegD190.First;
  while not(DMSpedFiscal.fdqryBlocoD_RegD190.Eof) do
  begin
    with pBlocoD.RegistroD190New do
    begin
      CST_ICMS   := DMSpedFiscal.fdqryBlocoD_RegD190CST.AsString;
      CFOP       := DMSpedFiscal.fdqryBlocoD_RegD190NFI_CFOP.AsString;
      ALIQ_ICMS  := DMSpedFiscal.fdqryBlocoD_RegD190NFI_ICMS_ALIQ.AsCurrency;
      VL_OPR     := DMSpedFiscal.fdqryBlocoD_RegD190VLR_OP.AsCurrency;
      VL_BC_ICMS := DMSpedFiscal.fdqryBlocoD_RegD190VLR_BC_ICMS.AsCurrency;
      VL_ICMS    := DMSpedFiscal.fdqryBlocoD_RegD190VLR_ICMS.AsCurrency;
      VL_RED_BC  := 0.00;
      COD_OBS    := '';

      // Somar Valores ICMS para informar Bloco E
      if (VL_ICMS > 0) then
        UClassSpedFiscal.SomarBlocoE_RegE110(DMSpedFiscal.fdqryBlocoD_RegD100NOP_TIPO.AsString, CFOP, VL_ICMS);
    end;
    DMSpedFiscal.fdqryBlocoD_RegD190.Next;
  end;
  DMSpedFiscal.fdqryBlocoD_RegD190.Close;
end;

procedure MontarRegistroD190_Emitido(pBlocoD: TBloco_D);
begin
  //  REGISTRO D190: REGISTRO ANALÍTICO DOS DOCUMENTOS (CÓDIGO 57).
  //  Utilizar a Query do registro D190 pois é igual, muda só o parametro passado.
  UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro D190');
  UClassSpedFiscal.AbrirQueryBlocoD_RegD190_Emitido(DMSpedFiscal.fdqryBlocod_RegD100_EmitidoCTE_ID.AsInteger);
  DMSpedFiscal.fdqryBlocoD_RegD190_Emitido.First;
  while not(DMSpedFiscal.fdqryBlocoD_RegD190_Emitido.Eof) do
  begin
    with pBlocoD.RegistroD190New do
    begin
      CST_ICMS   := '0' + DMSpedFiscal.fdqryBlocoD_RegD190_EmitidoCTE_ICMS_CST.AsString;
      CFOP       := DMSpedFiscal.fdqryBlocoD_RegD190_EmitidoCTE_CFOP.AsString;
      ALIQ_ICMS  := DMSpedFiscal.fdqryBlocoD_RegD190_EmitidoCTE_ICMS_ALIQ.AsCurrency;
      VL_OPR     := DMSpedFiscal.fdqryBlocoD_RegD190_EmitidoVLR_OP.AsCurrency;

      if ((DMSpedFiscal.fdqryBlocoD_RegD190_EmitidoCTE_ICMS_CST.AsString = '30') or
          (DMSpedFiscal.fdqryBlocoD_RegD190_EmitidoCTE_ICMS_CST.AsString = '40') or
          (DMSpedFiscal.fdqryBlocoD_RegD190_EmitidoCTE_ICMS_CST.AsString = '41') or
          (DMSpedFiscal.fdqryBlocoD_RegD190_EmitidoCTE_ICMS_CST.AsString = '50') or
          (DMSpedFiscal.fdqryBlocoD_RegD190_EmitidoCTE_ICMS_CST.AsString = '60'))
      then
        VL_BC_ICMS := 0.00
      else
        VL_BC_ICMS := DMSpedFiscal.fdqryBlocoD_RegD190_EmitidoVLR_BC_ICMS.AsCurrency;

      VL_ICMS    := DMSpedFiscal.fdqryBlocoD_RegD190_EmitidoVLR_ICMS.AsCurrency;
      VL_RED_BC  := 0.00;
      COD_OBS    := '';

      // Somar Valores ICMS para informar Bloco E
      if (VL_ICMS > 0) then
        UClassSpedFiscal.SomarBlocoE_RegE110('S', CFOP, VL_ICMS);
    end;
    DMSpedFiscal.fdqryBlocoD_RegD190_Emitido.Next;
  end;
  DMSpedFiscal.fdqryBlocoD_RegD190_Emitido.Close;
end;

procedure MontarRegistroD500(pBlocoD: TBloco_D);
begin
  //Este registro deve ser gerado para cada documento fiscal código 22, conforme item 4.1.1 do Ato
  //COTEPE/ICMS nº 09, de 18 de abril de 2008, registrando a entrada ou saída de produtos ou outras situações que envolvam
  //a emissão dos documentos fiscais mencionados

  DMSpedFiscal.fdqryBlocoD_RegD500.First;
  while not(DMSpedFiscal.fdqryBlocoD_RegD500.Eof) do
  begin
    with pBlocoD.RegistroD500New do
    begin
      UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro D500');
      vVlrOutras := 0;
      vBCIcms    := 0;
      vBCST      := 0;
      vVlrIcms   := 0;
      vVlrST     := 0;

      IND_EMIT := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoD_RegD500NOP_EMITIR_RECEBER.AsString = 'E', edEmissaoPropria, edTerceiros);
      IND_OPER := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoD_RegD500NOP_TIPO.AsString = 'S', tpSaidaPrestacao, tpEntradaAquisicao);
      COD_MOD  := DMSpedFiscal.fdqryBlocoD_RegD500NF_MODELO.AsString;
      COD_SIT  := UClassSpedFiscal.ConvCodSituacao(DMSpedFiscal.fdqryBlocoD_RegD500NF_STATUS.AsString);
      SER      := Trim(DMSpedFiscal.fdqryBlocoD_RegD500NF_SERIE.AsString);
      NUM_DOC  := Trim(DMSpedFiscal.fdqryBlocoD_RegD500NF_NUMERO.AsString);
      TP_ASSINANTE  := UClassSpedFiscal.ConvTipoAssinante(1);

      if not (UClassSpedFiscal.ConvCodSituacao(DMSpedFiscal.fdqryBlocoD_RegD500NF_STATUS.AsString) in [sdCancelado, sdCanceladoExtemp, sdDoctoDenegado]) then
      begin
        COD_PART   := Trim(DMSpedFiscal.fdqryBlocoD_RegD500NOP_DESTINATARIO_REMETENTE.AsString + DMSpedFiscal.fdqryBlocoD_RegD500DEST_CNPJ_CPF.AsString);
        DT_DOC     := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoD_RegD500NOP_EMITIR_RECEBER.AsString = 'E', DMSpedFiscal.fdqryBlocoD_RegD500NF_DT_EMISSAO.AsDateTime, DMSpedFiscal.fdqryBlocoD_RegD500NF_DATA_SAIDA.AsDateTime);
        DT_A_P     := TGlobal.GetInstance.iif(DMSpedFiscal.fdqryBlocoD_RegD500NOP_EMITIR_RECEBER.AsString = 'E', DMSpedFiscal.fdqryBlocoD_RegD500NF_DATA_SAIDA.AsDateTime, DMSpedFiscal.fdqryBlocoD_RegD500NF_DT_EMISSAO.AsDateTime);
        VL_DOC     := DMSpedFiscal.fdqryBlocoD_RegD500NF_VALOR_TOTAL.AsCurrency;
        VL_DESC    := DMSpedFiscal.fdqryBlocoD_RegD500NF_VALOR_DESCONTO.AsCurrency;
        VL_BC_ICMS := DMSpedFiscal.fdqryBlocoD_RegD500NF_VALOR_BC_ICMS.AsCurrency;
        VL_ICMS    := DMSpedFiscal.fdqryBlocoD_RegD500NF_VALOR_ICMS.AsCurrency;
        VL_PIS     := DMSpedFiscal.fdqryBlocoD_RegD500NF_VALOR_PIS.AsCurrency;   // Verificar
        VL_COFINS  := DMSpedFiscal.fdqryBlocoD_RegD500NF_VALOR_COFINS.AsCurrency;   // Verificar

        // REGISTRO D590: REGISTRO ANALÍTICO DO DOCUMENTO (CÓDIGO 22).
        UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro D590');
        UClassSpedFiscal.MontarRegistroD590(pBlocoD);
        VL_BC_ICMS     := vBCIcms;
        VL_ICMS        := vVlrIcms;
      end;
    end;
    DMSpedFiscal.fdqryBlocoD_RegD500.Next;
  end;
  DMSpedFiscal.fdqryBlocoD_RegD500.Close;
end;

procedure MontarRegistroD590(pBlocoD: TBloco_D);
begin
  //  REGISTRO C590: REGISTRO ANALÍTICO DO DOCUMENTO (CÓDIGO 22).
  //  Este registro tem por objetivo representar a escrituração dos documentos fiscais totalizados por CST, CFOP e Alíquota de ICMS.
  UClassSpedFiscal.AbrirQueryBlocoD_RegD590(DMSpedFiscal.fdqryBlocoD_RegD500NF_ID.AsInteger);
  DMSpedFiscal.fdqryBlocoD_RegD590.First;
  while not(DMSpedFiscal.fdqryBlocoD_RegD590.Eof) do
  begin
    with pBlocoD.RegistroD590New do
    begin
      vBCIcms       := vBCIcms + DMSpedFiscal.fdqryBlocoD_RegD590VLR_BC_ICMS.AsCurrency;
      vVlrIcms      := vVlrIcms + DMSpedFiscal.fdqryBlocoD_RegD590VLR_ICMS.AsCurrency;
      vBCST         := vBCST + DMSpedFiscal.fdqryBlocoD_RegD590VLR_BC_ICMS_ST.AsCurrency;
      vVlrST        := vVlrST + DMSpedFiscal.fdqryBlocoD_RegD590VLR_ICMS_ST.AsCurrency;
      vVlrOutras    := 0;

      CST_ICMS   := DMSpedFiscal.fdqryBlocoD_RegD590CST.AsString;
      CFOP       := DMSpedFiscal.fdqryBlocoD_RegD590NFI_CFOP.AsString;
      ALIQ_ICMS  := DMSpedFiscal.fdqryBlocoD_RegD590NFI_ICMS_ALIQ.AsCurrency;
      VL_OPR     := DMSpedFiscal.fdqryBlocoD_RegD590VLR_OP.AsCurrency;
      VL_BC_ICMS := DMSpedFiscal.fdqryBlocoD_RegD590VLR_BC_ICMS.AsCurrency;
      VL_ICMS    := DMSpedFiscal.fdqryBlocoD_RegD590VLR_ICMS.AsCurrency;
      VL_RED_BC  := 0.00;
      COD_OBS    := '';

      // Somar Valores ICMS para informar Bloco E
      if (VL_ICMS > 0) then
        UClassSpedFiscal.SomarBlocoE_RegE110(DMSpedFiscal.fdqryBlocoD_RegD500NOP_TIPO.AsString , CFOP, VL_ICMS);

    end;
    DMSpedFiscal.fdqryBlocoD_RegD590.Next;
  end;
  DMSpedFiscal.fdqryBlocoD_RegD590.Close;
end;

procedure LocalizarUFBlogoE_RegE210(pUF: string);
begin
  // Alimentar BlocoE Registro E210

  // Localizar registro pela UF se não existir incluir
  if not(DMSpedFiscal.fdmtbBlocoE_RegE210.Locate('UF', pUF, [])) then
  begin
    DMSpedFiscal.fdmtbBlocoE_RegE210.Insert;
    DMSpedFiscal.fdmtbBlocoE_RegE210UF.AsString := pUF;
    DMSpedFiscal.fdmtbBlocoE_RegE210.Post;
  end;
end;

procedure SomarBlocoE_RegE210(pCFOP: string; pValorICMSST: Currency);
begin
  //                Campo: VL_DEVOL_ST
  //                Campo 04 - Validação: o valor informado deve corresponder à soma do campo VL_ICMS_ST do registro C190, quando o
  //                valor do campo CFOP for igual a 1410, 1411, 1414, 1415, 1660, 1661, 1662, 2410, 2411, 2414, 2415, 2660, 2661 ou 2662
  //                e para documentos com data (campo DT_E_S ou DT_DOC do registro C100) compreendida no período de apuração do
  //                registro E200. Só será considerada a data do campo DT_DOC, quando o campo DT_E_S estiver em branco.

  //                Campo: VL_RESSARC_ST
  //                Campo 05 – Preenchimento: só deve ser informado valor neste campo se o ressarcimento tiver origem em documento
  //                fiscal.
  //                Validação: o valor informado deve corresponder à soma do campo VL_ICMS_ST do registro C190, quando o valor do
  //                campo CFOP for igual a 1603 ou 2603 e para documentos com data, campo DT_E_S ou campo DT_DOC do registro
  //                C100, compreendida no período de apuração do registro E200. Só será considerada a data do campo DT_DOC, quando o
  //                campo DT_E_S estiver em branco.

  //                Campo: VL_OUT_CRED_ST
  //                Campo 06 -Validação: o valor informado deve corresponder ao somatório do campo VL_AJ_APUR dos registros E220
  //                quando o terceiro caractere for igual a ‘1’ e o quarto caractere do campo COD_AJ_APUR for igual a ‘2’ ou ‘3’ mais a
  //                soma do campo VL_ICMS_ST do registro C190 (demais CFOPs), quando o primeiro caractere do campo CFOP for ‘1’ ou
  //                ‘2’, exceto se o valor do campo CFOP for 1410, 1411, 1414, 1415, 1660, 1661, 1662, 2410, 2411, 2414, 2415, 2660, 2661
  //                ou 2662. Para documentos com data (campo DT_E_S ou DT_DOC do Registro C100) compreendida no período de
  //                apuração do Registro E200. Só será considerada a data do Campo DT_DOC, quando o Campo DT_E_S estiver em
  //                branco.

  //                Campo 08 – Validação: o valor informado deve corresponder ao somatório do campo VL_ICMS_ST de todos os registros
  //                C190, C590, C690, C791, D590 e D690, por UF, se o primeiro caractere do campo CFOP for igual a 5 ou 6, considerando
  //                o período, por UF. Para o registro C791, o CFOP a ser considerado é o do registro “pai” C790. Nesta soma, devem constar
  //                apenas os documentos fiscais compreendidos no período informado no registro E200, utilizando-se, para tanto, os campos
  //                DT_DOC (C600, D600) ou DT_E_S (C100, C500, D500) ou DT_DOC_FIN (C700, D695).
  //                Quando a data do campo DT_E_S não for informada, será utilizada a data do campo DT_DOC.

  UClassSpedFiscal.LocalizarUFBlogoE_RegE210(DMSpedFiscal.fdqryBlocoC_RegC100DEST_UF.AsString);

  if not(DMSpedFiscal.fdmtbBlocoE_RegE210.State in [dsInsert, dsEdit]) then
    DMSpedFiscal.fdmtbBlocoE_RegE210.Edit;

  // Campo 04
  if (UClassSpedFiscal.VerificarSeDevolucao(pCFOP,
                                           DMSpedFiscal.fdqryBlocoC_RegC100NF_FINALIDADE.AsInteger) = True)
  then
    DMSpedFiscal.fdmtbBlocoE_RegE210VL_DEVOL_ST.AsCurrency := DMSpedFiscal.fdmtbBlocoE_RegE210VL_DEVOL_ST.AsCurrency + pValorICMSST;

  //Campo 05
  if (pCFOP = '1603') or (pCFOP = '2603') then
    DMSpedFiscal.fdmtbBlocoE_RegE210VL_RESSARC_ST.AsCurrency := DMSpedFiscal.fdmtbBlocoE_RegE210VL_RESSARC_ST.AsCurrency + pValorICMSST;

  // Campo 06
  if (StrToInt(Copy(pCFOP, 01, 01)) in [1, 2]) then
    DMSpedFiscal.fdmtbBlocoE_RegE210VL_OUT_CRED_ST.AsCurrency := DMSpedFiscal.fdmtbBlocoE_RegE210VL_OUT_CRED_ST.AsCurrency + pValorICMSST;

  // Campo 08
  if (StrToInt(Copy(pCFOP, 01, 01)) in [5, 6]) then
    DMSpedFiscal.fdmtbBlocoE_RegE210VL_RETENÇAO_ST.AsCurrency := DMSpedFiscal.fdmtbBlocoE_RegE210VL_RETENÇAO_ST.AsCurrency + pValorICMSST;

  DMSpedFiscal.fdmtbBlocoE_RegE210.Post;
end;

procedure SomarBlocoE_RegE110(pEntradaSaida, pCFOP: string; pValorICMS: Currency);
begin
  if ((pEntradaSaida = 'S') and (pCFOP <> '5605')) or (pCFOP = '1605') then
    vTotalDebICMS := vTotalDebICMS + pValorICMS
  else
  // Campo 6
  if ((pEntradaSaida = 'E') and (pCFOP <> '1605')) or (pCFOP = '5605') then
    vTotalCredICMS := vTotalCredICMS + pValorICMS;
end;

procedure BlocoE;
begin
  // REGISTRO E001: ABERTURA DO BLOCO E
  UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro E001');
  UClassSpedFiscal.MontarRegistroE001(DMSpedFiscal.ACBrSPEDFiscal.Bloco_E);

  // REGISTRO E100: PERÍODO DA APURAÇÃO DO ICMS.
  UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro E100');
  UClassSpedFiscal.MontarRegistroE100(DMSpedFiscal.ACBrSPEDFiscal.Bloco_E);

  // REGISTRO E200: PERÍODO DA APURAÇÃO DO ICMS - SUBSTITUIÇÃO TRIBUTÁRIA
  UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro E200');
  UClassSpedFiscal.MontarRegistroE200(DMSpedFiscal.ACBrSPEDFiscal.Bloco_E);

  if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ATIVIDADE.AsInteger = 0) then
  begin
    // REGISTRO E500: PERÍODO DE APURAÇÃO DO IPI
    UClassSpedFiscal.MostrarProcessoBloco('Gerando Registro E500');
    UClassSpedFiscal.MontarRegistroE510(DMSpedFiscal.ACBrSPEDFiscal.Bloco_E);
  end;
end;

procedure AbrirQueryBlocoE_RegE510();
begin
  DMSpedFiscal.fdqryBlocoE_RegE510.Close;
  DMSpedFiscal.fdqryBlocoE_RegE510.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoE_RegE510.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBlocoE_RegE510.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedFiscal.fdqryBlocoE_RegE510.Open;
end;

procedure MontarRegistroE001(pBlocoE: TBloco_E);
begin
  // REGISTRO E001: ABERTURA DO BLOCO E
  with pBlocoE.RegistroE001New do
  begin
    IND_MOV := imComDados;
  end;
end;

procedure MontarRegistroE100(pBlocoE: TBloco_E);
begin
  // REGISTRO E100: PERÍODO DA APURAÇÃO DO ICMS.
  with pBlocoE.RegistroE100New do
  begin
    DT_INI := vDtInicial;
    DT_FIN := vDtFinal;

    // REGISTRO E110: APURAÇÃO DO ICMS – OPERAÇÕES PRÓPRIAS.
    UClassSpedFiscal.MontarRegistroE110(pBlocoE);

    if ((DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_ALIQUOTA_APURACAO.AsCurrency > 0) and (vTotalDebICMS > 0)) then
    begin
      //Registro E111 da EFD-ICMS/IPI - Ajuste / benefício / incentivo da Apuração do ICMS
      UClassSpedFiscal.MontarRegistroE111(pBlocoE);
    end;
  end;
end;

procedure MontarRegistroE110(pBlocoE: TBloco_E);
begin
  with pBlocoE.RegistroE110New do
  begin
    VL_TOT_DEBITOS     := vTotalDebICMS;  // 1 - Valor total dos débitos por "Saídas e prestações com débito do imposto"
    VL_AJ_DEBITOS      := 0;              // 2 - Valor total dos ajustes a débito decorrentes do documento fiscal.
    VL_TOT_AJ_DEBITOS  := 0;              // 3 - Valor total de "Ajustes a débito"
    VL_ESTORNOS_CRED   := 0;              // 4 - Valor total de Ajustes “Estornos de créditos”

    if not(DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_ALIQUOTA_APURACAO.AsCurrency > 0) then
      VL_TOT_CREDITOS    := vTotalCredICMS; // 5 - Valor total dos créditos por "Entradas e aquisições com crédito do imposto"

    VL_AJ_CREDITOS     := 0;              // 6 - Valor total dos ajustes a crédito decorrentes do documento fiscal.
    VL_TOT_AJ_CREDITOS := 0;              // 7 - Valor total de "Ajustes a crédito"

    if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_ALIQUOTA_APURACAO.AsCurrency > 0) then
      VL_ESTORNOS_DEB := vTotalDebICMS  // 8 - Valor total de Ajustes “Estornos de Débitos”
    else
      VL_ESTORNOS_DEB := 0;

    VL_SLD_CREDOR_ANT  := 0;              // 9 - Valor total de "Saldo credor do período anterior"

    // 10 - Valor do saldo devedor apurado
    if (vTotalCredICMS < vTotalDebICMS) then
    begin
      if not(DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_ALIQUOTA_APURACAO.AsCurrency > 0) then
        VL_SLD_APURADO   := (vTotalDebICMS - vTotalCredICMS);
    end
    else
      VL_SLD_APURADO   := 0;

    VL_TOT_DED         := 0;              // 11 - Valor total de "Deduções"

    // 12 - Valor total de "ICMS a recolher (10-11)
    if (vTotalCredICMS < vTotalDebICMS) then
    begin
      if not(DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_ALIQUOTA_APURACAO.AsCurrency > 0) then
        VL_ICMS_RECOLHER := Abs(vTotalCredICMS - vTotalDebICMS);
    end
    else
      VL_ICMS_RECOLHER := 0;

    // 13 - Valor total de "Saldo credor a transportar para o período seguinte”
    if (vTotalCredICMS > vTotalDebICMS) then
    begin
      if not(DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_ALIQUOTA_APURACAO.AsCurrency > 0) then
        VL_SLD_CREDOR_TRANSPORTAR := Abs(vTotalCredICMS - vTotalDebICMS);
    end
    else
      VL_SLD_CREDOR_TRANSPORTAR := 0;

    DEB_ESP := 0;                        // 14 - Valores recolhidos ou a recolher, extra-apuração.

    //REGISTRO E116: OBRIGAÇÕES DO ICMS RECOLHIDO OU A RECOLHER – OPERAÇÕES PRÓPRIAS.
      UClassSpedFiscal.MontarRegistroE116(pBlocoE);
  end;
end;

procedure MontarRegistroE111(pBlocoE: TBloco_E);
begin
  with pBlocoE.RegistroE111New do
  begin
    COD_AJ_APUR := DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CODIGO_AJUSTE_E111.AsString;
    VL_AJ_APUR := vTotalDebICMS;
  end;
end;

procedure MontarRegistroE116(pBlocoE: TBloco_E);
begin
  with pBlocoE.RegistroE116New do
  begin
    COD_OR := DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CODIGO_ICMS_E116.AsString;

    if not(DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_ALIQUOTA_APURACAO.AsCurrency > 0) then
      VL_OR := TGlobal.GetInstance.iif(((vTotalDebICMS - vTotalCredICMS) < 0), 0, (vTotalDebICMS - vTotalCredICMS));

    if (vMes < 12) then
      DT_VCTO := StrToDate( DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_VENCIMENTO_APURACAO.AsString + '/' + FormatFloat('00', vMes + 1) +'/'+ FormatFloat('0000', vAno))
    else
    if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_VENCIMENTO_APURACAO.AsInteger > 0) then
      DT_VCTO := StrToDate(DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_VENCIMENTO_APURACAO.AsString + '/01/'+ FormatFloat('0000', vAno + 1))
    else
      DT_VCTO := StrToDate('01/01/'+ FormatFloat('0000', vAno + 1));

    COD_REC := DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CODIGO_RECEITA_E116.AsString;
    IND_PROC := opNenhum;
    MES_REF := FormatFloat('00', vMes) + FormatFloat('0000', vAno);;
  end;
end;

procedure MontarRegistroE200(pBlocoE: TBloco_E);
begin
  //  REGISTRO E200: PERÍODO DA APURAÇÃO DO ICMS - SUBSTITUIÇÃO TRIBUTÁRIA
  DMSpedFiscal.fdmtbBlocoE_RegE210.Open;
  DMSpedFiscal.fdmtbBlocoE_RegE210.First;
  while not(DMSpedFiscal.fdmtbBlocoE_RegE210.Eof) do
  begin
    with pBlocoE.RegistroE200New do
    begin
      DT_INI := vDtInicial;
      DT_FIN := vDtFinal;
      UF     := DMSpedFiscal.fdmtbBlocoE_RegE210UF.AsString;
      // REGISTRO E210: APURAÇÃO DO ICMS – SUBSTITUIÇÃO TRIBUTÁRIA
      UClassSpedFiscal.MontarRegistroE210(DMSpedFiscal.ACBrSPEDFiscal.Bloco_E);
    end;
    DMSpedFiscal.fdmtbBlocoE_RegE210.Next;
  end;
end;

procedure MontarRegistroE210(pBlocoE: TBloco_E);
var
  vVL_SLD_DEV_ANT_ST: Currency;
begin
  // REGISTRO E210: APURAÇÃO DO ICMS – SUBSTITUIÇÃO TRIBUTÁRIA

  // Campo 11 - Validação: o valor informado deve ser preenchido com base na expressão: soma do total de retenção por ST,
  // campo VL_RETENCAO_ST, com total de outros débitos por ST, campo VL_OUT_DEB_ST, com total de ajustes de
  // débito por ST, campo VL_AJ_DEBITOS_ST, menos a soma do saldo credor do período anterior por ST, campo
  // VL_SLD_CRED_ANT_ST, com total de devolução por ST, campo VL_DEVOL_ST, com total de ressarcimento por ST,
  // campo VL_RESSARC_ST, com o total de outros créditos por ST, campo VL_OUT_CRED_ST, com o total de ajustes de
  // crédito por ST, campo VL_AJ_CREDITOS_ST. Se o valor da expressão for maior ou igual a “0” (zero), então este valor
  // deve ser informado neste campo e o campo VL_SLD_CRED_ST_TRANSPORTAR deve ser igual a “0” (zero). Se o valor
  // da expressão for menor que “0” (zero), então este campo deve ser preenchido com “0” (zero) e o valor absoluto da
  // expressão deve ser informado no campo VL_SLD_CRED_ST_TRANSPORTAR.
  with pBlocoE.RegistroE210New do
  begin
    IND_MOV_ST := mstComOperacaoST;
    VL_SLD_CRED_ANT_ST := 0;
    VL_DEVOL_ST        := DMSpedFiscal.fdmtbBlocoE_RegE210VL_DEVOL_ST.AsCurrency;
    VL_RESSARC_ST      := DMSpedFiscal.fdmtbBlocoE_RegE210VL_RESSARC_ST.AsCurrency;
    VL_OUT_CRED_ST     := DMSpedFiscal.fdmtbBlocoE_RegE210VL_OUT_CRED_ST.AsCurrency;
    VL_AJ_CREDITOS_ST  := DMSpedFiscal.fdmtbBlocoE_RegE210VL_AJ_CREDITOS_ST.AsCurrency;
    VL_RETENCAO_ST     := DMSpedFiscal.fdmtbBlocoE_RegE210VL_RETENÇAO_ST.AsCurrency;
    VL_OUT_DEB_ST      := DMSpedFiscal.fdmtbBlocoE_RegE210VL_OUT_DEB_ST.AsCurrency;
    VL_AJ_DEBITOS_ST   := 0;
    // Somar Campo 11
    vVL_SLD_DEV_ANT_ST := ((VL_RETENCAO_ST + VL_OUT_DEB_ST + VL_AJ_DEBITOS_ST) -
                           (VL_SLD_CRED_ANT_ST + VL_DEVOL_ST + VL_RESSARC_ST + VL_OUT_CRED_ST + VL_AJ_CREDITOS_ST));
    VL_SLD_DEV_ANT_ST  := TGlobal.GetInstance.iif(vVL_SLD_DEV_ANT_ST > 0, vVL_SLD_DEV_ANT_ST, 0);
    VL_DEDUCOES_ST     := DMSpedFiscal.fdmtbBlocoE_RegE210VL_DEDUCOES_ST.AsCurrency;
    VL_ICMS_RECOL_ST   := DMSpedFiscal.fdmtbBlocoE_RegE210VL_RETENÇAO_ST.AsCurrency; //DMSpedFiscal.fdmtbBlocoE_RegE210VL_ICMS_RECOL_ST.AsCurrency;
    // Se campo 11 mor negativo informa o valor absoluto aqui;
    VL_SLD_CRED_ST_TRANSPORTAR := TGlobal.GetInstance.iif(vVL_SLD_DEV_ANT_ST < 0, Abs(vVL_SLD_DEV_ANT_ST), 0);
    DEB_ESP_ST         := 0;
  end;
end;

procedure MontarRegistroE510(pBlocoE: TBloco_E);
var
  vVlrCredIPI: Currency;
begin

  // REGISTRO E500: PERÍODO DE APURAÇÃO DO IPI
  with pBlocoE.RegistroE500New do
  begin
    IND_APUR := iaMensal;
    DT_INI   := vDtInicial;
    DT_FIN   := vDtFinal;
  end;

  //REGISTRO E510: CONSOLIDAÇÃO DOS VALORES DO IPI
  //Abrir query
  UClassSpedFiscal.AbrirQueryBlocoE_RegE510;
  vVlrCredIPI := 0;

  DMSpedFiscal.fdqryBlocoE_RegE510.First;
  while not(DMSpedFiscal.fdqryBlocoE_RegE510.Eof) do
  begin
    with (pBlocoE.RegistroE510New) do
    begin
      CFOP := DMSpedFiscal.fdqryBlocoE_RegE510NFI_CFOP.AsString;
      CST_IPI := DMSpedFiscal.fdqryBlocoE_RegE510NFI_IPI_CST.AsString;
      VL_CONT_IPI :=  DMSpedFiscal.fdqryBlocoE_RegE510NFI_VALOR_TOTAL.AsCurrency;
      VL_BC_IPI :=  DMSpedFiscal.fdqryBlocoE_RegE510NFI_ICMS_BC.AsCurrency;
      VL_IPI :=  DMSpedFiscal.fdqryBlocoE_RegE510NFI_IPI_VALOR.AsCurrency;
    end;
    vVlrCredIPI := vVlrCredIPI + DMSpedFiscal.fdqryBlocoE_RegE510NFI_IPI_VALOR.AsCurrency;
    DMSpedFiscal.fdqryBlocoE_RegE510.Next;
  end;

  //REGISTRO E520: APURAÇÃO DO IPI
  with pBlocoE.RegistroE520New do
  begin
    VL_SD_ANT_IPI := 0;
    VL_DEB_IPI := 0;
    VL_CRED_IPI := vVlrCredIPI;
    VL_OD_IPI := 0;
    VL_OC_IPI := 0;
    VL_SC_IPI := vVlrCredIPI;
    VL_SD_IPI := 0;
  end;

  DMSpedFiscal.fdqryBlocoE_RegE510.Close;
end;

procedure BlocoH();
begin
  // Alimenta o componente com informações para gerar todos os registros do
  // Bloco H.
  MontarRegistroH001(DMSpedFiscal.ACBrSPEDFiscal.Bloco_H);
  if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_COD_INVENTARIO.AsInteger > 0) then
    MontarRegistroH005(DMSpedFiscal.ACBrSPEDFiscal.Bloco_H);
end;

procedure AbrirQueryBlocoH_RegH005();
begin
  DMSpedFiscal.fdqryBlocoH_RegH005.Close;
  DMSpedFiscal.fdqryBlocoH_RegH005.ParamByName('inv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoH_RegH005.ParamByName('inv_id').Asinteger := DMSpedFiscal.fdqryTB_SPED_FISCALSPF_COD_INVENTARIO.AsInteger;
  DMSpedFiscal.fdqryBlocoH_RegH005.Open;
end;

procedure AbrirQueryBlocoH_RegH010();
begin
  DMSpedFiscal.fdqryBlocoH_RegH010.Close;
  DMSpedFiscal.fdqryBlocoH_RegH010.ParamByName('invi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoH_RegH010.ParamByName('invi_inventario').Asinteger := DMSpedFiscal.fdqryTB_SPED_FISCALSPF_COD_INVENTARIO.AsInteger;
  DMSpedFiscal.fdqryBlocoH_RegH010.Open;
end;

procedure MontarRegistroH001(pBlocoH: TBloco_H);
begin
  with (pBlocoH.RegistroH001New) do
  begin
    if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_COD_INVENTARIO.AsInteger > 0) then
      IND_MOV := imComDados
    else
      IND_MOV := imSemDados;
  end;
end;

procedure MontarRegistroH005(pBlocoH: TBloco_H);
begin
  UClassSpedFiscal.AbrirQueryBlocoH_RegH005;
  with (pBlocoH.RegistroH005New) do
  begin
    DT_INV := DMSpedFiscal.fdqryTB_SPED_FISCALSPF_DT_INVENTARIO.AsDateTime; //o valor informado no campo deve ser menor ou igual ao valor no campo DT_FIN do registro 0000
    VL_INV := DMSpedFiscal.fdqryBlocoH_RegH005INV_VALOR.AsCurrency;
    MOT_INV :=  ConvMotivoInv(vMotivoInventario);
    // Varrer Produtos
    MontarRegistroH010(pBlocoH);
  end;
  DMSpedFiscal.fdqryBlocoH_RegH005.Close;
end;

procedure MontarRegistroH010(pBlocoH: TBloco_H);
begin
  UClassSpedFiscal.AbrirQueryBlocoH_RegH010;
  DmSpedFiscal.fdqryBlocoH_RegH010.First;
  while not(DmSpedFiscal.fdqryBlocoH_RegH010.Eof) do
  begin
    with (pBlocoH.RegistroH010New) do
    begin
      COD_ITEM := DmSpedFiscal.fdqryBlocoH_RegH010INVI_PRODUTO.AsString;
      UNID := DmSpedFiscal.fdqryBlocoH_RegH010INVI_UNIDADE.AsString;
      QTD :=  DmSpedFiscal.fdqryBlocoH_RegH010INVI_QTDE_CALCULADO.AsCurrency;
      VL_UNIT := DmSpedFiscal.fdqryBlocoH_RegH010INVI_UNITARIO.AsCurrency;
      VL_ITEM := DmSpedFiscal.fdqryBlocoH_RegH010INVI_VALOR_CALCULADO.AsCurrency;
      IND_PROP := piInformante;
      COD_PART := '';
      TXT_COMPL := '';
      COD_CTA := '0';
      // Registro 20
      if (vMotivoinventario <> '01') then
        MontarRegistroH020(pBlocoH);

      DmSpedFiscal.fdqryBlocoH_RegH010.Next;
    end;
  end;

  DMSpedFiscal.fdqryBlocoH_RegH010.Close;
end;

procedure MontarRegistroH020(pBlocoH: TBloco_H);
begin
  with (pBlocoH.RegistroH020New) do
  begin
    CST_ICMS := DmSpedFiscal.fdqryBlocoH_RegH010PRDT_ICMS_CST.AsString;
    BC_ICMS  := DmSpedFiscal.fdqryBlocoH_RegH010INVI_UNITARIO.AsCurrency;
    VL_ICMS := DmSpedFiscal.fdqryBlocoH_RegH010INVI_VALOR_CALCULADO.AsCurrency;
  end;
end;

procedure BlocoK();
begin
  // Alimenta o componente com informações para gerar todos os registros do
  // Bloco H.
  MontarRegistroK001(DMSpedFiscal.ACBrSPEDFiscal.Bloco_K);
  if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_COD_INVENTARIO.AsInteger > 0) then
    MontarRegistroK100(DMSpedFiscal.ACBrSPEDFiscal.Bloco_K);
end;

procedure AbrirQueryBlocoK_RegK100();
begin
  DMSpedFiscal.fdqryBlocoK_RegK100.Close;
  DMSpedFiscal.fdqryBlocoK_RegK100.ParamByName('inv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoK_RegK100.ParamByName('inv_id').Asinteger := DMSpedFiscal.fdqryTB_SPED_FISCALSPF_COD_INVENTARIO.AsInteger;
  DMSpedFiscal.fdqryBlocoK_RegK100.Open;
end;

procedure AbrirQueryBlocoK_RegK200();
begin
  DMSpedFiscal.fdqryBlocoK_RegK200.Close;
  DMSpedFiscal.fdqryBlocoK_RegK200.ParamByName('invi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBlocoK_RegK200.ParamByName('invi_inventario').Asinteger := DMSpedFiscal.fdqryTB_SPED_FISCALSPF_COD_INVENTARIO.AsInteger;
  DMSpedFiscal.fdqryBlocoK_RegK200.Open;
end;

procedure MontarRegistroK001(pBlocoK: TBloco_K);
begin
  with (pBlocoK.Registrok001New) do
  begin
    if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_COD_INVENTARIO.AsInteger > 0) then
      IND_MOV := imComDados
    else
      IND_MOV := imSemDados;
  end;
end;

procedure MontarRegistroK100(pBlocoK: TBloco_K);
begin
  UClassSpedFiscal.AbrirQueryBlocoK_RegK100;
  with (pBlocoK.RegistroK100New) do
  begin
    DT_INI := vDataIni;
    DT_FIN := vDataFim;
    MontarRegistroK200(pBlocoK);
  end;
  DMSpedFiscal.fdqryBlocoK_RegK200.Close;
end;

procedure MontarRegistroK200(pBlocoK: TBloco_K);
begin
  UClassSpedFiscal.AbrirQueryBlocoK_RegK200;
  DmSpedFiscal.fdqryBlocoK_RegK200.First;
  while not(DmSpedFiscal.fdqryBlocoK_RegK200.Eof) do
  begin
    with (pBlocoK.RegistroK200New) do
    begin
      DT_EST := vDataFim;
      COD_ITEM := DmSpedFiscal.fdqryBlocoK_RegK200INVI_PRODUTO.AsString;
      QTD :=  DmSpedFiscal.fdqryBlocok_RegK200INVI_QTDE_CALCULADO.AsCurrency;
      IND_EST := estPropInformantePoder;
      COD_PART := '';
      DmSpedFiscal.fdqryBlocoK_RegK200.Next;
    end;
  end;
  DMSpedFiscal.fdqryBlocoK_RegK200.Close;
end;

procedure Bloco1;
begin
  // Alimenta o componente com informações para gerar todos os registros do Bloco 1.
  with DMSpedFiscal.ACBrSpedFiscal.Bloco_1 do
  begin
    with Registro1001New do
    begin
      IND_MOV := imComDados;

      with Registro1010New do
      begin
        IND_EXP   := 'N'; // Reg. 1100 - Ocorreu averbação (conclusão) de exportação no período:
        IND_CCRF  := 'N'; // Reg. 1200 – Existem informações acerca de créditos de ICMS a serem controlados, definidos pela Sefaz:
        IND_COMB  := 'N'; // Reg. 1300 – É comercio varejista de combustíveis:
        IND_USINA := 'N'; // Reg. 1390 – Usinas de açúcar e/álcool – O estabelecimento é produtor de açúcar e/ou álcool carburante:
        IND_VA    := 'N'; // Reg. 1400 – Existem informações a serem prestadas neste registro e o registro é obrigatório em sua Unidade da Federação:
        IND_EE    := 'N'; // Reg. 1500 - A empresa é distribuidora de energia e ocorreu fornecimento de energia elétrica para consumidores de outra UF:
        IND_CART  := IfThen(DMSpedFiscal.fdqryLISTA_1601.RecordCount > 0, 'S', 'N'); //'N'; // Reg. 1600 - Realizou vendas com Cartão de Crédito ou de débito:
        IND_FORM  := 'N'; // Reg. 1700 - É obrigatório em sua unidade da federação o controle de utilização de documentos  fiscais em papel:
        IND_AER   := 'N'; // Reg. 1800 – A empresa prestou serviços de transporte aéreo de cargas e de passageiros:
        IND_GIAF1 := 'N'; // Reg. 1960 - Possui informações GIAF1?
        IND_GIAF3 := 'N'; // Reg. 1970 - Possui informações GIAF3?
        IND_GIAF4 := 'N'; // Reg. 1980 - Possui informações GIAF4?
        IND_REST_RESSARC_COMPL_ICMS := 'N'; //Reg. 1250 - Possui informações consolidadas de saldos de restituição, ressarcimento e complementação do ICMS?
      end;
    end;

    if (DMSpedFiscal.fdqryLISTA_1601.RecordCount > 0) then
    begin
      DmSpedFiscal.fdqryLISTA_1601.First;
      while not(DmSpedFiscal.fdqryLISTA_1601.Eof) do
      begin

        with Registro1601New do
        begin
          if not(DMSpedFiscal.fdqryLISTA_1601SFD_COD_PART_IP.AsString = EmptyStr) then
            COD_PART_IP := 'P' + DmSpedFiscal.fdqryLISTA_1601BCO_CNPJ_PAG.AsString;

          if not(DMSpedFiscal.fdqryLISTA_1601SFD_COD_PART_IT.AsString = EmptyStr) then
            COD_PART_IT := 'I' + DmSpedFiscal.fdqryLISTA_1601BCO_CNPJ_INT.AsString;

          TOT_VS := DmSpedFiscal.fdqryLISTA_1601SFD_TOT_VS.AsCurrency;
          TOT_ISS := DmSpedFiscal.fdqryLISTA_1601SFD_TOT_ISS.AsCurrency;
          TOT_OUTROS := DmSpedFiscal.fdqryLISTA_1601SFD_TOT_OUTROS.AsCurrency;
        end;

        DmSpedFiscal.fdqryLISTA_1601.Next;
      end;
    end;

    if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_ALIQUOTA_APURACAO.AsCurrency > 0) then
    begin
      //Registro 1900 da EFD-ICMS/IPI - Indicador de sub-apuração do ICMS
      with Registro1900New do
      begin
        IND_APUR_ICMS := DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_INDICADOR_APURACAO_1900.AsString;
        DESCR_COMPL_OUT_APUR := DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_DESCRICAO_APURACAO_1900.AsString;
      end;

      //Registro 1910 da EFD-ICMS/IPI - Período de Sub-Apuração do ICMS
      with Registro1910New do
      begin
        DT_INI := vDataIni;
        DT_FIN := vDataFim;
      end;

      UClassSpedFiscal.AbrirQueryBloco1_Reg1920;
      DmSpedFiscal.fdqryBloco1_Reg1920.First;
      while not(DmSpedFiscal.fdqryBloco1_Reg1920.Eof) do
      begin
        //Registro 1920 da EFD-ICMS/IPI - Sub-Apuração do ICMS
        with Registro1920New do
        begin
          DEB_ESP_OA := DmSpedFiscal.fdqryBloco1_Reg1920VALOR_A_RECOLHER.AsCurrency;
        end;

        //Registro 1920 da EFD-ICMS/IPI - Sub-Apuração do ICMS
        with Registro1921New do
        begin
          COD_AJ_APUR := DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CODIGO_AJUSTE_1921.AsString;
          VL_AJ_APUR := DmSpedFiscal.fdqryBloco1_Reg1920VALOR_A_RECOLHER.AsCurrency;
        end;

        with Registro1926New do
        begin
          COD_OR := DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CODIGO_ICMS_1926.AsString;
          VL_OR := DmSpedFiscal.fdqryBloco1_Reg1920VALOR_A_RECOLHER.AsCurrency;

          if (vMes < 12) then
            DT_VCTO := StrToDate( DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_VENCIMENTO_APURACAO.AsString + '/' + FormatFloat('00', vMes + 1) +'/'+ FormatFloat('0000', vAno))
          else
            DT_VCTO := StrToDate(DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_VENCIMENTO_APURACAO.AsString + '/01/'+ FormatFloat('0000', vAno + 1));

          COD_REC := DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CODIGO_RECEITA_1926.AsString;
          MES_REF := FormatFloat('00', vMes) + FormatFloat('0000', vAno);;
        end;


        DmSpedFiscal.fdqryBloco1_Reg1920.Next;
      end;
      DMSpedFiscal.fdqryBloco1_Reg1920.Close;

    end;
  end;
end;

procedure AbrirQueryBloco1_Reg1920();
begin
  DMSpedFiscal.fdqryBloco1_Reg1920.Close;
  DMSpedFiscal.fdqryBloco1_Reg1920.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedFiscal.fdqryBloco1_Reg1920.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedFiscal.fdqryBloco1_Reg1920.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedFiscal.fdqryBloco1_Reg1920.ParamByName('pAliquota').AsCurrency := DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_ALIQUOTA_APURACAO.AsCurrency;
  DMSpedFiscal.fdqryBloco1_Reg1920.Open;
end;

procedure FecharQuerySpedFiscalConfig();
begin
  DMSpedFiscal.fdqrySPED_FISCAL_CONFIG.Close;
  if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
    DMSpedFiscal.fdtrnsSpedFiscal.Commit;
end;

procedure MostrarProcessoBloco(pMsg: string);
begin
//  FreeAndNil(Hint);
//  Hint := TGlobal.GetInstance.MensagemAviso(pMsg, 0);
  frmManSpedFiscal.LblStatus.Caption := PMsg;
  frmManSpedFiscal.LblStatus.Refresh;
end;

procedure AtualizaDadosGeracaoSped();
begin
  // Preencher Campos para gravar no BD
  if not(DMSpedFiscal.fdqryTB_SPED_FISCAL.State in [dsEdit, dsInsert]) then
    DMSpedFiscal.fdqryTB_SPED_FISCAL.Edit;
  DMSpedFiscal.fdqryTB_SPED_FISCALSPF_DT_GERACAO.AsDateTime    := getDate;
  DMSpedFiscal.fdqryTB_SPED_FISCALSPF_DT_LANCAMENTO.AsDateTime := getNow;
  DMSpedFiscal.fdqryTB_SPED_FISCALSPF_USUARIO.AsInteger        := TGlobal.GetInstance.UsuId;
  DMSpedFiscal.fdqryTB_SPED_FISCALSPF_CAMINHO_ARQUIVO.AsString := 'SpedFiscal\SpedFiscal' +
                                                                  '-' +
                                                                  TGlobal.GetInstance.EmpCnpj +
                                                                  '-' +
                                                                  TGlobal.GetInstance.RetornaMesPorExtenso(vMes) +
                                                                  '-' +
                                                                  FormatFloat('0000', vAno) + '.txt';
  DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ATUALIZADO.AsString      := 'S';
end;

procedure AcrescentaUnidadeConversao(pUn, pUnDesc: string);
var
  pBloco0: TBloco_0;
begin
  if not(pBloco0.Registro0001.Registro0190.LocalizaRegistro(Trim(pUn))) then
  begin
    with pBloco0.Registro0190New do
    begin
      UNID  := pUn;
      DESCR := pUnDesc;
    end;
  end;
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

procedure GravarUnidade(pUn: string);
var
  pBloco0: TBloco_0;
begin
  if not(pBloco0.Registro0001.Registro0190.LocalizaRegistro(Trim(pUn))) then
  begin
    with pBloco0.Registro0190New do
    begin
      UNID  := pUn;
      DESCR := UClassUnidadeMedida.RetornarDadosUnidadeMedida(Trim(pUn)).UnDescricao;;
    end;
  end;
end;

function VerificarSeDevolucao(pCfop: string; pFinalidade: integer): Boolean;
begin
  Result := False;

  if (pCFOP = '1201') or
     (pCFOP = '1202') or
     (pCFOP = '1203') or
     (pCFOP = '1204') or
     (pCFOP = '1410') or
     (pCFOP = '1411') or
     (pCFOP = '1660') or
     (pCFOP = '1661') or
     (pCFOP = '1662') or
     (pCFOP = '2201') or
     (pCFOP = '2202') or
     (pCFOP = '2410') or
     (pCFOP = '2411') or
     (pCFOP = '2660') or
     (pCFOP = '2661') or
     (pCFOP = '2662') or
     (pFinalidade = 4)
  then
    Result := True;
end;


end.
