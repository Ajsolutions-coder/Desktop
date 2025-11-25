unit UClassSpedPisCofins;

interface

uses UDMSpedPisCofins, UClassGlobal, System.SysUtils, UDMBase,
     System.StrUtils, Forms, DB, Dialogs, FireDAC.Comp.Client,
     ACBrEPCBlocos, ACBrUtil, ACBrTXTClass, ACBrSpedPisCofins,
     ACBrEFDBloco_0, ACBrEFDBloco_0_Class, ACBrEFDBloco_C, ACBrEFDBloco_C_Class, ACBrEFDBloco_H,
     ACBrEFDBloco_D_Class, ACBrEFDBloco_E_Class, ACBrEFDBloco_H_Class, System.Variants;

procedure AbrirQueryLista;
procedure FecharQueryLista;
procedure AbrirQuery(pAbertura: TParametro);
procedure AbrirQuerySpedPisCofinsConfig();
procedure FecharQuerySpedFiscalConfig();
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure IniciarCadastroConfig(Acao: string);
procedure FinalizarCadastro(Botao, Acao: string);
procedure FinalizarCadastroConfig(Botao, Acao: string);
function ProximoIdSpedPisCofins(): Integer;

function ConvTipoProduto(pTipoProduto: string): TACBrTipoItem;
function ConvCodSituacao(pStatus: string): TACBrCodSit;
function ConvTipoPag(pGeraFinanceiro, pEntrada: string; pNumeroParcelas: Integer): TACBrTipoPagamento;
function StrToModeloImpressora(pModelo: integer): string;

procedure GerarSpedPisCofins(pDtInicial, pDtFinal: TDate; pMes, pAno: Integer);
procedure GerarSpedPisCofinsLP(pDtInicial, pDtFinal: TDate; pMes, pAno: Integer);
procedure FiltrarDados_LP();
procedure PrepararDados_LP();

//BLOCO 0: ABERTURA, IDENTIFICAÇÃO E REFERÊNCIAS.
procedure AbrirQueryBloco0_Reg0100();
procedure AbrirQueryBloco0_Reg0140();
procedure AbrirQueryBloco0_Reg0150(pEmpresa: Integer);
procedure AbrirQueryBloco0_Reg0190(pEmpresa: Integer);
procedure AbrirQueryBloco0_Reg0200(pEmpresa: Integer);
procedure AbrirQueryBloco0_Reg0400(pEmpresa: integer);

procedure Bloco0();
procedure Bloco0_LP();
procedure MontarRegistro0000();
procedure MontarRegistro0000_LP();
procedure MontarRegistro0001();
procedure MontarRegistro0001_LP();
procedure MontarRegistro0100();
procedure MontarRegistro0100_LP();
procedure MontarRegistro0110();
procedure MontarRegistro0110_LP();
procedure MontarRegistro0140();
procedure MontarRegistro0140_LP();
procedure MontarRegistro0150();
procedure MontarRegistro0190();
procedure MontarRegistro0200();
procedure MontarRegistro0400();
procedure MontarRegistro0500();

//BLOCO A: DOCUMENTOS FISCAIS - SERVIÇOS (NÃO SUJEITOS AO  ICMS)
procedure BlocoA();

//BLOCO C: DOCUMENTOS FISCAIS I - MERCADORIAS (ICMS/IPI)
procedure AbrirQueryBlocoC_RegC100(pEmpresa: integer);
procedure AbrirQueryBlocoC_RegC170(pEmpresa, pNotaId: integer); // Query cotém dados c175 também
procedure AbrirQueryBlocoC_RegC175(pEmpresa, pNotaId: integer); // Query cotém dados c175 também
procedure AbrirQueryBlocoC_RegC190(pEmpresa, pNotaId: integer);

//REGISTROS REFERENTE A ECF
procedure AbrirQueryBlocoC_RegC400(pEmpresa: Integer);
procedure AbrirQueryBlocoC_RegC405(pEmpresa, pECF: Integer);
procedure AbrirQueryBlocoC_RegC481(pEmpresa, pECF: Integer; pData: TDate);
procedure AbrirQueryBlocoC_RegC485(pEmpresa, pECF: Integer; pData: TDate);

procedure BlocoC();

procedure MontarRegistroC001(pEmpresa: Integer);
procedure MontarRegistroC010();
procedure MontarRegistroC100(pEmpresa: Integer);
procedure MontarRegistroC170(pEmpresa, pNotaId: Integer);
procedure MontarRegistroC175(pEmpresa, pNotaId: Integer);

procedure MontarRegistroC400(pEmpresa: Integer);
procedure MontarRegistroC405(pEmpresa, pECF: integer);
procedure MontarRegistroC481(pEmpresa, pECF: Integer; pData: TDate);
procedure MontarRegistroC485(pEmpresa, pECF: Integer; pData: TDate);

//BLOCO D: DOCUMENTOS FISCAIS II - SERVIÇOS (ICMS).
procedure BlocoD();

//BLOCO F: DEMAIS DOCUMENTOS E OPERAÇÕES
procedure BlocoF();
procedure BlocoF_LP();

//BLOCO M – APURAÇÃO DA CONTRIBUIÇÃO E CRÉDITO DO PIS/PASEP E DA COFINS
procedure BlocoM();
procedure BlocoM_LP();
procedure Bloco1900();

procedure AbrirQueryVendasLP();
procedure AbrirQueryVendas1900();
procedure AbrirQueryVendasM410();
procedure AbrirQueryVendasM810();
procedure Registro_F550();
procedure Registro_M200(pVlrPis: Currency);
procedure Registro_M205(pVlrPis: Currency);
procedure Registro_M210();
procedure Registro_M400();
procedure Registro_M410();
procedure Registro_M600(pVlrCofins: Currency);
procedure Registro_M605(pVlrCofins: Currency);
procedure Registro_M610();
procedure Registro_M800();
procedure Registro_M810();
procedure Registro_1900();

procedure CorrigirAliquotaPisCofinsNFCe();

implementation

uses
  ACBrEPCBloco_0, ACBrEPCBloco_1, ACBrEPCBloco_A, ACBrEPCBloco_C,
  ACBrEPCBloco_D, ACBrEPCBloco_F, ACBrEPCBloco_M, UClassSpedPisCofinsPlanoContas;

var
  vDtInicial, vDtFinal: TDate;
  vMes, vAno: Integer;
  ok: Boolean;
  vValorPis, vValorCofins, vValorBCIcms, vValorIcms: Currency;

procedure AbrirQueryLista;
begin
  DMSpedPisCofins.fdqryLISTA_SPED_PIS_COFINS.Close;
  DMSpedPisCofins.fdqryLISTA_SPED_PIS_COFINS.ParamByName('sppc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedPisCofins.fdqryLISTA_SPED_PIS_COFINS.Open;
end;

procedure FecharQueryLista;
begin
  DMSpedPisCofins.fdqryLISTA_SPED_PIS_COFINS.Close;
  if (DMSpedPisCofins.fdtrnsSpedPisCofins.Active) then
    DMSpedPisCofins.fdtrnsSpedPisCofins.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.Close;
  DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.ParamByName('sppc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.ParamByName('sppc_id').AsInteger := pAbertura.pInteger01;
  DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.Open;
end;

procedure AbrirQuerySpedPisCofinsConfig();
begin
  DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG.Close;
  DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG.ParamByName('spcc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG.Open;
end;

procedure FecharQuerySpedFiscalConfig();
begin
  DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG.Close;
  if (DMSpedPisCofins.fdtrnsSpedPisCofins.Active) then
    DMSpedPisCofins.fdtrnsSpedPisCofins.Commit;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMSpedPisCofins.fdtrnsSpedPisCofins.StartTransaction;
  DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.Insert;

    // 3 - Buscar o próximo id
    DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_ID.AsInteger := UClassSpedPisCofins.ProximoIdSpedPisCofins;

    // 4 - Preecher os campos chave
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure IniciarCadastroConfig(Acao: string);
begin
  DMSpedPisCofins.fdtrnsSpedPisCofins.StartTransaction;
  DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    AbrirQuerySpedPisCofinsConfig;

    // 2 - Incluir o novo registro
    DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG.Insert;

    // 3 - Buscar o próximo id
    DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuerySpedPisCofinsConfig;
    // 2 - Colocar o dataset em modo de edição
    DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuerySpedPisCofinsConfig;
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.State in [dsEdit, dsInsert]) then
        DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.Post;
      if (DMSpedPisCofins.fdtrnsSpedPisCofins.Active) then
        DMSpedPisCofins.fdtrnsSpedPisCofins.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.Delete;
      if (DMSpedPisCofins.fdtrnsSpedPisCofins.Active) then
        DMSpedPisCofins.fdtrnsSpedPisCofins.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.State in [dsEdit]) then
      DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.Cancel;
    if (DMSpedPisCofins.fdtrnsSpedPisCofins.Active) then
      DMSpedPisCofins.fdtrnsSpedPisCofins.Rollback;
  end;
  DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.Close;
  DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG.Close;
end;

procedure FinalizarCadastroConfig(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG.State in [dsEdit, dsInsert]) then
        DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG.Post;
      if (DMSpedPisCofins.fdtrnsSpedPisCofins.Active) then
        DMSpedPisCofins.fdtrnsSpedPisCofins.Commit;
    end
  end;
  if (Botao = 'CAN') then
  begin
    if (DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG.State in [dsEdit]) then
      DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG.Cancel;
    if (DMSpedPisCofins.fdtrnsSpedPisCofins.Active) then
      DMSpedPisCofins.fdtrnsSpedPisCofins.Rollback;
  end;
  DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG.Close;
end;

function ProximoIdSpedPisCofins(): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMSpedPisCofins.fdtrnsSpedPisCofins;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_sped_pis_cofins.sppc_id), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_sped_pis_cofins                                                  ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_sped_pis_cofins.sppc_empresa = :sppc_empresa)                     ');
    Query.ParamByName('sppc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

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

function ConvCodSituacao(pStatus: string): TACBrCodSit;
begin
  case AnsiIndexStr(UpperCase(pStatus), ['T', '01','C', '03', '04', '05', '06', '07', '08', 'E', 'D']) of
    0 : Result := sdfRegular;         //  00 Documento regular
    1 : Result := sdfExtRegular;      //  01 Documento regular extemporâneo
    2 : Result := sdfCancelado;       //  02 Documento cancelado
    3 : Result := sdfExtCancelado;    //  03 Documento cancelado extemporâneo
    4 : Result := sdfDenegado;        //  04 NF-e ou CT-e - Denegado
    5 : Result := sdfInutilizado;     //  05 NF-e ou CT-e - Numeração inutilizada
    6 : Result := sdfComplementar;    //  06 Documento Fiscal Complementar
    7 : Result := sdfExtComplementar; //  07 Documento Fiscal Complementar extemporâneo.
    8 : Result := sdfEspecial;        //  08 Documento Fiscal emitido com base em Regime Especial ou Norma Específica
    9 : Result := sdfRegular;         //  00 Documento regular
    10 : Result := sdfRegular;        //  00 Documento regular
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
   Result := tpSemPagamento;
end;

procedure GerarSpedPisCofins(pDtInicial, pDtFinal: TDate; pMes, pAno: Integer);
begin
  ok := True;
  vDtInicial := pDtInicial;
  vDtFinal := pDtFinal;
  vMes := pMes;
  vAno := pAno;

  if (not (DirectoryExists(TGlobal.GetInstance.EmpCaminhoDocFiscais + 'SpedPISCOFINS\'))) then
    CreateDir(TGlobal.GetInstance.EmpCaminhoDocFiscais + 'SpedPISCOFINS\');

  DMSpedPisCofins.ACBrSPEDPisCofins.Path := TGlobal.GetInstance.EmpCaminhoDocFiscais + 'SpedPISCOFINS\';
  DMSpedPisCofins.ACBrSPEDPisCofins.Arquivo := 'SpedPISCOFINS' + '-' + TGlobal.GetInstance.EmpCnpj + '-' + FormatFloat('00', vMes) + '-' + FormatFloat('0000', vAno) + '.txt';
  DMSpedPisCofins.ACBrSPEDPisCofins.DT_INI := vDtInicial;
  DMSpedPisCofins.ACBrSPEDPisCofins.DT_FIN := vDtFinal;

  UClassSpedPisCofins.PrepararDados_LP;

  if not(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_IND_REG_CUM.AsString = EmptyStr) then
    UClassSpedPisCofins.Registro_F550();

  UClassSpedPisCofins.Bloco0;
  UClassSpedPisCofins.BlocoA;
  UClassSpedPisCofins.BlocoC;
  UClassSpedPisCofins.BlocoD;
  UClassSpedPisCofins.BlocoF;
  UClassSpedPisCofins.BlocoM;

  DMSpedPisCofins.ACBrSPEDPisCofins.SaveFileTXT;

  // Preencher Campos para gravar no BD
  if not(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.State in [dsEdit, dsInsert]) then
    DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.Edit;

  DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_DT_GERACAO.AsDateTime := getDate;
  DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_DT_LANCAMENTO.AsDateTime := getNow;
  DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
  DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_CAMINHO_ARQUIVO.AsString := 'SpedPISCOFINS\SpedPISCOFINS'+FormatFloat('00', vMes)+'-'+FormatFloat('0000', vAno)+'.txt';
end;

procedure AbrirQueryBloco0_Reg0100();
begin
  DMSpedPisCofins.fdqryBloco0_Reg0100.Close;
  DMSpedPisCofins.fdqryBloco0_Reg0100.ParamByName('econ_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedPisCofins.fdqryBloco0_Reg0100.Open;
end;

procedure AbrirQueryBloco0_Reg0140();
begin
  DMSpedPisCofins.fdqryBloco0_Reg0140.Close;
  DMSpedPisCofins.fdqryBloco0_Reg0140.ParamByName('emp_id').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedPisCofins.fdqryBloco0_Reg0140.Open;
end;

procedure AbrirQueryBloco0_Reg0150(pEmpresa: Integer);
begin
  DMSpedPisCofins.fdqryBloco0_Reg0150.Close;
  DMSpedPisCofins.fdqryBloco0_Reg0150.ParamByName('nf_empresa').AsInteger := pEmpresa;
  DMSpedPisCofins.fdqryBloco0_Reg0150.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedPisCofins.fdqryBloco0_Reg0150.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedPisCofins.fdqryBloco0_Reg0150.Open;
end;

procedure AbrirQueryBloco0_Reg0190(pEmpresa: Integer);
begin
  DMSpedPisCofins.fdqryBloco0_Reg0190.Close;
  DMSpedPisCofins.fdqryBloco0_Reg0190.ParamByName('prd_empresa').AsInteger := pEmpresa;
  DMSpedPisCofins.fdqryBloco0_Reg0190.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedPisCofins.fdqryBloco0_Reg0190.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedPisCofins.fdqryBloco0_Reg0190.Open;
end;

procedure AbrirQueryBloco0_Reg0200(pEmpresa: Integer);
begin
  DMSpedPisCofins.fdqryBloco0_Reg0200.Close;
  DMSpedPisCofins.fdqryBloco0_Reg0200.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedPisCofins.fdqryBloco0_Reg0200.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedPisCofins.fdqryBloco0_Reg0200.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedPisCofins.fdqryBloco0_Reg0200.Open;
end;

procedure AbrirQueryBloco0_Reg0400(pEmpresa: integer);
begin
  DMSpedPisCofins.fdqryBloco0_Reg0400.Close;
  DMSpedPisCofins.fdqryBloco0_Reg0400.ParamByName('nf_empresa').AsInteger := pEmpresa;
  DMSpedPisCofins.fdqryBloco0_Reg0400.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedPisCofins.fdqryBloco0_Reg0400.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedPisCofins.fdqryBloco0_Reg0400.Open;
end;

procedure AbrirQueryBloco0_Reg0500(pEmpresa: integer);
begin
  DMSpedPisCofins.fdqryBloco0_Reg0500.Close;
  DMSpedPisCofins.fdqryBloco0_Reg0500.ParamByName('spcp_empresa').AsInteger := pEmpresa;
  DMSpedPisCofins.fdqryBloco0_Reg0500.Open;
end;

procedure AbrirQueryVendasLP();
begin
  DMSpedPisCofins.fdqryF550.Close;
  DMSpedPisCofins.fdqryF550.ParamByName('pEmpresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedPisCofins.fdqryF550.ParamByName('DataInicial').AsDate := vDtInicial;
  DMSpedPisCofins.fdqryF550.ParamByName('DataFinal').AsDate := vDtFinal;
  DMSpedPisCofins.fdqryF550.Open;
end;

procedure AbrirQueryVendas1900();
begin
  DMSpedPisCofins.fdqry1900.Close;
  DMSpedPisCofins.fdqry1900.ParamByName('pEmpresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedPisCofins.fdqry1900.ParamByName('DataInicial').AsDate := vDtInicial;
  DMSpedPisCofins.fdqry1900.ParamByName('DataFinal').AsDate := vDtFinal;
  DMSpedPisCofins.fdqry1900.Open;
end;

procedure AbrirQueryVendasM410();
begin
  DMSpedPisCofins.fdqryM410.Close;
  DMSpedPisCofins.fdqryM410.ParamByName('pEmpresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedPisCofins.fdqryM410.ParamByName('DataInicial').AsDate := vDtInicial;
  DMSpedPisCofins.fdqryM410.ParamByName('DataFinal').AsDate := vDtFinal;
  DMSpedPisCofins.fdqryM410.Open;
end;

procedure AbrirQueryVendasM810();
begin
  DMSpedPisCofins.fdqryM810.Close;
  DMSpedPisCofins.fdqryM810.ParamByName('pEmpresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedPisCofins.fdqryM810.ParamByName('DataInicial').AsDate := vDtInicial;
  DMSpedPisCofins.fdqryM810.ParamByName('DataFinal').AsDate := vDtFinal;
  DMSpedPisCofins.fdqryM810.Open;
end;

procedure Bloco0();
begin
  // BLOCO 0: ABERTURA, IDENTIFICAÇÃO E REFERÊNCIAS.

  // REGISTRO 0000:  ABERTURA DO ARQUIVO DIGITAL E IDENTIFICAÇÃO DA PESSOA JURÍDICA
  UClassSpedPisCofins.MontarRegistro0000();

  // REGISTRO 0001: ABERTURA DO BLOCO 0
  UClassSpedPisCofins.MontarRegistro0001();

  // REGISTRO 0100: DADOS DO CONTABILISTA
  UClassSpedPisCofins.MontarRegistro0100();

  // REGISTRO 0110: REGIMES DE APURAÇÃO DA CONTRIBUIÇÃO SOCIAL E DE APROPRIAÇÃO DE CRÉDITO
  UClassSpedPisCofins.MontarRegistro0110();

  // REGISTRO 0140: TABELA DE CADASTRO DE ESTABELECIMENTO
  UClassSpedPisCofins.MontarRegistro0140();

  // REGISTRO 0150: TABELA DE CADASTRO DO PARTICIPANTE
  UClassSpedPisCofins.MontarRegistro0150();

  // REGISTRO 0190: IDENTIFICAÇÃO DAS UNIDADES DE MEDIDA
  UClassSpedPisCofins.MontarRegistro0190();

  // REGISTRO 0200: TABELA DE IDENTIFICAÇÃO DO ITEM (PRODUTO E SERVIÇOS)
  UClassSpedPisCofins.MontarRegistro0200();

  // REGISTRO 0400: TABELA DE NATUREZA DA OPERAÇÃO/PRESTAÇÃO
  UClassSpedPisCofins.MontarRegistro0400();

  // REGISTRO 0500: TABELA DE PLANO CONTAS
  UClassSpedPisCofins.MontarRegistro0500();
end;

procedure Bloco0_LP();
begin
  // BLOCO 0: ABERTURA, IDENTIFICAÇÃO E REFERÊNCIAS.

  // REGISTRO 0000:  ABERTURA DO ARQUIVO DIGITAL E IDENTIFICAÇÃO DA PESSOA JURÍDICA
  UClassSpedPisCofins.MontarRegistro0000_LP();

  // REGISTRO 0001: ABERTURA DO BLOCO 0
  UClassSpedPisCofins.MontarRegistro0001_LP();

  // REGISTRO 0100: DADOS DO CONTABILISTA
  UClassSpedPisCofins.MontarRegistro0100_LP();

  // REGISTRO 0110: REGIMES DE APURAÇÃO DA CONTRIBUIÇÃO SOCIAL E DE APROPRIAÇÃO DE CRÉDITO
  UClassSpedPisCofins.MontarRegistro0110_LP();




  // REGISTRO 0140: TABELA DE CADASTRO DE ESTABELECIMENTO
  UClassSpedPisCofins.MontarRegistro0140_LP();

  // REGISTRO 0500: PLANO DE CONTAS CONTABEIS
  UClassSpedPisCofins.MontarRegistro0500();

end;

procedure MontarRegistro0000();
begin
  with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0 do
  begin
    // Dados da Empresa
    with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0000New do
    begin
      COD_VER          := StrToCodVer('006');
      TIPO_ESCRIT      := StrToTipoEscrit(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_TIPO.AsString);
      IND_SIT_ESP      := StrToIndSitEsp(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_INDICADOR.AsString);
      NUM_REC_ANTERIOR := '';
      NOME := TGlobal.GetInstance.EmpRazao_social;
      CNPJ := TGlobal.GetInstance.EmpCnpj;
      UF := TGlobal.GetInstance.EstSigla;
      COD_MUN := StrtoInt(TGlobal.GetInstance.CidCodigoMunicipio);
      SUFRAMA := '';
      IND_NAT_PJ       := StrToIndNatPJ(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_NATUREZA.AsString);
      IND_ATIV         := StrToIndAtiv(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_ATIVIDADE.AsString);
    end;
  end;
end;

procedure MontarRegistro0000_LP();
begin
  with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0 do
  begin
    // Dados da Empresa
    with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0000New do
    begin
      COD_VER          := vlVersao320;
      TIPO_ESCRIT      := StrToTipoEscrit(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_TIPO.AsString);
      IND_SIT_ESP      := StrToIndSitEsp(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_INDICADOR.AsString);
      NUM_REC_ANTERIOR := '';
      NOME := TGlobal.GetInstance.EmpRazao_social;
      CNPJ := TGlobal.GetInstance.EmpCnpj;
      UF := TGlobal.GetInstance.EstSigla;
      COD_MUN := StrtoInt(TGlobal.GetInstance.CidCodigoMunicipio);
      SUFRAMA := '';
      IND_NAT_PJ       := StrToIndNatPJ(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_NATUREZA.AsString);
      IND_ATIV         := StrToIndAtiv(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_ATIVIDADE.AsString);
    end;
  end;
end;

procedure MontarRegistro0001();
begin
  with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0001New do
  begin
    IND_MOV := imComDados;
  end;
end;

procedure MontarRegistro0001_LP();
begin
  with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0001New do
  begin
    IND_MOV := imComDados;
  end;
end;

procedure MontarRegistro0100();
begin
  // Abrir Query
  UClassSpedPisCofins.AbrirQueryBloco0_Reg0100;
  with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0100New do
  begin
    NOME     := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_NOME.AsString;
    CPF      := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_CPF.AsString;
    CRC      := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_CRC.AsString;
    CNPJ     := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_CNPJ.AsString;
    CEP      := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_CEP.AsString;
    ENDERECO := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_ENDERECO.AsString;
    NUM      := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_NUMERO.AsString;
    COMPL    := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_COMPLEMENTO.AsString;
    BAIRRO   := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_BAIRRO.AsString;
    FONE     := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_TELEFONE.AsString;
    FAX      := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_FAX.AsString;
    EMAIL    := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_EMAIL.AsString;
    COD_MUN  := DMSpedPisCofins.fdqryBloco0_Reg0100CID_CODIGO_MUNICIPIO.AsInteger;
  end;
  DMSpedPisCofins.fdqryBloco0_Reg0100.Close;
end;

procedure MontarRegistro0100_LP();
begin
  // Abrir Query
  UClassSpedPisCofins.AbrirQueryBloco0_Reg0100;
  with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0100New do
  begin
    NOME     := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_NOME.AsString;
    CPF      := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_CPF.AsString;
    CRC      := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_CRC.AsString;
    CNPJ     := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_CNPJ.AsString;
    CEP      := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_CEP.AsString;
    ENDERECO := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_ENDERECO.AsString;
    NUM      := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_NUMERO.AsString;
    COMPL    := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_COMPLEMENTO.AsString;
    BAIRRO   := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_BAIRRO.AsString;
    FONE     := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_TELEFONE.AsString;
    FAX      := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_FAX.AsString;
    EMAIL    := DMSpedPisCofins.fdqryBloco0_Reg0100ECON_EMAIL.AsString;
    COD_MUN  := DMSpedPisCofins.fdqryBloco0_Reg0100CID_CODIGO_MUNICIPIO.AsInteger;
  end;
  DMSpedPisCofins.fdqryBloco0_Reg0100.Close;
end;

procedure MontarRegistro0110();
begin
  // FILHO - Regime de Apuração
  with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0110New do
  begin
    COD_INC_TRIB  := StrToCodIncTrib(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_COD_INCIDENCIA.AsString);
    IND_APRO_CRED := StrToIndAproCred(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_COD_APROPRIACAO.AsString);
    COD_TIPO_CONT := StrToCodTipoCont(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_COD_CONTRIBUICAO.AsString);
    IND_REG_CUM   := StrToIndRegCum(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_IND_REG_CUM.AsString);
  end;

  if (DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_IND_REG_CUM.AsString = '9') then
  begin
    // FILHO - Regime de Apuração
    with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0120New do
    begin
      MES_DISPENSA   := FormatFloat('00', vMes) + FormatFloat('0000', vAno); //Mês de referência do ano-calendário da escrituração, dispensada da entrega. Formato MMAAAA
      INF_COMP       := '06'; //Informação complementar do registro.
    end;
  end;
end;

procedure MontarRegistro0110_LP();
begin
  // FILHO - Regime de Apuração
  with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0110New do
  begin
    IND_REG_CUM   := StrToIndRegCum(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_IND_REG_CUM.AsString);
    COD_INC_TRIB  := StrToCodIncTrib(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_COD_INCIDENCIA.AsString);
    IND_APRO_CRED := StrToIndAproCred(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_COD_APROPRIACAO.AsString);
    COD_TIPO_CONT := StrToCodTipoCont(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_COD_CONTRIBUICAO.AsString);
  end;

  if (DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_IND_REG_CUM.AsString = '9') then
  begin
    // FILHO - Regime de Apuração
    with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0120New do
    begin
      MES_DISPENSA   := FormatFloat('00', vMes) + FormatFloat('0000', vAno); //Mês de referência do ano-calendário da escrituração, dispensada da entrega. Formato MMAAAA
      INF_COMP       := '06'; //Informação complementar do registro.
    end;
  end;
end;

procedure MontarRegistro0140();
begin
  //0140 - Tabela de Cadastro de Estabelecimento
  UClassSpedPisCofins.AbrirQueryBloco0_Reg0140;
  DMSpedPisCofins.fdqryBloco0_Reg0140.First;
  while not (DMSpedPisCofins.fdqryBloco0_Reg0140.Eof) do
  begin
    with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0140New do
    begin
      COD_EST := DMSpedPisCofins.fdqryBloco0_Reg0140EMP_CNPJ.AsString;
      NOME    := DMSpedPisCofins.fdqryBloco0_Reg0140EMP_RAZAO_SOCIAL.AsString;
      CNPJ    := DMSpedPisCofins.fdqryBloco0_Reg0140EMP_CNPJ.AsString;
      UF      := DMSpedPisCofins.fdqryBloco0_Reg0140EST_SIGLA.AsString;
      IE      := DMSpedPisCofins.fdqryBloco0_Reg0140EMP_IE.AsString;
      COD_MUN := DMSpedPisCofins.fdqryBloco0_Reg0140CID_CODIGO_MUNICIPIO.AsInteger;
      IM      := '';
      SUFRAMA := '';
    end;
    DMSpedPisCofins.fdqryBloco0_Reg0140.Next;
  end;
end;

procedure MontarRegistro0140_LP();
begin
  //0140 - Tabela de Cadastro de Estabelecimento
  UClassSpedPisCofins.AbrirQueryBloco0_Reg0140;
  DMSpedPisCofins.fdqryBloco0_Reg0140.First;
  while not (DMSpedPisCofins.fdqryBloco0_Reg0140.Eof) do
  begin
    with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0140New do
    begin
      COD_EST := DMSpedPisCofins.fdqryBloco0_Reg0140EMP_CNPJ.AsString;
      NOME    := DMSpedPisCofins.fdqryBloco0_Reg0140EMP_RAZAO_SOCIAL.AsString;
      CNPJ    := DMSpedPisCofins.fdqryBloco0_Reg0140EMP_CNPJ.AsString;
      UF      := DMSpedPisCofins.fdqryBloco0_Reg0140EST_SIGLA.AsString;
      IE      := DMSpedPisCofins.fdqryBloco0_Reg0140EMP_IE.AsString;
      COD_MUN := DMSpedPisCofins.fdqryBloco0_Reg0140CID_CODIGO_MUNICIPIO.AsInteger;
      IM      := '';
      SUFRAMA := '';
    end;
    DMSpedPisCofins.fdqryBloco0_Reg0140.Next;
  end;
end;

procedure MontarRegistro0150();
begin
  try
    UClassSpedPisCofins.AbrirQueryBloco0_Reg0150(DMSpedPisCofins.fdqryBloco0_Reg0140EMP_ID.AsInteger);
    DMSpedPisCofins.fdqryBloco0_Reg0150.First;
    while not (DMSpedPisCofins.fdqryBloco0_Reg0150.Eof) do
    begin
    if (DMSpedPisCofins.fdqryBloco0_Reg0150DEST_CNPJ_CPF.AsString <> EmptyStr) then
      begin
        with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0150New do
        begin
          // ex: cliente = C10707745616 fornecedor = F10707745616
          COD_PART := Trim(DMSpedPisCofins.fdqryBloco0_Reg0150NOP_DESTINATARIO_REMETENTE.AsString + DMSpedPisCofins.fdqryBloco0_Reg0150DEST_CNPJ_CPF.AsString);
          NOME := DMSpedPisCofins.fdqryBloco0_Reg0150DEST_NOME.AsString;
          COD_PAIS := '1058';
          // Se for pessoa Juridica
          if (DMSpedPisCofins.fdqryBloco0_Reg0150DEST_TIPO_PESSOA.AsString = 'J') then
          begin
            CNPJ := DMSpedPisCofins.fdqryBloco0_Reg0150DEST_CNPJ_CPF.AsString;
            if (Trim(DMSpedPisCofins.fdqryBloco0_Reg0150DEST_IE_RG.AsString) <> 'ISENTO') then
              IE  := TGlobal.GetInstance.RemoveMascara(Trim(DMSpedPisCofins.fdqryBloco0_Reg0150DEST_IE_RG.AsString));
          end
          else
          if (DMSpedPisCofins.fdqryBloco0_Reg0150DEST_TIPO_PESSOA.AsString = 'F') then
            CPF := DMSpedPisCofins.fdqryBloco0_Reg0150DEST_CNPJ_CPF.AsString;
          COD_MUN := DMSpedPisCofins.fdqryBloco0_Reg0150DEST_COD_MUNICIPIO.AsInteger;
          SUFRAMA := '';
          ENDERECO := DMSpedPisCofins.fdqryBloco0_Reg0150DEST_ENDERECO.AsString;
          NUM := DMSpedPisCofins.fdqryBloco0_Reg0150DEST_NUMERO.AsString;
          COMPL := DMSpedPisCofins.fdqryBloco0_Reg0150DEST_COMPLEMENTO.AsString;
          BAIRRO := DMSpedPisCofins.fdqryBloco0_Reg0150DEST_BAIRRO.AsString;
        end;
      end;
      DMSpedPisCofins.fdqryBloco0_Reg0150.Next;
    end;
  except
    ShowMessage(DMSpedPisCofins.fdqryBloco0_Reg0150DEST_NOME.AsString);
  end;
  DMSpedPisCofins.fdqryBloco0_Reg0150.Close;
end;

procedure MontarRegistro0190();
begin
  // Reg 0190 - Este registro tem por objetivo descrever as unidades de medidas utilizadas no arquivo digital.
  // Abrir Query Reg 0190
  UClassSpedPisCofins.AbrirQueryBloco0_Reg0190(DMSpedPisCofins.fdqryBloco0_Reg0140EMP_ID.AsInteger);
  DMSpedPisCofins.fdqryBloco0_Reg0190.First;
  while not (DMSpedPisCofins.fdqryBloco0_Reg0190.Eof) do
  begin
    with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0190New do
    begin
      UNID := DMSpedPisCofins.fdqryBloco0_Reg0190UN_SIGLA.AsString;
      DESCR := DMSpedPisCofins.fdqryBloco0_Reg0190UN_DESCRICAO.AsString;
    end;
    DMSpedPisCofins.fdqryBloco0_Reg0190.Next
  end;
  DMSpedPisCofins.fdqryBloco0_Reg0190.Close;
end;

procedure MontarRegistro0200();
begin
  // Reg 0200 - Este registro tem por objetivo informar mercadorias, serviços, produtos
  // ou quaisquer outros itens concernentes às transações fiscais.
  // Abrir Query
  UClassSpedPisCofins.AbrirQueryBloco0_Reg0200(DMSpedPisCofins.fdqryBloco0_Reg0140EMP_ID.AsInteger);
  DMSpedPisCofins.fdqryBloco0_Reg0200.First;
  while not (DMSpedPisCofins.fdqryBloco0_Reg0200.Eof) do
  begin
    with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0200New do
    begin
      COD_ITEM      := DMSpedPisCofins.fdqryBloco0_Reg0200PRD_ID.AsString;
      DESCR_ITEM    := DMSpedPisCofins.fdqryBloco0_Reg0200PRD_DESCRICAO.AsString;
      COD_BARRA     := DMSpedPisCofins.fdqryBloco0_Reg0200PRD_COD_BARRAS.AsString;
      COD_ANT_ITEM  := '';
      UNID_INV      := DMSpedPisCofins.fdqryBloco0_Reg0200UN_SIGLA.AsString;
      TIPO_ITEM     := UclassSpedPisCofins.ConvTipoProduto(DMSpedPisCofins.fdqryBloco0_Reg0200PRDT_TIPO_PRODUTO.AsString);
      COD_NCM       := DMSpedPisCofins.fdqryBloco0_Reg0200NCM_CODIGO.AsString;
      EX_IPI        := '';
      COD_GEN       := DMSpedPisCofins.fdqryBloco0_Reg0200NCM_GENERO.AsString;
      COD_LST       := '';
      ALIQ_ICMS     := DMSpedPisCofins.fdqryBloco0_Reg0200PRDT_ICMS_ALIQ.AsCurrency;
    end;
    DMSpedPisCofins.fdqryBloco0_Reg0200.Next;
  end;
  DMSpedPisCofins.fdqryBloco0_Reg0200.Close;
end;

procedure MontarRegistro0400();
begin
  UClassSpedPisCofins.AbrirQueryBloco0_Reg0400(DMSpedPisCofins.fdqryBloco0_Reg0140EMP_ID.AsInteger);
  DMSpedPisCofins.fdqryBloco0_Reg0400.First;
  while not(DMSpedPisCofins.fdqryBloco0_Reg0400.Eof) do
  begin
    with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0400New do
    begin
      COD_NAT := DMSpedPisCofins.fdqryBloco0_Reg0400NOP_ID.AsString;
      DESCR_NAT := DMSpedPisCofins.fdqryBloco0_Reg0400NOP_DESCRICAO_NF.AsString;
    end;
    DMSpedPisCofins.fdqryBloco0_Reg0400.Next;
  end;
  DMSpedPisCofins.fdqryBloco0_Reg0400.Close;
end;

procedure MontarRegistro0500();
var
  vTabelaPlano : TPlanoContasContabil;
  i : Integer;
begin
  UClassSpedPisCofins.AbrirQueryBloco0_Reg0500(DMSpedPisCofins.fdqryBloco0_Reg0140EMP_ID.AsInteger);
  if (DMSpedPisCofins.fdqryBloco0_Reg0500.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdqryBloco0_Reg0500.First;
    while not(DMSpedPisCofins.fdqryBloco0_Reg0500.Eof) do
    begin
      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_0.Registro0500New do
      begin
        DT_ALT      := DMSpedPisCofins.fdqryBloco0_Reg0500SPCP_DT_ALT.AsDateTime;
        COD_NAT_CC  := StrToNaturezaConta(DMSpedPisCofins.fdqryBloco0_Reg0500SPCP_COD_NAT_CC.AsString);
        IND_CTA     := StrToIndCTA(DMSpedPisCofins.fdqryBloco0_Reg0500SPCP_IND_CTA.AsString);
        NIVEL       := DMSpedPisCofins.fdqryBloco0_Reg0500SPCP_NIVEL.AsString;
        NOME_CTA    := DMSpedPisCofins.fdqryBloco0_Reg0500SPCP_NOME_CTA.AsString;
        COD_CTA     := DMSpedPisCofins.fdqryBloco0_Reg0500SPCP_COD_CTA.AsString;
        COD_CTA_REF := DMSpedPisCofins.fdqryBloco0_Reg0500SPCP_COD_CTA_REF.AsString;
        CNPJ_EST    := DMSpedPisCofins.fdqryBloco0_Reg0500SPCP_CNPJ_EST.AsString;
      end;
      DMSpedPisCofins.fdqryBloco0_Reg0500.Next;
    end;
  end;
  DMSpedPisCofins.fdqryBloco0_Reg0500.Close;
end;

procedure BlocoA();
begin
  with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_A do
  begin
    with RegistroA001New do
    begin
       IND_MOV := imSemDados;
    end;
  end;
end;

procedure AbrirQueryBlocoC_RegC100(pEmpresa: integer);
begin
  DMSpedPisCofins.fdqryBlocoC_RegC100.Close;
  DMSpedPisCofins.fdqryBlocoC_RegC100.ParamByName('nf_empresa').AsInteger := pEmpresa;
  DMSpedPisCofins.fdqryBlocoC_RegC100.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedPisCofins.fdqryBlocoC_RegC100.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedPisCofins.fdqryBlocoC_RegC100.Open;
end;

procedure AbrirQueryBlocoC_RegC170(pEmpresa, pNotaId: integer); // Query cotém dados c175 também
begin
  DMSpedPisCofins.fdqryBlocoC_RegC170.Close;
  DMSpedPisCofins.fdqryBlocoC_RegC170.ParamByName('nfi_empresa').AsInteger := pEmpresa;
  DMSpedPisCofins.fdqryBlocoC_RegC170.ParamByName('nfi_nota_fiscal').AsInteger := pNotaId;
  DMSpedPisCofins.fdqryBlocoC_RegC170.Open;
end;

procedure AbrirQueryBlocoC_RegC175(pEmpresa, pNotaId: integer); // Query cotém dados c175 também
begin
  DMSpedPisCofins.fdqryBlocoC_RegC175.Close;
  DMSpedPisCofins.fdqryBlocoC_RegC175.ParamByName('nfi_empresa').AsInteger := pEmpresa;
  DMSpedPisCofins.fdqryBlocoC_RegC175.ParamByName('nfi_nota_fiscal').AsInteger := pNotaId;
  DMSpedPisCofins.fdqryBlocoC_RegC175.Open;
end;

procedure AbrirQueryBlocoC_RegC190(pEmpresa, pNotaId: integer);
begin
  DMSpedPisCofins.fdqryBlocoC_RegC190.Close;
  DMSpedPisCofins.fdqryBlocoC_RegC190.ParamByName('nfi_empresa').AsInteger := pEmpresa;
  DMSpedPisCofins.fdqryBlocoC_RegC190.ParamByName('nfi_nota_fiscal').AsInteger := pNotaId;
  DMSpedPisCofins.fdqryBlocoC_RegC190.Open;
end;

procedure AbrirQueryBlocoC_RegC400(pEmpresa: Integer);
begin
  DMSpedPisCofins.fdqryBlocoC_RegC400.Close;
  DMSpedPisCofins.fdqryBlocoC_RegC400.ParamByName('rdz_empresa').AsInteger := pEmpresa;
  DMSpedPisCofins.fdqryBlocoC_RegC400.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedPisCofins.fdqryBlocoC_RegC400.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedPisCofins.fdqryBlocoC_RegC400.Open;
//
//  DMSpedPisCofins.fdqryBlocoC_RegC400.Close;
//  DMSpedPisCofins.fdqryBlocoC_RegC400.ParamByName('ecf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMSpedPisCofins.fdqryBlocoC_RegC400.Open;
end;

procedure AbrirQueryBlocoC_RegC405(pEmpresa, pECF: Integer);
begin
  DMSpedPisCofins.fdqryBlocoC_RegC405.Close;
  DMSpedPisCofins.fdqryBlocoC_RegC405.ParamByName('rdz_empresa').AsInteger := pEmpresa;
  DMSpedPisCofins.fdqryBlocoC_RegC405.ParamByName('rdz_ecf').AsInteger := pECF;
  DMSpedPisCofins.fdqryBlocoC_RegC405.ParamByName('data_inicial').AsDate := vDtInicial;
  DMSpedPisCofins.fdqryBlocoC_RegC405.ParamByName('data_final').AsDate := vDtFinal;
  DMSpedPisCofins.fdqryBlocoC_RegC405.Open;
end;

procedure AbrirQueryBlocoC_RegC481(pEmpresa, pECF: Integer; pData: TDate);
begin
  DMSpedPisCofins.fdqryBlocoC_RegC481.Close;
  DMSpedPisCofins.fdqryBlocoC_RegC481.ParamByName('rdz_empresa').AsInteger := pEmpresa;
  DMSpedPisCofins.fdqryBlocoC_RegC481.ParamByName('rdz_ecf').AsInteger := pECF;
  DMSpedPisCofins.fdqryBlocoC_RegC481.ParamByName('cfi_dt_emissao').AsDate := pData;
  DMSpedPisCofins.fdqryBlocoC_RegC481.Open;
end;

procedure AbrirQueryBlocoC_RegC485(pEmpresa, pECF: Integer; pData: TDate);
begin
  DMSpedPisCofins.fdqryBlocoC_RegC485.Close;
  DMSpedPisCofins.fdqryBlocoC_RegC485.ParamByName('rdz_empresa').AsInteger := pEmpresa;
  DMSpedPisCofins.fdqryBlocoC_RegC485.ParamByName('rdz_ecf').AsInteger := pECF;
  DMSpedPisCofins.fdqryBlocoC_RegC485.ParamByName('cfi_dt_emissao').AsDate := pData;
  DMSpedPisCofins.fdqryBlocoC_RegC485.Open;
end;

procedure BlocoC();
begin
  with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_C do
  begin
    //C010 - Identificação do Estabelecimento mesma query 0140
    UClassSpedPisCofins.AbrirQueryBloco0_Reg0140;
    DMSpedPisCofins.fdqryBloco0_Reg0140.First;
    while not (DMSpedPisCofins.fdqryBloco0_Reg0140.Eof) do
    begin
      // BLOCO C: DOCUMENTOS FISCAIS I - MERCADORIAS (ICMS/IPI)
      //  REGISTRO C001: ABERTURA DO BLOCO C
      UClassSpedPisCofins.MontarRegistroC001(DMSpedPisCofins.fdqryBloco0_Reg0140EMP_ID.AsInteger);
      // REGISTRO C010: IDENTIFICACAO DO ESTABELECIMENTO
       UClassSpedPisCofins.MontarRegistroC010();
      // REGISTRO C100: NOTA FISCAL (CÓDIGO 01), NOTA FISCAL AVULSA (CÓDIGO 1B),
      // NOTA FISCAL DE PRODUTOR (CÓDIGO 04), NF-e (CÓDIGO 55) e NFC-e (CÓDIGO 65).
      UClassSpedPisCofins.MontarRegistroC100(DMSpedPisCofins.fdqryBloco0_Reg0140EMP_ID.AsInteger);
      // Registro C400: Impressoras fiscais autorizadas na empresa. Modelo 2D (Cupom Fiscal).
      UClassSpedPisCofins.MontarRegistroC400(DMSpedPisCofins.fdqryBloco0_Reg0140EMP_ID.AsInteger);
      // Proxima empresa
      DMSpedPisCofins.fdqryBloco0_Reg0140.Next;
    end;
  end;
  DMSpedPisCofins.fdqryBloco0_Reg0140.Close;
end;

procedure MontarRegistroC001(pEmpresa: Integer);
begin
  with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_C.RegistroC001New do
  begin
    // c100 - Cabeçalho NFe
    UClassSpedPisCofins.AbrirQueryBlocoC_RegC100(pEmpresa);

    // c400 - Cupom Fiscal
    UClassSpedPisCofins.AbrirQueryBlocoC_RegC400(pEmpresa);

    // Se query estiver com ou sem registros
    if ((DMSpedPisCofins.fdqryBlocoC_RegC100.RecordCount + DMSpedPisCofins.fdqryBlocoC_RegC400.RecordCount) > 0) then
      IND_MOV := imComDados
    else
      IND_MOV := imSemDados;
  end;
end;

procedure MontarRegistroC010();
begin
  with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_C.RegistroC010New do
  begin
    CNPJ := DMSpedPisCofins.fdqryBloco0_Reg0140EMP_CNPJ.AsString;;
    IND_ESCRI := IndEscriIndividualizado;
  end;
end;

procedure MontarRegistroC100(pEmpresa: Integer);
begin
  //Inserir Notas...
  //Este registro deve ser gerado para cada documento fiscal código 01, 1B, 04 e 55, registrando a entrada ou saída de
  //produtos ou outras situações que envolvam a emissão dos documentos fiscais mencionados, representativos de receitas
  //auferidas, tributadas ou não pelo PIS/Pasep ou pela Cofins, bem como de operações de aquisições e/ou devoluções com
  //direito a crédito da não cumulatividade.
  // c100 - Cabeçalho NFe
  UClassSpedPisCofins.AbrirQueryBlocoC_RegC100(pEmpresa);
  DMSpedPisCofins.fdqryBlocoC_RegC100.First;
  while not(DMSpedPisCofins.fdqryBlocoC_RegC100.Eof) do
  begin
    //Este registro deve ser gerado para cada documento fiscal código 01, 1B, 04, 55 e 65, conforme item 4.1.1 do Ato
    //COTEPE/ICMS nº 09, de 18 de abril de 2008, registrando a entrada ou saída de produtos ou outras situações que envolvam
    //a emissão dos documentos fiscais mencionados
    with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_C.RegistroC100New do
    begin
      IND_EMIT := TGlobal.GetInstance.iif(DMSpedPisCofins.fdqryBlocoC_RegC100NOP_EMITIR_RECEBER.AsString = 'E', edEmissaoPropria, edTerceiros);
      IND_OPER := TGlobal.GetInstance.iif(DMSpedPisCofins.fdqryBlocoC_RegC100NOP_TIPO.AsString = 'S', tpSaidaPrestacao, tpEntradaAquisicao);
      COD_MOD  := DMSpedPisCofins.fdqryBlocoC_RegC100NF_MODELO.AsString;
      COD_SIT  := UClassSpedPisCofins.ConvCodSituacao(DMSpedPisCofins.fdqryBlocoC_RegC100NF_STATUS.AsString);
      SER      := DMSpedPisCofins.fdqryBlocoC_RegC100NF_SERIE.AsString;
      NUM_DOC  := DMSpedPisCofins.fdqryBlocoC_RegC100NF_NUMERO.AsString;

      if (DMSpedPisCofins.fdqryBlocoC_RegC100NF_NUMERO.AsString = '24910') then
        Sleep(10);

      if ((DMSpedPisCofins.fdqryBlocoC_RegC100NF_MODELO.AsString = '55')or
         (DMSpedPisCofins.fdqryBlocoC_RegC100NF_MODELO.AsString = '65'))
      then
        CHV_NFE  := DMSpedPisCofins.fdqryBlocoC_RegC100NFE_CHAVE_ACESSO.AsString;

      if not(Trim(DMSpedPisCofins.fdqryBlocoC_RegC100DEST_CNPJ_CPF.AsString) = EmptyStr) then
        COD_PART := Trim(DMSpedPisCofins.fdqryBlocoC_RegC100NOP_DESTINATARIO_REMETENTE.AsString + DMSpedPisCofins.fdqryBlocoC_RegC100DEST_CNPJ_CPF.AsString);

      DT_DOC   := TGlobal.GetInstance.iif(DMSpedPisCofins.fdqryBlocoC_RegC100NOP_EMITIR_RECEBER.AsString = 'E', DMSpedPisCofins.fdqryBlocoC_RegC100NF_DT_EMISSAO.AsDateTime, DMSpedPisCofins.fdqryBlocoC_RegC100NF_DATA_SAIDA.AsDateTime);
      DT_E_S   := TGlobal.GetInstance.iif(DMSpedPisCofins.fdqryBlocoC_RegC100NOP_EMITIR_RECEBER.AsString = 'E', DMSpedPisCofins.fdqryBlocoC_RegC100NF_DATA_SAIDA.AsDateTime, DMSpedPisCofins.fdqryBlocoC_RegC100NF_DT_EMISSAO.AsDateTime);;

      if (DMSpedPisCofins.fdqryBlocoC_RegC100NF_MODELO.AsString = '65')  then
      begin
        VL_MERC := DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_PRODUTOS.AsCurrency;

        VL_DOC := (DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_PRODUTOS.AsCurrency +
                   DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_ST.AsCurrency +
                   DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_DESPESAS.AsCurrency +
                   DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_IPI.AsCurrency) -
                   DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_DESCONTO.AsCurrency;
      end
      else
      begin
        VL_MERC  := DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_PRODUTOS.AsCurrency;

        VL_DOC := (DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_PRODUTOS.AsCurrency +
                   DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_ST.AsCurrency +
                   DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_IPI.AsCurrency) -
                   DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_DESCONTO.AsCurrency;
      end;


      IND_PGTO := UClassSpedPisCofins.ConvTipoPag(DMSpedPisCofins.fdqryBlocoC_RegC100NOP_GERA_FINANCEIRO.AsString,
                                                  DMSpedPisCofins.fdqryBlocoC_RegC100FPG_ENTRADA.AsString,
                                                  DMSpedPisCofins.fdqryBlocoC_RegC100FPG_NR_PARCELAS.AsInteger);

      VL_DESC := DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_DESCONTO.AsCurrency;
      VL_ABAT_NT := 0;

      IND_FRT        := TACBrTipoFrete(DMSpedPisCofins.fdqryBlocoC_RegC100NF_TIPO_FRETE.AsInteger);
      VL_FRT         := DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_FRETE.AsCurrency;
      VL_SEG         := DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_SEGURO.AsCurrency;
      VL_OUT_DA      := DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_DESPESAS.AsCurrency;;
      VL_BC_ICMS_ST  := DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_BC_ST.AsCurrency;
      VL_ICMS_ST     := DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_ST.AsCurrency;
      VL_IPI         := DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_IPI.AsCurrency;

      vValorPis := 0;
      vValorCofins := 0;
      vValorBCIcms := 0;
      vValorIcms := 0;

      // Se NF-e Cancelada, Denegada, ou Inutilizada não informa itens
      // Nota emitida não informar itens
      if not (UClassSpedPisCofins.ConvCodSituacao(DMSpedPisCofins.fdqryBlocoC_RegC100NF_STATUS.AsString) in [sdfCancelado, sdfExtCancelado, sdfDenegado, sdfInutilizado]) then
      begin
        //if (DMSpedPisCofins.fdqryBlocoC_RegC100NOP_EMITIR_RECEBER.AsString = 'E') then
        if (DMSpedPisCofins.fdqryBlocoC_RegC100NF_MODELO.AsString <> '65') then
          UClassSpedPisCofins.MontarRegistroC170(pEmpresa,
                                                 DMSpedPisCofins.fdqryBlocoC_RegC100NF_ID.AsInteger)
        else
          UClassSpedPisCofins.MontarRegistroC175(pEmpresa,
                                                 DMSpedPisCofins.fdqryBlocoC_RegC100NF_ID.AsInteger);
      end;

      VL_BC_ICMS     := vValorBCIcms; //DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_BC_ICMS.AsCurrency;
      VL_ICMS        := vValorIcms; //DMSpedPisCofins.fdqryBlocoC_RegC100NF_VALOR_ICMS.AsCurrency;
      VL_PIS         := vValorPis;
      VL_COFINS      := vValorCofins;
      VL_PIS_ST      := 0;   // Verificar
      VL_COFINS_ST   := 0;   // Verificar

    end;
    DMSpedPisCofins.fdqryBlocoC_RegC100.Next;
  end;
  DMSpedPisCofins.fdqryBlocoC_RegC100.Close;
end;

procedure MontarRegistroC170(pEmpresa, pNotaId: Integer);
var
  vBaseCalc: Currency;
begin
  //c170 - Itens NFe
  UClassSpedPisCofins.AbrirQueryBlocoC_RegC170(pEmpresa, pNotaId);
  DMSpedPisCofins.fdqryBlocoC_RegC170.First;
  vBaseCalc := 0;
  while not(DMSpedPisCofins.fdqryBlocoC_RegC170.Eof) do
  begin
    //Registro obrigatório para discriminar os itens da nota fiscal (mercadorias e/ou serviços constantes em notas
    //conjugadas), inclusive em operações de entrada de mercadorias acompanhadas de Nota Fiscal Eletrônica (NF-e) de emissão
    //de terceiros
    with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_C.RegistroC170New do //Inicio Adicionar os Itens:
    begin
      NUM_ITEM := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_SEQUENCIA.AsString;
      COD_ITEM := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_PRODUTO.AsString;
      DESCR_COMPL := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_DESCRICAO.AsString;
      QTD         := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_QUANTIDADE.AsCurrency;
      UNID        := DMSpedPisCofins.fdqryBlocoC_RegC170UN_SIGLA.AsString;
      VL_ITEM     := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_VALOR_SUB_TOTAL.AsCurrency;
      VL_DESC     := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_VALOR_DESCONTO.AsCurrency;
      IND_MOV     := mfSim;   // VERIFICAR

      if (DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_CSOSN.AsString <> EmptyStr) then
        CST_ICMS   := StrToCstIcms(DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_CSOSN.AsString)
      else
      if (DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString <> EmptyStr) then
      begin
        if (Length(DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString) = 3) then
          CST_ICMS   := StrToCstIcms(Copy(DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString, 2, 3))
        else
          CST_ICMS   := StrToCstIcms(DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_CST.AsString);
      end;

      CFOP          := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_CFOP.AsString;
      COD_NAT       := DMSpedPisCofins.fdqryBlocoC_RegC170NF_NATUREZA_OPERACAO.AsString;

      if ((DMSpedPisCofins.fdqryBlocoC_RegC170NFI_CFOP.AsString = '5929') or
         (DMSpedPisCofins.fdqryBlocoC_RegC170NFI_CFOP.AsString = '6929'))
      then
      begin
        VL_BC_ICMS    := 0;
        ALIQ_ICMS     := 0;
        VL_ICMS       := 0;
        VL_BC_ICMS_ST := 0;
        vValorBCIcms := vValorBCIcms + 0;
        vValorIcms := vValorIcms + 0;
      end
      else
      begin
        VL_BC_ICMS    := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_BC.AsCurrency;
        ALIQ_ICMS     := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
        VL_ICMS       := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_VALOR.AsCurrency;
        vValorBCIcms := vValorBCIcms + DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_BC.AsCurrency;
        vValorIcms := vValorIcms + DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_VALOR.AsCurrency;
      end;

      VL_BC_ICMS_ST := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_ST_BC.AsCurrency;
      ALIQ_ST       := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_ALIQ.AsCurrency;
      VL_ICMS_ST    := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_ST_VALOR.AsCurrency;
      IND_APUR      := iaMensal;
      CST_IPI       := StrToCstIpi(DMSpedPisCofins.fdqryBlocoC_RegC170NFI_IPI_CST.AsString);
      VL_BC_IPI     := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_VALOR_SUB_TOTAL.AsCurrency;
      ALIQ_IPI      := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_IPI_ALIQ.AsCurrency;
      VL_IPI        := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_IPI_VALOR.AsCurrency;

      if (DMSpedPisCofins.fdqryBlocoC_RegC100NF_ENTRADA_SAIDA.AsString = 'E') then
      begin
        if (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_ENT.AsString = '04') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_ENT.AsString = '05') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_ENT.AsString = '06') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_ENT.AsString = '07') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_ENT.AsString = '08') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_ENT.AsString = '70') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_ENT.AsString = '71') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_ENT.AsString = '72') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_ENT.AsString = '73') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_ENT.AsString = '74')
        then
          VL_BC_PIS := 0
        else
          VL_BC_PIS := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_VALOR_SUB_TOTAL.AsVariant;

        CST_PIS       := StrToCstPis(DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_ENT.AsString);
        ALIQ_PIS_PERC := DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_ALIQ_ENT.AsVariant;
        VL_PIS        := TGlobal.GetInstance.Arredondar(((DMSpedPisCofins.fdqryBlocoC_RegC170NFI_VALOR_SUB_TOTAL.AsCurrency * DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_ALIQ_ENT.AsCurrency) / 100) ,2);
        vValorPis     := vValorPis + TGlobal.GetInstance.Arredondar(((DMSpedPisCofins.fdqryBlocoC_RegC170NFI_VALOR_SUB_TOTAL.AsCurrency * DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_ALIQ_ENT.AsCurrency) / 100) ,2);

        if (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_ENT.AsString = '04') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_ENT.AsString = '05') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_ENT.AsString = '06') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_ENT.AsString = '07') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_ENT.AsString = '08') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_ENT.AsString = '70') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_ENT.AsString = '71') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_ENT.AsString = '72') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_ENT.AsString = '73') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_ENT.AsString = '74')
        then
          VL_BC_COFINS := 0
        else
          VL_BC_COFINS := DMSpedPisCofins.fdqryBlocoC_RegC170NFI_VALOR_SUB_TOTAL.AsVariant;

        CST_COFINS       := StrToCstCofins(DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_ENT.AsString);
        ALIQ_COFINS_PERC := DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_ALIQ_ENT.AsVariant;
        VL_COFINS        := TGlobal.GetInstance.Arredondar(((DMSpedPisCofins.fdqryBlocoC_RegC170NFI_VALOR_SUB_TOTAL.AsCurrency * DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_ALIQ_ENT.AsCurrency) / 100) ,2);
        vValorCofins     := vValorCofins + TGlobal.GetInstance.Arredondar(((DMSpedPisCofins.fdqryBlocoC_RegC170NFI_VALOR_SUB_TOTAL.AsCurrency * DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_ALIQ_ENT.AsCurrency) / 100) ,2);
      end
      else
      begin
        if ((DMSpedPisCofins.fdqryBlocoC_RegC170NFI_CFOP.AsString = '5929') or
           (DMSpedPisCofins.fdqryBlocoC_RegC170NFI_CFOP.AsString = '6929'))
        then
        begin
          VL_BC_PIS := 0;
          CST_PIS       := StrToCstPis('49');
          ALIQ_PIS_PERC := 0;
          VL_PIS        := 0;
          vValorPis     := 0;

          VL_BC_COFINS := 0;
          CST_COFINS       := StrToCstCofins('49');
          ALIQ_COFINS_PERC := 0;
          VL_COFINS        := 0;
          vValorCofins     := 0;
        end
        else
        begin
          if (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_SAI.AsString = '04') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_SAI.AsString = '05') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_SAI.AsString = '06') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_SAI.AsString = '07') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_SAI.AsString = '08') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_SAI.AsString = '70') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_SAI.AsString = '71') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_SAI.AsString = '72') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_SAI.AsString = '73') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_SAI.AsString = '74')
          then
          begin
            VL_BC_PIS := 0;
            vBaseCalc := (DMSpedPisCofins.fdqryBlocoC_RegC170NFI_VALOR_SUB_TOTAL.AsCurrency -
                          DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_VALOR.AsCurrency);
          end
          else
          begin
            vBaseCalc := (DMSpedPisCofins.fdqryBlocoC_RegC170NFI_VALOR_SUB_TOTAL.AsCurrency -
                          DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_VALOR.AsCurrency);


            VL_BC_PIS := vBaseCalc;
          end;

          CST_PIS       := StrToCstPis(DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_CST_SAI.AsString);
          ALIQ_PIS_PERC := DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_ALIQ_SAI.AsVariant;
          VL_PIS        := TGlobal.GetInstance.Arredondar(((vBaseCalc * DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_ALIQ_SAI.AsCurrency) / 100) ,2);
          vValorPis     := vValorPis + TGlobal.GetInstance.Arredondar(((vBaseCalc * DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_PIS_ALIQ_SAI.AsCurrency) / 100) ,2);

          if (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_SAI.AsString = '04') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_SAI.AsString = '05') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_SAI.AsString = '06') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_SAI.AsString = '07') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_SAI.AsString = '08') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_SAI.AsString = '70') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_SAI.AsString = '71') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_SAI.AsString = '72') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_SAI.AsString = '73') or
             (DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_SAI.AsString = '74')
          then
          begin
            vBaseCalc := 0;
            VL_BC_COFINS := 0;
          end
          else
          begin
             vBaseCalc := (DMSpedPisCofins.fdqryBlocoC_RegC170NFI_VALOR_SUB_TOTAL.AsCurrency -
                           DMSpedPisCofins.fdqryBlocoC_RegC170NFI_ICMS_VALOR.AsCurrency);

            VL_BC_COFINS := vBaseCalc;
          end;

          CST_COFINS       := StrToCstCofins(DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_CST_SAI.AsString);
          ALIQ_COFINS_PERC := DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_ALIQ_SAI.AsVariant;
          VL_COFINS        := TGlobal.GetInstance.Arredondar(((vBaseCalc * DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_ALIQ_SAI.AsCurrency) / 100) ,2);
          vValorCofins     := vValorCofins + TGlobal.GetInstance.Arredondar(((vBaseCalc * DMSpedPisCofins.fdqryBlocoC_RegC170PRDT_CONFINS_ALIQ_SAI.AsCurrency) / 100) ,2);
        end;
      end;

      If (DMSpedPisCofins.fdqryBlocoC_RegC100DEST_PESSOA.AsString = 'F') and
         (DMSpedPisCofins.fdqryBlocoC_RegC170NFI_CFOP.AsString = '1910') And
         (DMSpedPisCofins.fdqryBlocoC_RegC170NFI_CFOP.AsString = '2910') And
         (DMSpedPisCofins.fdqryBlocoC_RegC170NFI_CFOP.AsString = '1949') And
         (DMSpedPisCofins.fdqryBlocoC_RegC170NFI_CFOP.AsString = '2949') And
         (DMSpedPisCofins.fdqryBlocoC_RegC170NFI_CFOP.AsString = '1902') And
         (DMSpedPisCofins.fdqryBlocoC_RegC170NFI_CFOP.AsString = '2902')
      Then
      begin
        VL_BC_PIS     := 0;
        CST_PIS       := StrToCstPis('70');
        ALIQ_PIS_PERC := 0;
        VL_PIS        := 0;
        vValorPis     := vValorPis + 0;

        VL_BC_COFINS     := 0;
        CST_COFINS       := StrToCstCofins('70');
        ALIQ_COFINS_PERC := 0;
        VL_COFINS        := 0;
        vValorCofins     := vValorCofins + 0;
      end;

      If (DMSpedPisCofins.fdqryBlocoC_RegC100DEST_REGIME.AsString = 'P') then
      begin
        VL_BC_PIS     := 0;
        CST_PIS       := StrToCstPis('70');
        ALIQ_PIS_PERC := 0;
        VL_PIS        := 0;
        vValorPis     := vValorPis + 0;

        VL_BC_COFINS     := 0;
        CST_COFINS       := StrToCstCofins('70');
        ALIQ_COFINS_PERC := 0;
        VL_COFINS        := 0;
        vValorCofins     := vValorCofins + 0;
      end;

      if (DMSpedPisCofins.fdqryBlocoC_RegC100NOP_EMITIR_RECEBER.AsString = 'E') then
        COD_CTA := DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_NFE_EMITIDA.AsString
      else
        COD_CTA := DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_NFE_RECEBIDA.AsString;

    end;
    DMSpedPisCofins.fdqryBlocoC_RegC170.Next;
  end;
  DMSpedPisCofins.fdqryBlocoC_RegC170.Close;
end;

procedure MontarRegistroC175(pEmpresa, pNotaId: Integer);
var
  vBaseCalcP, vBaseCalcC: Currency;
begin
  //c175 - Itens NFCe
  UClassSpedPisCofins.AbrirQueryBlocoC_RegC175(pEmpresa, pNotaId);
  DMSpedPisCofins.fdqryBlocoC_RegC175.First;
  while not(DMSpedPisCofins.fdqryBlocoC_RegC175.Eof) do
  begin
    //Registro obrigatório para discriminar os itens da nota fiscal (mercadorias e/ou serviços constantes em notas
    //conjugadas), inclusive em operações de entrada de mercadorias acompanhadas de Nota Fiscal Eletrônica (NF-e) de emissão
    //de terceiros

    vBaseCalcP := 0;
    vBaseCalcC := 0;

    if (DMSpedPisCofins.fdqryBlocoC_RegC175VL_BC_PIS.AsCurrency > 0) then
      vBaseCalcP := (DMSpedPisCofins.fdqryBlocoC_RegC175VL_BC_PIS.AsCurrency -
                    DMSpedPisCofins.fdqryBlocoC_RegC175VL_ICMS_VALOR.AsCurrency);

    if (DMSpedPisCofins.fdqryBlocoC_RegC175VL_BC_COFINS.AsCurrency > 0) then
      vBaseCalcC := (DMSpedPisCofins.fdqryBlocoC_RegC175VL_BC_COFINS.AsCurrency -
                    DMSpedPisCofins.fdqryBlocoC_RegC175VL_ICMS_VALOR.AsCurrency);


    with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_C.RegistroC175New do //Inicio Adicionar os Itens:
    begin
      CFOP         := DMSpedPisCofins.fdqryBlocoC_RegC175CFOP.AsString;
      VL_OPR       := DMSpedPisCofins.fdqryBlocoC_RegC175VL_OPR.AsCurrency;
      VL_DESC      := DMSpedPisCofins.fdqryBlocoC_RegC175VL_DESC.AsCurrency;

      CST_PIS      := StrToCstPis(DMSpedPisCofins.fdqryBlocoC_RegC175CST_PIS.AsString);

      VL_BC_PIS    := vBaseCalcP;
      ALIQ_PIS     := DMSpedPisCofins.fdqryBlocoC_RegC175ALIQ_PIS.AsCurrency;
      VL_PIS       := TGlobal.GetInstance.Arredondar((vBaseCalcP * DMSpedPisCofins.fdqryBlocoC_RegC175ALIQ_PIS.AsCurrency) / 100,2);
      vValorPis    := vValorPis + TGlobal.GetInstance.Arredondar((vBaseCalcP * DMSpedPisCofins.fdqryBlocoC_RegC175ALIQ_PIS.AsCurrency) / 100,2);

      CST_COFINS   := StrToCstCofins(DMSpedPisCofins.fdqryBlocoC_RegC175CST_COFINS.AsString);

      VL_BC_COFINS    := vBaseCalcC;
      ALIQ_COFINS     := DMSpedPisCofins.fdqryBlocoC_RegC175ALIQ_COFINS.AsCurrency;
      VL_COFINS       := TGlobal.GetInstance.Arredondar((vBaseCalcC * DMSpedPisCofins.fdqryBlocoC_RegC175ALIQ_COFINS.AsCurrency) / 100,2);
      vValorCofins     := vValorCofins + TGlobal.GetInstance.Arredondar((vBaseCalcC * DMSpedPisCofins.fdqryBlocoC_RegC175ALIQ_COFINS.AsCurrency) / 100,2);

      if (DMSpedPisCofins.fdqryBlocoC_RegC100NOP_EMITIR_RECEBER.AsString = 'E') then
        COD_CTA := DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_NFE_EMITIDA.AsString
      else
        COD_CTA := DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_NFE_RECEBIDA.AsString;

    end;
    DMSpedPisCofins.fdqryBlocoC_RegC175.Next;
  end;
  DMSpedPisCofins.fdqryBlocoC_RegC175.Close;
end;

procedure MontarRegistroC400(pEmpresa: Integer);
begin
  //C400 - REGISTRO REFERENTE A ECF
  UClassSpedPisCofins.AbrirQueryBlocoC_RegC400(pEmpresa);
  DMSpedPisCofins.fdqryBlocoC_RegC400.First;
  while not(DMSpedPisCofins.fdqryBlocoC_RegC400.Eof) do
  begin
    with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_C.RegistroC400New  do
    begin
      ECF_MOD := StrToModeloImpressora(DMSpedPisCofins.fdqryBlocoC_RegC400ECF_MODELO.AsInteger);
      COD_MOD := '2D';
      ECF_FAB := DMSpedPisCofins.fdqryBlocoC_RegC400ECF_NUMERO_SERIE.AsString;
      ECF_CX  := DMSpedPisCofins.fdqryBlocoC_RegC400ECF_NUMERO_CX.AsInteger;
    end;
    //REGISTRO C405: REDUÇÃO Z (CÓDIGOS 02 e 2D)
    UClassSpedPisCofins.MontarRegistroC405(pEmpresa, DMSpedPisCofins.fdqryBlocoC_RegC400RDZ_ECF.AsInteger);
    DMSpedPisCofins.fdqryBlocoC_RegC400.Next;
  end;
  DMSpedPisCofins.fdqryBlocoC_RegC400.Close;
end;

procedure MontarRegistroC405(pEmpresa, pECF: integer);
begin
  UClassSpedPisCofins.AbrirQueryBlocoC_RegC405(pEmpresa, pECF);
  DMSpedPisCofins.fdqryBlocoC_RegC405.First;
  while not(DMSpedPisCofins.fdqryBlocoC_RegC405.Eof) do
  begin
    //REGISTRO C405: REDUÇÃO Z (CÓDIGOS 02 e 2D)
    with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_C.RegistroC405New do
    begin
      DT_DOC      := DMSpedPisCofins.fdqryBlocoC_RegC405RDZ_DATA_MOVIMENTO.AsDateTime;
      CRO         := DMSpedPisCofins.fdqryBlocoC_RegC405RDZ_CRO.AsInteger;
      CRZ         := DMSpedPisCofins.fdqryBlocoC_RegC405RDZ_CRZ.AsInteger;
      NUM_COO_FIN := DMSpedPisCofins.fdqryBlocoC_RegC405RDZ_COO.AsInteger;
      GT_FIN      := DMSpedPisCofins.fdqryBlocoC_RegC405RDZ_GRANDE_TOTAL.AsCurrency;
      VL_BRT      := DMSpedPisCofins.fdqryBlocoC_RegC405RDZ_VENDA_BRUTA.AsCurrency;
    end;
    //REGISTRO C481: RESUMO DIÁRIO DE DOCUMENTOS EMITIDOS POR ECF – PIS/PASEP
    UClassSpedPisCofins.MontarRegistroC481(pEmpresa, pECF, DMSpedPisCofins.fdqryBlocoC_RegC405RDZ_DATA_MOVIMENTO.AsDateTime);
    //REGISTRO C485: RESUMO DIÁRIO DE DOCUMENTOS EMITIDOS POR ECF – COFINS
    UClassSpedPisCofins.MontarRegistroC485(pEmpresa, pECF, DMSpedPisCofins.fdqryBlocoC_RegC405RDZ_DATA_MOVIMENTO.AsDateTime);
    DMSpedPisCofins.fdqryBlocoC_RegC405.Next;
  end;
  DMSpedPisCofins.fdqryBlocoC_RegC405.Close;
end;

procedure MontarRegistroC481(pEmpresa, pECF: Integer; pData: TDate);
begin
   UClassSpedPisCofins.AbrirQueryBlocoC_RegC481(pEmpresa, pECF, pData);
   DMSpedPisCofins.fdqryBlocoC_RegC481.First;
   while not(DMSpedPisCofins.fdqryBlocoC_RegC481.Eof) do
   begin
     //REGISTRO C481: RESUMO DIÁRIO DE DOCUMENTOS EMITIDOS POR ECF – PIS/PASEP
     // (CÓDIGOS 02 e 2D)
     with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_C.RegistroC481New do
     begin
       //Exemplo com valores não nulos
       CST_PIS        := StrToCstPis(DMSpedPisCofins.fdqryBlocoC_RegC481PRDT_PIS_CST_SAI.AsString);
       VL_ITEM        := DMSpedPisCofins.fdqryBlocoC_RegC481TOTAL_ITEM.AsCurrency;

       if (DMSpedPisCofins.fdqryBlocoC_RegC481PRDT_PIS_CST_SAI.AsString = '04') or
          (DMSpedPisCofins.fdqryBlocoC_RegC481PRDT_PIS_CST_SAI.AsString = '05') or
          (DMSpedPisCofins.fdqryBlocoC_RegC481PRDT_PIS_CST_SAI.AsString = '06') or
          (DMSpedPisCofins.fdqryBlocoC_RegC481PRDT_PIS_CST_SAI.AsString = '07') or
          (DMSpedPisCofins.fdqryBlocoC_RegC481PRDT_PIS_CST_SAI.AsString = '08') or
          (DMSpedPisCofins.fdqryBlocoC_RegC481PRDT_PIS_CST_SAI.AsString = '70') or
          (DMSpedPisCofins.fdqryBlocoC_RegC481PRDT_PIS_CST_SAI.AsString = '71') or
          (DMSpedPisCofins.fdqryBlocoC_RegC481PRDT_PIS_CST_SAI.AsString = '72') or
          (DMSpedPisCofins.fdqryBlocoC_RegC481PRDT_PIS_CST_SAI.AsString = '73') or
          (DMSpedPisCofins.fdqryBlocoC_RegC481PRDT_PIS_CST_SAI.AsString = '74')
       then
         VL_BC_PIS := 0
       else
         VL_BC_PIS := DMSpedPisCofins.fdqryBlocoC_RegC481TOTAL_ITEM.AsVariant;

       ALIQ_PIS       := DMSpedPisCofins.fdqryBlocoC_RegC481PRDT_PIS_ALIQ_SAI.AsVariant;
       VL_PIS         := DMSpedPisCofins.fdqryBlocoC_RegC481TOTAL_PIS.AsVariant;
       COD_ITEM       := DMSpedPisCofins.fdqryBlocoC_RegC481CFII_PRODUTO.AsString;
       COD_CTA        := DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_PIS_VENDA.AsString;
     end;
     DMSpedPisCofins.fdqryBlocoC_RegC481.Next;
   end;
   DMSpedPisCofins.fdqryBlocoC_RegC481.Close;
end;

procedure MontarRegistroC485(pEmpresa, pECF: Integer; pData: TDate);
begin
  UClassSpedPisCofins.AbrirQueryBlocoC_RegC485(pEmpresa, pECF, pData);
  DMSpedPisCofins.fdqryBlocoC_RegC485.First;
  while not(DMSpedPisCofins.fdqryBlocoC_RegC485.Eof) do
  begin
    //REGISTRO C485: RESUMO DIÁRIO DE DOCUMENTOS EMITIDOS POR ECF – COFINS
    // (CÓDIGOS 02 e 2D)
    with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_C.RegistroC485New do
    begin
      //Exemplo com valores não nulos
      CST_COFINS        := StrToCstCofins(DMSpedPisCofins.fdqryBlocoC_RegC485PRDT_CONFINS_CST_SAI.AsString);
      VL_ITEM           := DMSpedPisCofins.fdqryBlocoC_RegC485TOTAL_ITEM.AsCurrency;

      if (DMSpedPisCofins.fdqryBlocoC_RegC485PRDT_CONFINS_CST_SAI.AsString = '04') or
         (DMSpedPisCofins.fdqryBlocoC_RegC485PRDT_CONFINS_CST_SAI.AsString = '05') or
         (DMSpedPisCofins.fdqryBlocoC_RegC485PRDT_CONFINS_CST_SAI.AsString = '06') or
         (DMSpedPisCofins.fdqryBlocoC_RegC485PRDT_CONFINS_CST_SAI.AsString = '07') or
         (DMSpedPisCofins.fdqryBlocoC_RegC485PRDT_CONFINS_CST_SAI.AsString = '08') or
         (DMSpedPisCofins.fdqryBlocoC_RegC485PRDT_CONFINS_CST_SAI.AsString = '70') or
         (DMSpedPisCofins.fdqryBlocoC_RegC485PRDT_CONFINS_CST_SAI.AsString = '71') or
         (DMSpedPisCofins.fdqryBlocoC_RegC485PRDT_CONFINS_CST_SAI.AsString = '72') or
         (DMSpedPisCofins.fdqryBlocoC_RegC485PRDT_CONFINS_CST_SAI.AsString = '73') or
         (DMSpedPisCofins.fdqryBlocoC_RegC485PRDT_CONFINS_CST_SAI.AsString = '74')
      then
        VL_BC_COFINS := 0
      else
        VL_BC_COFINS := DMSpedPisCofins.fdqryBlocoC_RegC485TOTAL_ITEM.AsVariant;

      ALIQ_COFINS := DMSpedPisCofins.fdqryBlocoC_RegC485PRDT_CONFINS_ALIQ_SAI.AsVariant;
      VL_COFINS   := DMSpedPisCofins.fdqryBlocoC_RegC485TOTAL_COFINS.AsVariant;
      COD_ITEM    := DMSpedPisCofins.fdqryBlocoC_RegC485CFII_PRODUTO.AsString;
      COD_CTA     := DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_COFINS_VENDA.AsString;
    end;
    DMSpedPisCofins.fdqryBlocoC_RegC485.Next;
  end;
  DMSpedPisCofins.fdqryBlocoC_RegC485.Close;
end;

procedure BlocoD();
begin
  // Alimenta o componente com informações para gerar todos os registros do
  // Bloco D.
  with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_D do
  begin
    with RegistroD001New do
    begin
      IND_MOV := imSemDados;
    end;
  end;
end;

procedure BlocoF();
begin
  // Alimenta o componente com informações para gerar todos os registros do
  // Bloco F.
  DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_F.RegistroF001New.IND_MOV := imSemDados;
end;

procedure BlocoF_LP();
begin
  // Alimenta o componente com informações para gerar todos os registros do
  // Bloco F.
  if (DMSpedPisCofins.fdmF550.RecordCount > 0) then
  begin
    DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_F.RegistroF001New.IND_MOV := imComDados;
    DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_F.RegistroF010New.CNPJ := TGlobal.GetInstance.EmpCnpj;
    DMSpedPisCofins.fdmF550.First;
    // Bloco F.
    while not(DMSpedPisCofins.fdmF550.Eof) do
    begin
      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_F do
      begin
        with RegistroF550New do
        begin
          VL_REC_COMP    := DMSpedPisCofins.fdqryF550VL_REC_COMP.AsCurrency;
          CST_PIS        := StrToCstPis(DMSpedPisCofins.fdqryF550CST_PIS.AsString);
          VL_DESC_PIS    := DMSpedPisCofins.fdqryF550VL_DESC_PIS.AsCurrency;
          VL_BC_PIS      := DMSpedPisCofins.fdqryF550VL_BC_PIS.AsCurrency;
          ALIQ_PIS       := DMSpedPisCofins.fdqryF550ALIQ_PIS.AsCurrency;
          VL_PIS         := DMSpedPisCofins.fdqryF550VL_PIS.AsCurrency;
          CST_COFINS     := StrToCstCofins(DMSpedPisCofins.fdqryF550CST_COFINS.AsString);
          VL_DESC_COFINS := DMSpedPisCofins.fdqryF550VL_DESC_COFINS.AsCurrency;
          VL_BC_COFINS   := DMSpedPisCofins.fdqryF550VL_BC_COFINS.AsCurrency;
          ALIQ_COFINS    := DMSpedPisCofins.fdqryF550ALIQ_COFINS.AsCurrency;
          VL_COFINS      := DMSpedPisCofins.fdqryF550VL_COFINS.AsCurrency;
          COD_CTA        := DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_PIS_VENDA.AsString;
        end;
      end;
      DMSpedPisCofins.fdmF550.Next;
    end;
  end
  else
    DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_F.RegistroF001New.IND_MOV := imSemDados;
end;

procedure BlocoM();
begin
  // Bloco M.
  with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
  begin
    with RegistroM001New do
    begin
      IND_MOV := imComDados;
    end;
  end;

  if (DMSpedPisCofins.fdmM200.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM200.First;
    while not(DMSpedPisCofins.fdmM200.Eof) do
    begin
      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
      begin
        with RegistroM200New do
        begin
          VL_TOT_CONT_CUM_PER := DMSpedPisCofins.fdqryM200VL_TOT_CONT_CUM_PER.AsCurrency;
          VL_CONT_CUM_REC     := DMSpedPisCofins.fdqryM200VL_CONT_CUM_REC.AsCurrency;
          VL_TOT_CONT_REC     := DMSpedPisCofins.fdqryM200VL_TOT_CONT_REC.AsCurrency;
        end;
      end;
      DMSpedPisCofins.fdmM200.Next
    end;
  end;

  if (DMSpedPisCofins.fdmM205.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM205.First;
    while not(DMSpedPisCofins.fdmM205.Eof) do
    begin
      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
      begin
        with RegistroM205New do
        begin
          NUM_CAMPO := DMSpedPisCofins.fdqryM205NUM_CAMPO.AsString;
          COD_REC   := DMSpedPisCofins.fdqryM205COD_REC.AsString;
          VL_DEBITO := DMSpedPisCofins.fdqryM205VL_DEBITO.AsCurrency;
        end;
      end;
      DMSpedPisCofins.fdmM205.Next
    end;
  end;

  if (DMSpedPisCofins.fdmM210.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM210.First;
    while not(DMSpedPisCofins.fdmM210.Eof) do
    begin
      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
      begin
        with RegistroM210New do
        begin
          COD_CONT          := StrToCodCont(DMSpedPisCofins.fdqryM210COD_CONT.AsString);
          VL_REC_BRT        := DMSpedPisCofins.fdqryM210VL_REC_BRT.AsCurrency;
          VL_BC_CONT        := DMSpedPisCofins.fdqryM210VL_BC_CONT.AsCurrency;
          ALIQ_PIS          := DMSpedPisCofins.fdqryM210ALIQ_PIS.AsCurrency;
          QUANT_BC_PIS      := 0;
          ALIQ_PIS_QUANT    := 0;
          VL_CONT_APUR      := DMSpedPisCofins.fdqryM210VL_CONT_APUR.AsCurrency;
          VL_AJUS_ACRES     := 0;
          VL_AJUS_REDUC     := 0;
          VL_CONT_DIFER     := 0;
          VL_CONT_DIFER_ANT := 0;
          VL_CONT_PER       := DMSpedPisCofins.fdqryM210VL_CONT_PER.AsCurrency
        end;
      end;
      DMSpedPisCofins.fdmM210.Next
    end;
  end;

  if (DMSpedPisCofins.fdmM400.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM400.First;
    while not(DMSpedPisCofins.fdmM400.Eof) do
    begin
      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
      begin
        with RegistroM400New do
        begin
          CST_PIS    := StrToCstPis(DMSpedPisCofins.fdqryM400CST_PIS.AsString);
          VL_TOT_REC := DMSpedPisCofins.fdqryM400VL_TOT_REC.AsCurrency;
          COD_CTA    := DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_PIS_VENDA.AsString;
        end;
      end;

      if (DMSpedPisCofins.fdqryM410.RecordCount > 0) then
      begin
        DMSpedPisCofins.fdqryM410.First;

        while not(DMSpedPisCofins.fdqryM410.Eof) do
        begin

          if (DMSpedPisCofins.fdqryM400CST_PIS.AsString = DMSpedPisCofins.fdqryM410NFI_PIS_CST.AsString) then
          begin

            with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
            begin
              with RegistroM410New do
              begin
                NAT_REC := DMSpedPisCofins.fdqryM410NFI_PIS_NAT.AsString;
                VL_REC  := DMSpedPisCofins.fdqryM410NFI_VALOR_TOTAL.AsCurrency;
                COD_CTA := DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_PIS_VENDA.AsString;
              end;
            end;

          end;

          DMSpedPisCofins.fdqryM410.Next

        end;
      end;

      DMSpedPisCofins.fdmM400.Next
    end;
  end;

  if (DMSpedPisCofins.fdmM600.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM600.First;
    while not(DMSpedPisCofins.fdmM600.Eof) do
    begin
      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
      begin
        with RegistroM600New do
        begin
          VL_TOT_CONT_CUM_PER := DMSpedPisCofins.fdqryM600VL_TOT_CONT_CUM_PER.AsCurrency;
          VL_CONT_CUM_REC     := DMSpedPisCofins.fdqryM600VL_CONT_CUM_REC.AsCurrency;
          VL_TOT_CONT_REC     := DMSpedPisCofins.fdqryM600VL_TOT_CONT_REC.AsCurrency;
        end;
      end;
      DMSpedPisCofins.fdmM600.Next
    end;
  end;

  if (DMSpedPisCofins.fdmM605.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM605.First;
    while not(DMSpedPisCofins.fdmM605.Eof) do
    begin
      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
      begin
        with RegistroM605New do
        begin
          NUM_CAMPO := DMSpedPisCofins.fdqryM605NUM_CAMPO.AsString;
          COD_REC   := DMSpedPisCofins.fdqryM605COD_REC.AsString;
          VL_DEBITO := DMSpedPisCofins.fdqryM605VL_DEBITO.AsCurrency;
        end;
      end;
      DMSpedPisCofins.fdmM605.Next
    end;
  end;

  if (DMSpedPisCofins.fdmM800.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM800.First;
    while not(DMSpedPisCofins.fdmM800.Eof) do
    begin

      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
      begin
        with RegistroM800New do
        begin
          CST_COFINS := StrToCstCofins(DMSpedPisCofins.fdqryM800CST_COFINS.AsString);
          VL_TOT_REC := DMSpedPisCofins.fdqryM800VL_TOT_REC.AsCurrency;
          COD_CTA    := DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_COFINS_VENDA.AsString;
        end;
      end;

      if (DMSpedPisCofins.fdqryM810.RecordCount > 0) then
      begin

        DMSpedPisCofins.fdqryM810.First;

        while not(DMSpedPisCofins.fdqryM810.Eof) do
        begin

          if (DMSpedPisCofins.fdqryM800CST_COFINS.AsString = DMSpedPisCofins.fdqryM810NFI_COFINS_CST.AsString) then
          begin

            with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
            begin
              with RegistroM810New do
              begin
                NAT_REC := DMSpedPisCofins.fdqryM810NFI_COFINS_NAT.AsString;
                VL_REC  := DMSpedPisCofins.fdqryM810NFI_VALOR_TOTAL.AsCurrency;
                COD_CTA := DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_COFINS_VENDA.AsString;
              end;
            end;

          end;

          DMSpedPisCofins.fdqryM810.Next

        end;

      end;

      DMSpedPisCofins.fdmM800.Next
    end;
  end;

end;

procedure BlocoM_LP();
begin
  // Bloco M.
  with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
  begin
    with RegistroM001New do
    begin
      IND_MOV := imComDados;
    end;
  end;

  if (DMSpedPisCofins.fdmM200.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM200.First;
    while not(DMSpedPisCofins.fdmM200.Eof) do
    begin
      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
      begin
        with RegistroM200New do
        begin
          VL_TOT_CONT_CUM_PER := DMSpedPisCofins.fdqryM200VL_TOT_CONT_CUM_PER.AsCurrency;
          VL_CONT_CUM_REC     := DMSpedPisCofins.fdqryM200VL_CONT_CUM_REC.AsCurrency;
          VL_TOT_CONT_REC     := DMSpedPisCofins.fdqryM200VL_TOT_CONT_REC.AsCurrency;
        end;
      end;
      DMSpedPisCofins.fdmM200.Next
    end;
  end;

  if (DMSpedPisCofins.fdmM205.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM205.First;
    while not(DMSpedPisCofins.fdmM205.Eof) do
    begin
      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
      begin
        with RegistroM205New do
        begin
          NUM_CAMPO := DMSpedPisCofins.fdqryM205NUM_CAMPO.AsString;
          COD_REC   := DMSpedPisCofins.fdqryM205COD_REC.AsString;
          VL_DEBITO := DMSpedPisCofins.fdqryM205VL_DEBITO.AsCurrency;
        end;
      end;
      DMSpedPisCofins.fdmM205.Next
    end;
  end;

  if (DMSpedPisCofins.fdmM210.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM210.First;
    while not(DMSpedPisCofins.fdmM210.Eof) do
    begin
      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
      begin
        with RegistroM210New do
        begin
          COD_CONT          := StrToCodCont(DMSpedPisCofins.fdqryM210COD_CONT.AsString);
          VL_REC_BRT        := DMSpedPisCofins.fdqryM210VL_REC_BRT.AsCurrency;
          VL_BC_CONT        := DMSpedPisCofins.fdqryM210VL_BC_CONT.AsCurrency;
          ALIQ_PIS          := DMSpedPisCofins.fdqryM210ALIQ_PIS.AsCurrency;
          QUANT_BC_PIS      := 0;
          ALIQ_PIS_QUANT    := 0;
          VL_CONT_APUR      := DMSpedPisCofins.fdqryM210VL_CONT_APUR.AsCurrency;
          VL_AJUS_ACRES     := 0;
          VL_AJUS_REDUC     := 0;
          VL_CONT_DIFER     := 0;
          VL_CONT_DIFER_ANT := 0;
          VL_CONT_PER       := DMSpedPisCofins.fdqryM210VL_CONT_PER.AsCurrency
        end;
      end;
      DMSpedPisCofins.fdmM210.Next
    end;
  end;

  if (DMSpedPisCofins.fdmM400.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM400.First;
    while not(DMSpedPisCofins.fdmM400.Eof) do
    begin
      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
      begin
        with RegistroM400New do
        begin
          CST_PIS    := StrToCstPis(DMSpedPisCofins.fdqryM400CST_PIS.AsString);
          VL_TOT_REC := DMSpedPisCofins.fdqryM400VL_TOT_REC.AsCurrency;
        end;
      end;

      DMSpedPisCofins.fdmM400.Next
    end;
  end;

//  if (DMSpedPisCofins.fdmM410.RecordCount > 0) then
//  begin
//    DMSpedPisCofins.fdmM410.First;
//    while not(DMSpedPisCofins.fdmM410.Eof) do
//    begin
//      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
//      begin
//        with RegistroM410New do
//        begin
//          NAT_REC := DMSpedPisCofins.fdqryM410NAT_REC.AsString;
//          VL_REC  := DMSpedPisCofins.fdqryM410VL_REC.AsCurrency;
//        end;
//      end;
//
//      DMSpedPisCofins.fdmM410.Next
//    end;
//  end;

  if (DMSpedPisCofins.fdmM600.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM600.First;
    while not(DMSpedPisCofins.fdmM600.Eof) do
    begin
      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
      begin
        with RegistroM600New do
        begin
          VL_TOT_CONT_CUM_PER := DMSpedPisCofins.fdqryM600VL_TOT_CONT_CUM_PER.AsCurrency;
          VL_CONT_CUM_REC     := DMSpedPisCofins.fdqryM600VL_CONT_CUM_REC.AsCurrency;
          VL_TOT_CONT_REC     := DMSpedPisCofins.fdqryM600VL_TOT_CONT_REC.AsCurrency;
        end;
      end;
      DMSpedPisCofins.fdmM600.Next
    end;
  end;

  if (DMSpedPisCofins.fdmM605.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM605.First;
    while not(DMSpedPisCofins.fdmM605.Eof) do
    begin
      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
      begin
        with RegistroM605New do
        begin
          NUM_CAMPO := DMSpedPisCofins.fdqryM605NUM_CAMPO.AsString;
          COD_REC   := DMSpedPisCofins.fdqryM605COD_REC.AsString;
          VL_DEBITO := DMSpedPisCofins.fdqryM605VL_DEBITO.AsCurrency;
        end;
      end;
      DMSpedPisCofins.fdmM605.Next
    end;
  end;

//  if (DMSpedPisCofins.fdmM610.RecordCount > 0) then
//  begin
//    DMSpedPisCofins.fdmM610.First;
//    while not(DMSpedPisCofins.fdmM610.Eof) do
//    begin
//      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
//      begin
//        with RegistroM610New do
//        begin
//          COD_CONT          := StrToCodCont(DMSpedPisCofins.fdqryM610COD_CONT.AsString);
//          VL_REC_BRT        := DMSpedPisCofins.fdqryM610VL_REC_BRT.AsCurrency;
//          VL_BC_CONT        := DMSpedPisCofins.fdqryM610VL_BC_CONT.AsCurrency;
//          ALIQ_COFINS       := DMSpedPisCofins.fdqryM610ALIQ_COFINS.AsCurrency;
//          QUANT_BC_COFINS   := 0;
//          ALIQ_COFINS_QUANT := 0;
//          VL_CONT_APUR      := DMSpedPisCofins.fdqryM610VL_CONT_APUR.AsCurrency;
//          VL_AJUS_ACRES     := 0;
//          VL_AJUS_REDUC     := 0;
//          VL_CONT_DIFER     := 0;
//          VL_CONT_DIFER_ANT := 0;
//          VL_CONT_PER       := DMSpedPisCofins.fdqryM610VL_CONT_PER.AsCurrency
//        end;
//      end;
//      DMSpedPisCofins.fdmM610.Next
//    end;
//  end;

  if (DMSpedPisCofins.fdmM800.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM800.First;
    while not(DMSpedPisCofins.fdmM800.Eof) do
    begin
      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
      begin
        with RegistroM800New do
        begin
          CST_COFINS := StrToCstCofins(DMSpedPisCofins.fdqryM800CST_COFINS.AsString);
          VL_TOT_REC := DMSpedPisCofins.fdqryM800VL_TOT_REC.AsCurrency;
        end;
      end;
      DMSpedPisCofins.fdmM800.Next
    end;
  end;

//  if (DMSpedPisCofins.fdmM810.RecordCount > 0) then
//  begin
//    DMSpedPisCofins.fdmM810.First;
//    while not(DMSpedPisCofins.fdmM810.Eof) do
//    begin
//      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_M do
//      begin
//        with RegistroM810New do
//        begin
//          NAT_REC := DMSpedPisCofins.fdqryM810NAT_REC.AsString;
//          VL_REC  := DMSpedPisCofins.fdqryM810VL_REC.AsCurrency;
//        end;
//      end;
//
//      DMSpedPisCofins.fdmM810.Next
//    end;
//  end;

end;

procedure Bloco1900();
begin
  // Bloco 1900.
  if (DMSpedPisCofins.fdm1900.RecordCount > 0) then
  begin
    // Bloco M.
    with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_1 do
    begin
      with Registro1001New do
      begin
        IND_MOV := imComDados;
      end;
    end;
    DMSpedPisCofins.fdm1900.First;
    while not(DMSpedPisCofins.fdm1900.Eof) do
    begin
      with DMSpedPisCofins.ACBrSPEDPisCofins.Bloco_1 do
      begin
        with Registro1900New do
        begin
          CNPJ       := DMSpedPisCofins.fdqry1900CNPJ.AsString;
          COD_MOD    := DMSpedPisCofins.fdqry1900COD_MOD.AsString;
          SER        := DMSpedPisCofins.fdqry1900SER.AsString;
          SUB_SER    := DMSpedPisCofins.fdqry1900SUB_SER.AsString;
          COD_SIT    := StrToCodSitF(DMSpedPisCofins.fdqry1900COD_SIT.AsString);
          VL_TOT_REC := DMSpedPisCofins.fdqry1900VL_TOT_REC.AsCurrency;
          QUANT_DOC  := DMSpedPisCofins.fdqry1900QUANT_DOC.AsInteger;
          CST_PIS    := StrToCstPis(DMSpedPisCofins.fdqry1900CST_PIS.AsString);
          CST_COFINS := StrToCstCofins(DMSpedPisCofins.fdqry1900CST_COFINS.AsString);
          CFOP       := DMSpedPisCofins.fdqry1900CFOP.AsInteger;
          INF_COMPL  := DMSpedPisCofins.fdqry1900INF_COMPL.AsString;
          COD_CTA    := DMSpedPisCofins.fdqry1900COD_CTA.AsString;
        end;
      end;
      DMSpedPisCofins.fdm1900.Next
    end;
  end;
end;

function StrToModeloImpressora(pModelo: integer): string;
begin
  case (pModelo) of
    0  : Result := 'NENHUM';
    1  : Result  := 'NAOFISCAL';
    2  : Result  := 'BEMATECH';
    3  : Result  := 'SWEDA';
    4  : Result  := 'DARUMA';
    5  : Result  := 'SCHALTER';
    6  : Result  := 'MECAF';
    7  : Result  := 'YANCO';
    8  : Result  := 'DATAREGIS';
    9  : Result  := 'URANO';
    10 : Result  := 'CASH';
    11 : Result  := 'QUATTRO';
    12 : Result  := 'FISCNET';
    13 : Result  := 'EPSON';
    14 : Result  := 'NCR';
    15 : Result  := 'SWEDASTX';
  end;
end;

procedure PrepararDados_LP();
begin
  DMSpedPisCofins.fdmF550.Close;
  DMSpedPisCofins.fdmF550.Open;
  DMSpedPisCofins.fdmF550.EmptyDataSet;

  DMSpedPisCofins.fdmM200.Close;
  DMSpedPisCofins.fdmM200.Open;
  DMSpedPisCofins.fdmM200.EmptyDataSet;

  DMSpedPisCofins.fdmM205.Close;
  DMSpedPisCofins.fdmM205.Open;
  DMSpedPisCofins.fdmM205.EmptyDataSet;

  DMSpedPisCofins.fdmM210.Close;
  DMSpedPisCofins.fdmM210.Open;
  DMSpedPisCofins.fdmM210.EmptyDataSet;

  DMSpedPisCofins.fdmM400.Close;
  DMSpedPisCofins.fdmM400.Open;
  DMSpedPisCofins.fdmM400.EmptyDataSet;

  DMSpedPisCofins.fdmM410.Close;
  DMSpedPisCofins.fdmM410.Open;
  DMSpedPisCofins.fdmM410.EmptyDataSet;

  DMSpedPisCofins.fdmM600.Close;
  DMSpedPisCofins.fdmM600.Open;
  DMSpedPisCofins.fdmM600.EmptyDataSet;

  DMSpedPisCofins.fdmM605.Close;
  DMSpedPisCofins.fdmM605.Open;
  DMSpedPisCofins.fdmM605.EmptyDataSet;

  DMSpedPisCofins.fdmM610.Close;
  DMSpedPisCofins.fdmM610.Open;
  DMSpedPisCofins.fdmM610.EmptyDataSet;

  DMSpedPisCofins.fdmM800.Close;
  DMSpedPisCofins.fdmM800.Open;
  DMSpedPisCofins.fdmM800.EmptyDataSet;

  DMSpedPisCofins.fdmM810.Close;
  DMSpedPisCofins.fdmM810.Open;
  DMSpedPisCofins.fdmM810.EmptyDataSet;

  DMSpedPisCofins.fdm1900.Close;
  DMSpedPisCofins.fdm1900.Open;
  DMSpedPisCofins.fdm1900.EmptyDataSet;

end;

procedure FiltrarDados_LP();
var
  Query: TFDQuery;
begin

  UClassSpedPisCofins.PrepararDados_LP;

  if not(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_IND_REG_CUM.AsString = EmptyStr) then
  begin
    UClassSpedPisCofins.Registro_F550();
    UClassSpedPisCofins.Registro_1900();
  end;

  UClassSpedPisCofins.Bloco0_LP;

  if not(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_IND_REG_CUM.AsString = EmptyStr) then
    UClassSpedPisCofins.BlocoF_LP;

  UClassSpedPisCofins.BlocoM_LP;

  if not(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_IND_REG_CUM.AsString = EmptyStr) then
    UClassSpedPisCofins.Bloco1900;
end;

procedure GerarSpedPisCofinsLP(pDtInicial, pDtFinal: TDate; pMes, pAno: Integer);
begin
  ok := True;
  vDtInicial := pDtInicial;
  vDtFinal := pDtFinal;
  vMes := pMes;
  vAno := pAno;

  if (not (DirectoryExists(TGlobal.GetInstance.EmpCaminhoDocFiscais + 'SpedPISCOFINS\'))) then
    CreateDir(TGlobal.GetInstance.EmpCaminhoDocFiscais + 'SpedPISCOFINS\');

  DMSpedPisCofins.ACBrSPEDPisCofins.Path := TGlobal.GetInstance.EmpCaminhoDocFiscais + 'SpedPISCOFINS\';
  DMSpedPisCofins.ACBrSPEDPisCofins.Arquivo := 'SpedPISCOFINS' + '-' + TGlobal.GetInstance.EmpCnpj + '-' + FormatFloat('00', vMes) + '-' + FormatFloat('0000', vAno) + '.txt';
  DMSpedPisCofins.ACBrSPEDPisCofins.DT_INI := vDtInicial;
  DMSpedPisCofins.ACBrSPEDPisCofins.DT_FIN := vDtFinal;

  UClassSpedPisCofins.FiltrarDados_LP();

  DMSpedPisCofins.ACBrSPEDPisCofins.SaveFileTXT;

  // Preencher Campos para gravar no BD
  if not(DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.State in [dsEdit, dsInsert]) then
    DMSpedPisCofins.fdqryTB_SPED_PIS_COFINS.Edit;

  DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_DT_GERACAO.AsDateTime := getDate;
  DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_DT_LANCAMENTO.AsDateTime := getNow;
  DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
  DMSpedPisCofins.fdqryTB_SPED_PIS_COFINSSPPC_CAMINHO_ARQUIVO.AsString := 'SpedPISCOFINS\SpedPISCOFINS'+FormatFloat('00', vMes)+'-'+FormatFloat('0000', vAno)+'.txt';

end;

procedure Registro_F550();
begin
  try
    UClassSpedPisCofins.AbrirQueryVendasLP;
    if (DMSpedPisCofins.fdqryf550.RecordCount > 0) then
    begin
      DMSpedPisCofins.fdqryf550.First;
      while not (DMSpedPisCofins.fdqryf550.Eof) do
      begin
        if not(DMSpedPisCofins.fdmF550.Locate('CST_PIS; ALIQ_PIS; CST_COFINS; ALIQ_COFINS', VarArrayOf([DMSpedPisCofins.fdqryF550NFI_PIS_CST.AsString,
                                                                                                        DMSpedPisCofins.fdqryF550NFI_PIS_ALIQ.AsCurrency,
                                                                                                        DMSpedPisCofins.fdqryF550NFI_CONFINS_CST.AsString,
                                                                                                        DMSpedPisCofins.fdqryF550NFI_CONFINS_ALIQ.AsCurrency]), []))
        then
        begin
          DMSpedPisCofins.fdmF550.Insert;
            DMSpedPisCofins.fdqryF550VL_REC_COMP.AsCurrency    := DMSpedPisCofins.fdqryF550NFI_VALOR_TOTAL.AsCurrency;
            DMSpedPisCofins.fdqryF550CST_PIS.AsString          := DMSpedPisCofins.fdqryF550NFI_PIS_CST.AsString;
            DMSpedPisCofins.fdqryF550VL_DESC_PIS.AsCurrency    := 0;
            DMSpedPisCofins.fdqryF550VL_BC_PIS.AsCurrency      := DMSpedPisCofins.fdqryF550NFI_VALOR_TOTAL.AsCurrency;
            DMSpedPisCofins.fdqryF550ALIQ_PIS.AsCurrency       := DMSpedPisCofins.fdqryF550nfi_pis_aliq.AsCurrency;
            DMSpedPisCofins.fdqryF550VL_PIS.AsCurrency         := DMSpedPisCofins.fdqryF550nfi_valor_total.AsCurrency *
                                                                  (DMSpedPisCofins.fdqryF550nfi_pis_aliq.AsCurrency / 100);

            DMSpedPisCofins.fdqryF550CST_COFINS.AsString       := DMSpedPisCofins.fdqryF550nfi_confins_cst.AsString;
            DMSpedPisCofins.fdqryF550VL_DESC_COFINS.AsCurrency := 0;
            DMSpedPisCofins.fdqryF550VL_BC_COFINS.AsCurrency   := DMSpedPisCofins.fdqryF550nfi_valor_total.AsCurrency;
            DMSpedPisCofins.fdqryF550ALIQ_COFINS.AsCurrency    := DMSpedPisCofins.fdqryF550nfi_confins_aliq.AsCurrency;
            DMSpedPisCofins.fdqryF550VL_COFINS.AsCurrency      := DMSpedPisCofins.fdqryF550nfi_valor_total.AsCurrency *
                                                                  (DMSpedPisCofins.fdqryF550nfi_confins_aliq.AsCurrency / 100);
          DMSpedPisCofins.fdmF550.Post;
        end;

        DMSpedPisCofins.fdqryF550.Next;
      end;

      // Alimento o M200
      DMSpedPisCofins.fdmF550.Refresh;
      if (DMSpedPisCofins.fdmF550.RecordCount > 0) then
      begin
        DMSpedPisCofins.fdmF550.First;
        while not (DMSpedPisCofins.fdmF550.Eof) do
        begin
           if (DMSpedPisCofins.fdqryF550VL_PIS.AsCurrency > 0) and
              (Pos(DMSpedPisCofins.fdqryF550CST_PIS.AsString, '04|06|07|08|09') = 0)
           then
           begin
             UClassSpedPisCofins.Registro_M200(DMSpedPisCofins.fdqryF550VL_PIS.AsCurrency);
             UClassSpedPisCofins.Registro_M205(DMSpedPisCofins.fdqryF550VL_PIS.AsCurrency);
             UClassSpedPisCofins.Registro_M210();
           end
           else
           begin
             UClassSpedPisCofins.Registro_M400();
           end;
           if (DMSpedPisCofins.fdqryF550VL_COFINS.AsCurrency > 0) and
              (Pos(DMSpedPisCofins.fdqryF550CST_COFINS.AsString, '04|06|07|08|09') = 0)
           then
           begin
             UClassSpedPisCofins.Registro_M600(DMSpedPisCofins.fdqryF550VL_COFINS.AsCurrency);
             UClassSpedPisCofins.Registro_M605(DMSpedPisCofins.fdqryF550VL_COFINS.AsCurrency);
             UClassSpedPisCofins.Registro_M610();
           end
           else
           begin
             UClassSpedPisCofins.Registro_M800();
           end;
           DMSpedPisCofins.fdmF550.Next;
        end;

        Registro_M410();
        Registro_M810();
      end;
    end;
  except
    //
  end;
end;

procedure Registro_M200(pVlrPis: Currency);
begin
  DMSpedPisCofins.fdmM200.Refresh;
  if (DMSpedPisCofins.fdmM200.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM200.Edit;
      DMSpedPisCofins.fdqryM200VL_TOT_CONT_CUM_PER.AsCurrency := DMSpedPisCofins.fdqryM200VL_TOT_CONT_CUM_PER.AsCurrency + pVlrPis;
      DMSpedPisCofins.fdqryM200VL_CONT_CUM_REC.AsCurrency     := DMSpedPisCofins.fdqryM200VL_CONT_CUM_REC.AsCurrency + pVlrPis;
      DMSpedPisCofins.fdqryM200VL_TOT_CONT_REC.AsCurrency     := DMSpedPisCofins.fdqryM200VL_TOT_CONT_REC.AsCurrency + pVlrPis;
    DMSpedPisCofins.fdmM200.Post;
  end
  else
  begin
    DMSpedPisCofins.fdmM200.Insert;
      DMSpedPisCofins.fdqryM200VL_TOT_CONT_CUM_PER.AsCurrency := pVlrPis;
      DMSpedPisCofins.fdqryM200VL_CONT_CUM_REC.AsCurrency     := pVlrPis;
      DMSpedPisCofins.fdqryM200VL_TOT_CONT_REC.AsCurrency     := pVlrPis;
    DMSpedPisCofins.fdmM200.Post;
  end;
end;

procedure Registro_M205(pVlrPis: Currency);
begin
  DMSpedPisCofins.fdmM205.Refresh;
  if (DMSpedPisCofins.fdmM205.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM205.Edit;
      DMSpedPisCofins.fdqryM205VL_DEBITO.AsCurrency := DMSpedPisCofins.fdqryM205VL_DEBITO.AsCurrency + pVlrPis;
    DMSpedPisCofins.fdmM205.Post;
  end
  else
  begin
    DMSpedPisCofins.fdmM205.Insert;
      DMSpedPisCofins.fdqryM205NUM_CAMPO.AsString   := '12';
      DMSpedPisCofins.fdqryM205COD_REC.AsString     := '810902';
      DMSpedPisCofins.fdqryM205VL_DEBITO.AsCurrency := pVlrPis;
    DMSpedPisCofins.fdmM205.Post;
  end;
end;

procedure Registro_M210();
begin
  DMSpedPisCofins.fdmM210.Refresh;
  if (DMSpedPisCofins.fdmM210.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM210.Edit;
      DMSpedPisCofins.fdqryM210VL_REC_BRT.AsCurrency        := DMSpedPisCofins.fdqryM210VL_REC_BRT.AsCurrency + DMSpedPisCofins.fdqryF550VL_REC_COMP.AsCurrency;
      DMSpedPisCofins.fdqryM210VL_BC_CONT.AsCurrency        := DMSpedPisCofins.fdqryM210VL_BC_CONT.AsCurrency + DMSpedPisCofins.fdqryF550VL_REC_COMP.AsCurrency;
      DMSpedPisCofins.fdqryM210VL_CONT_APUR.AsCurrency      := DMSpedPisCofins.fdqryM210VL_CONT_APUR.AsCurrency + DMSpedPisCofins.fdqryF550VL_PIS.AsCurrency;
      DMSpedPisCofins.fdqryM210VL_CONT_PER.AsCurrency       := DMSpedPisCofins.fdqryM210VL_CONT_PER.AsCurrency + DMSpedPisCofins.fdqryF550VL_PIS.AsCurrency;
    DMSpedPisCofins.fdmM210.Post;
  end
  else
  begin
    DMSpedPisCofins.fdmM210.Insert;
      DMSpedPisCofins.fdqryM210COD_CONT.AsString            := '51';
      DMSpedPisCofins.fdqryM210VL_REC_BRT.AsCurrency        := DMSpedPisCofins.fdqryF550VL_REC_COMP.AsCurrency;
      DMSpedPisCofins.fdqryM210VL_BC_CONT.AsCurrency        := DMSpedPisCofins.fdqryF550VL_REC_COMP.AsCurrency;
      DMSpedPisCofins.fdqryM210ALIQ_PIS.AsCurrency          := DMSpedPisCofins.fdqryF550ALIQ_PIS.AsCurrency;
      DMSpedPisCofins.fdqryM210VL_CONT_APUR.AsCurrency      := DMSpedPisCofins.fdqryF550VL_PIS.AsCurrency;
      DMSpedPisCofins.fdqryM210VL_CONT_PER.AsCurrency       := DMSpedPisCofins.fdqryF550VL_PIS.AsCurrency;
    DMSpedPisCofins.fdmM210.Post;
  end;
end;

procedure Registro_M400();
begin
  DMSpedPisCofins.fdmM400.Refresh;
  if (DMSpedPisCofins.fdmM400.Locate('CST_PIS', VarArrayOf([DMSpedPisCofins.fdqryF550CST_PIS.AsString]), [])) then
  begin
    DMSpedPisCofins.fdmM400.Edit;
      DMSpedPisCofins.fdqryM400VL_TOT_REC.AsCurrency := DMSpedPisCofins.fdqryM400VL_TOT_REC.AsCurrency +
                                                        DMSpedPisCofins.fdqryF550VL_BC_PIS.AsCurrency;
    DMSpedPisCofins.fdmM400.Post;
  end
  else
  begin
    DMSpedPisCofins.fdmM400.Insert;
      DMSpedPisCofins.fdqryM400CST_PIS.AsString      := DMSpedPisCofins.fdqryF550CST_PIS.AsString;
      DMSpedPisCofins.fdqryM400VL_TOT_REC.AsCurrency := DMSpedPisCofins.fdqryF550VL_BC_PIS.AsCurrency;
    DMSpedPisCofins.fdmM400.Post;
  end;
end;

procedure Registro_M410();
begin
  try
    UClassSpedPisCofins.AbrirQueryVendasM410;
    if (DMSpedPisCofins.fdqryM410.RecordCount > 0) then
    begin
      DMSpedPisCofins.fdqryM410.First;
      while not (DMSpedPisCofins.fdqryM410.Eof) do
      begin
        DMSpedPisCofins.fdmM410.Insert;
          DMSpedPisCofins.fdqryM410NAT_REC.AsString    := DMSpedPisCofins.fdqryM410NFI_PIS_NAT.AsString;
          DMSpedPisCofins.fdqryM410VL_REC.AsCurrency   := DMSpedPisCofins.fdqryM410NFI_VALOR_TOTAL.AsCurrency;
        DMSpedPisCofins.fdmM410.Post;
        DMSpedPisCofins.fdqryM410.Next;
      end;
    end;
  except
    //
  end;
end;

procedure Registro_M600(pVlrCofins: Currency);
begin
  DMSpedPisCofins.fdmM600.Refresh;
  if (DMSpedPisCofins.fdmM600.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM600.Insert;
      DMSpedPisCofins.fdqryM600VL_TOT_CONT_CUM_PER.AsCurrency := DMSpedPisCofins.fdqryM600VL_TOT_CONT_CUM_PER.AsCurrency + pVlrCofins;
      DMSpedPisCofins.fdqryM600VL_CONT_CUM_REC.AsCurrency     := DMSpedPisCofins.fdqryM600VL_CONT_CUM_REC.AsCurrency + pVlrCofins;
      DMSpedPisCofins.fdqryM600VL_TOT_CONT_REC.AsCurrency     := DMSpedPisCofins.fdqryM600VL_TOT_CONT_REC.AsCurrency + pVlrCofins;
    DMSpedPisCofins.fdmM600.Post;
  end
  else
  begin
    DMSpedPisCofins.fdmM600.Insert;
      DMSpedPisCofins.fdqryM600VL_TOT_CONT_CUM_PER.AsCurrency := pVlrCofins;
      DMSpedPisCofins.fdqryM600VL_CONT_CUM_REC.AsCurrency     := pVlrCofins;
      DMSpedPisCofins.fdqryM600VL_TOT_CONT_REC.AsCurrency     := pVlrCofins;
    DMSpedPisCofins.fdmM600.Post;
  end;
end;

procedure Registro_M605(pVlrCofins: Currency);
begin
  DMSpedPisCofins.fdmM605.Refresh;
  if (DMSpedPisCofins.fdmM605.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM605.Edit;
      DMSpedPisCofins.fdqryM605VL_DEBITO.AsCurrency := DMSpedPisCofins.fdqryM205VL_DEBITO.AsCurrency + pVlrCofins;
    DMSpedPisCofins.fdmM605.Post;
  end
  else
  begin
    DMSpedPisCofins.fdmM605.Insert;
      DMSpedPisCofins.fdqryM605NUM_CAMPO.AsString   := '12';
      DMSpedPisCofins.fdqryM605COD_REC.AsString     := '217201';
      DMSpedPisCofins.fdqryM605VL_DEBITO.AsCurrency := pVlrCofins;
    DMSpedPisCofins.fdmM605.Post;
  end;
end;

procedure Registro_M610();
begin
  DMSpedPisCofins.fdmM610.Refresh;
  if (DMSpedPisCofins.fdmM610.RecordCount > 0) then
  begin
    DMSpedPisCofins.fdmM610.Edit;
      DMSpedPisCofins.fdqryM610VL_REC_BRT.AsCurrency        := DMSpedPisCofins.fdqryM210VL_REC_BRT.AsCurrency + DMSpedPisCofins.fdqryF550VL_REC_COMP.AsCurrency;
      DMSpedPisCofins.fdqryM610VL_BC_CONT.AsCurrency        := DMSpedPisCofins.fdqryM210VL_BC_CONT.AsCurrency + DMSpedPisCofins.fdqryF550VL_REC_COMP.AsCurrency;
      DMSpedPisCofins.fdqryM610VL_CONT_APUR.AsCurrency      := DMSpedPisCofins.fdqryM210VL_CONT_APUR.AsCurrency + DMSpedPisCofins.fdqryF550VL_COFINS.AsCurrency;
      DMSpedPisCofins.fdqryM610VL_CONT_PER.AsCurrency       := DMSpedPisCofins.fdqryM210VL_CONT_PER.AsCurrency + DMSpedPisCofins.fdqryF550VL_COFINS.AsCurrency;
    DMSpedPisCofins.fdmM610.Post;
  end
  else
  begin
    DMSpedPisCofins.fdmM610.Insert;
      DMSpedPisCofins.fdqryM610COD_CONT.AsString            := '51';
      DMSpedPisCofins.fdqryM610VL_REC_BRT.AsCurrency        := DMSpedPisCofins.fdqryF550VL_REC_COMP.AsCurrency;
      DMSpedPisCofins.fdqryM610VL_BC_CONT.AsCurrency        := DMSpedPisCofins.fdqryF550VL_REC_COMP.AsCurrency;
      DMSpedPisCofins.fdqryM610ALIQ_COFINS.AsCurrency       := DMSpedPisCofins.fdqryF550ALIQ_COFINS.AsCurrency;
      DMSpedPisCofins.fdqryM610VL_CONT_APUR.AsCurrency      := DMSpedPisCofins.fdqryF550VL_COFINS.AsCurrency;
      DMSpedPisCofins.fdqryM610VL_CONT_PER.AsCurrency       := DMSpedPisCofins.fdqryF550VL_COFINS.AsCurrency;
    DMSpedPisCofins.fdmM610.Post;
  end;
end;

procedure Registro_M800();
begin
  DMSpedPisCofins.fdmM800.Refresh;
  if (DMSpedPisCofins.fdmM800.Locate('CST_COFINS', VarArrayOf([DMSpedPisCofins.fdqryF550CST_COFINS.AsString]), [])) then
  begin
    DMSpedPisCofins.fdmM800.Edit;
      DMSpedPisCofins.fdqryM800VL_TOT_REC.AsCurrency := DMSpedPisCofins.fdqryM800VL_TOT_REC.AsCurrency +
                                                        DMSpedPisCofins.fdqryF550VL_BC_COFINS.AsCurrency;
    DMSpedPisCofins.fdmM800.Post;
  end
  else
  begin
    DMSpedPisCofins.fdmM800.Insert;
      DMSpedPisCofins.fdqryM800CST_COFINS.AsString   := DMSpedPisCofins.fdqryF550CST_COFINS.AsString;
      DMSpedPisCofins.fdqryM800VL_TOT_REC.AsCurrency := DMSpedPisCofins.fdqryF550VL_BC_COFINS.AsCurrency;
    DMSpedPisCofins.fdmM800.Post;
  end;
end;

procedure Registro_M810();
begin
  try
    UClassSpedPisCofins.AbrirQueryVendasM810;
    if (DMSpedPisCofins.fdqryM810.RecordCount > 0) then
    begin
      DMSpedPisCofins.fdqryM810.First;
      while not (DMSpedPisCofins.fdqryM810.Eof) do
      begin
        DMSpedPisCofins.fdmM810.Insert;
          DMSpedPisCofins.fdqryM810NAT_REC.AsString    := DMSpedPisCofins.fdqryM810NFI_COFINS_NAT.AsString;
          DMSpedPisCofins.fdqryM810VL_REC.AsCurrency   := DMSpedPisCofins.fdqryM810NFI_VALOR_TOTAL.AsCurrency;
        DMSpedPisCofins.fdmM810.Post;
        DMSpedPisCofins.fdqryM810.Next;
      end;
    end;
  except
    //
  end;
end;

procedure Registro_1900();
begin
  try
    UClassSpedPisCofins.AbrirQueryVendas1900;
    if (DMSpedPisCofins.fdqry1900.RecordCount > 0) then
    begin
      DMSpedPisCofins.fdqry1900.First;
      while not (DMSpedPisCofins.fdqry1900.Eof) do
      begin
        DMSpedPisCofins.fdm1900.Insert;
          DMSpedPisCofins.fdqry1900CNPJ.AsString         := TGlobal.GetInstance.EmpCnpj;
          DMSpedPisCofins.fdqry1900COD_MOD.AsString      := DMSpedPisCofins.fdqry1900NFI_TIPO.AsString;
          DMSpedPisCofins.fdqry1900SER.AsString          := '1';
          DMSpedPisCofins.fdqry1900COD_SIT.AsString      := '00';
          DMSpedPisCofins.fdqry1900VL_TOT_REC.AsCurrency := DMSpedPisCofins.fdqry1900NFI_VALOR_TOTAL.AsCurrency;
          DMSpedPisCofins.fdqry1900CST_PIS.AsString      := DMSpedPisCofins.fdqry1900NFI_PIS_CST.AsString;
          DMSpedPisCofins.fdqry1900CST_COFINS.AsString   := DMSpedPisCofins.fdqry1900NFI_CONFINS_CST.AsString;
          DMSpedPisCofins.fdqry1900CFOP.AsString         := DMSpedPisCofins.fdqry1900NFI_CFOP.AsString;
          DMSpedPisCofins.fdqry1900COD_CTA.AsString      := DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIGSPCC_CTA_NFE_EMITIDA.AsString;
        DMSpedPisCofins.fdm1900.Post;
        DMSpedPisCofins.fdqry1900.Next;
      end;
    end;
  except
    //
  end;
end;

procedure CorrigirAliquotaPisCofinsNFCe();
var
  Query, QueryEditar: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  QueryEditar := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMSpedPisCofins.fdtrnsSpedPisCofins;

    QueryEditar.Connection := DMBase.fdconBase;
    QueryEditar.Transaction := DMSpedPisCofins.fdtrnsSpedPisCofins;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                     ');
    Query.SQL.Add('     tb_produto_tributo.prdt_pis_cst_sai,                   ');
    Query.SQL.Add('     tb_produto_tributo.prdt_pis_nat,                       ');
    Query.SQL.Add('     tb_produto_tributo.prdt_pis_aliq_sai,                  ');
    Query.SQL.Add('     tb_produto_tributo.prdt_confins_cst_sai,               ');
    Query.SQL.Add('     tb_produto_tributo.prdt_confins_nat,                   ');
    Query.SQL.Add('     tb_produto_tributo.prdt_confins_aliq_sai,              ');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_valor_total,                   ');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_nota_fiscal,                   ');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_sequencia                      ');
    Query.SQL.Add(' from tb_produto_tributo                                    ');
    Query.SQL.Add('    left outer join tb_nota_fiscal_item on (tb_produto_tributo.prdt_empresa = tb_nota_fiscal_item.nfi_empresa) and (tb_produto_tributo.prdt_produto = tb_nota_fiscal_item.nfi_produto) ');
    Query.SQL.Add('    left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id) ');
    Query.SQL.Add(' where                                                      ');
    Query.SQL.Add('    (                                                       ');
    Query.SQL.Add('      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)      ');
    Query.SQL.Add('    and                                                     ');
    Query.SQL.Add('      ((tb_nota_fiscal_item.nfi_pis_cst = ''99'')           ');
    Query.SQL.Add('    or                                                      ');
    Query.SQL.Add('      (tb_nota_fiscal_item.nfi_confins_cst = ''99''))       ');
    Query.SQL.Add('    and                                                     ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_modelo = ''65'')                   ');
    Query.SQL.Add('    and                                                     ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_dt_emissao >= ''02/26/2020'')      ');
    Query.SQL.Add('    )                                                       ');

    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not (Query.Eof) do
      begin
        QueryEditar.Close;
        QueryEditar.SQL.Clear;
        QueryEditar.SQL.Add(' update TB_NOTA_FISCAL_ITEM                         ');
        QueryEditar.SQL.Add(' set                                                ');
        QueryEditar.SQL.Add('     NFI_PIS_CST = :NFI_PIS_CST,                    ');
        QueryEditar.SQL.Add('     NFI_PIS_BC = :NFI_PIS_BC,                      ');
        QueryEditar.SQL.Add('     NFI_PIS_ALIQ = :NFI_PIS_ALIQ,                  ');
        QueryEditar.SQL.Add('     NFI_PIS_VALOR = :NFI_PIS_VALOR,                ');
        QueryEditar.SQL.Add('     NFI_CONFINS_CST = :NFI_CONFINS_CST,            ');
        QueryEditar.SQL.Add('     NFI_CONFINS_BC = :NFI_CONFINS_BC,              ');
        QueryEditar.SQL.Add('     NFI_CONFINS_ALIQ = :NFI_CONFINS_ALIQ,          ');
        QueryEditar.SQL.Add('     NFI_CONFINS_VALOR = :NFI_CONFINS_VALOR,        ');
        QueryEditar.SQL.Add('     NFI_CONFINS_NAT_REC = :NFI_CONFINS_NAT_REC,    ');
        QueryEditar.SQL.Add('     NFI_PIS_NAT_REC = :NFI_PIS_NAT_REC             ');
        QueryEditar.SQL.Add(' where (NFI_EMPRESA = :NFI_EMPRESA) and             ');
        QueryEditar.SQL.Add('       (NFI_NOTA_FISCAL = :NFI_NOTA_FISCAL) and     ');
        QueryEditar.SQL.Add('       (NFI_SEQUENCIA = :NFI_SEQUENCIA)             ');

        QueryEditar.ParamByName('NFI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        QueryEditar.ParamByName('NFI_NOTA_FISCAL').AsInteger := Query.FieldByName('nfi_nota_fiscal').AsInteger;
        QueryEditar.ParamByName('NFI_SEQUENCIA').AsInteger := Query.FieldByName('nfi_sequencia').AsInteger;

        QueryEditar.ParamByName('NFI_PIS_CST').AsString := Query.FieldByName('prdt_pis_cst_sai').AsString;
        QueryEditar.ParamByName('NFI_PIS_BC').AsCurrency := Query.FieldByName('nfi_valor_total').AsCurrency;
        QueryEditar.ParamByName('NFI_PIS_ALIQ').AsCurrency := Query.FieldByName('prdt_pis_aliq_sai').AsCurrency;
        QueryEditar.ParamByName('NFI_PIS_VALOR').AsCurrency := ((Query.FieldByName('nfi_valor_total').AsCurrency * Query.FieldByName('prdt_pis_aliq_sai').AsCurrency) / 100);
        QueryEditar.ParamByName('NFI_CONFINS_CST').AsString := Query.FieldByName('prdt_pis_cst_sai').AsString;
        QueryEditar.ParamByName('NFI_CONFINS_BC').AsCurrency := Query.FieldByName('nfi_valor_total').AsCurrency;
        QueryEditar.ParamByName('NFI_CONFINS_ALIQ').AsCurrency := Query.FieldByName('prdt_confins_aliq_sai').AsCurrency;
        QueryEditar.ParamByName('NFI_CONFINS_VALOR').AsCurrency := ((Query.FieldByName('nfi_valor_total').AsCurrency * Query.FieldByName('prdt_confins_aliq_sai').AsCurrency) / 100);
        QueryEditar.ParamByName('NFI_CONFINS_NAT_REC').AsString := Query.FieldByName('prdt_confins_nat').AsString;
        QueryEditar.ParamByName('NFI_PIS_NAT_REC').AsString := Query.FieldByName('prdt_pis_nat').AsString;

        QueryEditar.ExecSQL;

        Query.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

end.
