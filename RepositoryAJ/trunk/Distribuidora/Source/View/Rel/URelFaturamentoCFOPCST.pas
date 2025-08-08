unit URelFaturamentoCFOPCST;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls,
  JvToolEdit, FireDAC.Stan.Param, Winapi.Windows,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.DateUtils,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Vcl.Mask, JvExMask, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, JvExStdCtrls, JvCombobox, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxGridCustomView, cxGrid, dxSkinsCore, dxSkinBasic, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxDateRanges, dxScrollbarAnnotations;

type
  TFrmRelFaturamentoCFOPCST = class(TFrmRelPadrao)
    fdqryRel_Imposto: TFDQuery;
    fdqryRel_ImpostoNFI_CFOP: TStringField;
    fdqryRel_ImpostoNFI_ICMS_ORIGEM: TStringField;
    fdqryRel_ImpostoNFI_ICMS_CST: TStringField;
    fdqryRel_ImpostoVALOR_ICMS: TBCDField;
    fdqryRel_ImpostoNFI_ICMS_CSOSN: TStringField;
    fdqryRel_ImpostoNOP_TIPO: TStringField;
    fdqryRel_ImpostoVALOR_FATURADO: TBCDField;
    fdqryRel_ImpostoBASE_ICMS: TBCDField;
    fdqryRel_ImpostoVALOR_IPI: TBCDField;
    fdqryRel_ImpostoVALOR_COFINS: TBCDField;
    fdqryRel_ImpostoVALOR_PIS: TBCDField;
    fdqryRel_ImpostoVALOR_ST: TBCDField;
    fdmtbGrupos: TFDMemTable;
    fdqryGruposGRU_ID: TStringField;
    fdqryGruposGRU_DESCRICAO: TStringField;
    dsProdutos: TDataSource;
    fdmtbCfop: TFDMemTable;
    dsCfop: TDataSource;
    pnl2: TPanel;
    grp2: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnl3: TPanel;
    cxgrd1: TcxGrid;
    cxgrdbtblvwParcelasDBTableView11: TcxGridDBTableView;
    cxgrdlvlParcelasLevel11: TcxGridLevel;
    cxgrdbclmnParcelasDBTableView11CFOP_ID: TcxGridDBColumn;
    cxgrdParcelas: TcxGrid;
    cxgrdbtblvwParcelasDBTableView1: TcxGridDBTableView;
    cxgrdlvlParcelasLevel1: TcxGridLevel;
    grpProdutos: TGroupBox;
    btnIncluirProduto: TBitBtn;
    btnExcluirProduto: TBitBtn;
    grpCFOP: TGroupBox;
    btnIncluirCFOP: TBitBtn;
    btnExcluirCFOP: TBitBtn;
    fdqryCfopCFOP_ID: TStringField;
    cxgrdCadastroParcelasDBTableView1GRU_ID: TcxGridDBColumn;
    cxgrdCadastroParcelasDBTableView1GRU_DESCRICAO: TcxGridDBColumn;
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnIncluirCFOPClick(Sender: TObject);
    procedure btnExcluirCFOPClick(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnExcluirProdutoClick(Sender: TObject);
  private
    { Private declarations }
    procedure ImprimirRelatorio;
    procedure PreencherFiltros;
    procedure AbrirQueryImposto(pCfop, pGrupo: string);
    procedure FecharQueryImposto;
  public
    { Public declarations }
  end;

var
  FrmRelFaturamentoCFOPCST: TFrmRelFaturamentoCFOPCST;
  vLinha : integer;
  vDataInicial, vDataFinal: TDate;
  vCFOP, vGrupo: string;

implementation

{$R *.dfm}

uses UClassGlobal, UntPesquisar, UClassCFOP, UDMCfop, UDMProdGrupo,
  UClassProdGrupo;

procedure TFrmRelFaturamentoCFOPCST.AbrirQueryImposto(pCfop, pGrupo: string);
var
  SqlPadrao: String;
begin
  fdqryRel_Imposto.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(fdqryRel_Imposto);
  fdqryRel_Imposto.SQL.Clear;
  fdqryRel_Imposto.SQL.Add(SqlPadrao);
  fdqryRel_Imposto.SQL.Add(' where (tb_nota_fiscal_item.nfi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  fdqryRel_Imposto.SQL.Add(' and (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                                                                                                                             ');
  fdqryRel_Imposto.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between :data_inicial and :data_final)                                                                                                         ');

  if (pCfop <> EmptyStr) then
  begin
    fdqryRel_Imposto.SQL.Add(' and (' + pCfop + ')');
  end;

  if (vGrupo <> EmptyStr) then
  begin
    fdqryRel_Imposto.SQL.Add(' and (' + pGrupo + ')');
  end;

  fdqryRel_Imposto.SQL.Add(' and (                                                                              ');
  fdqryRel_Imposto.SQL.Add('       ( ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E'')) ');
  fdqryRel_Imposto.SQL.Add('       and                                                                          ');
  fdqryRel_Imposto.SQL.Add('         (tb_natureza_operacao.nop_emitir_receber = ''E''))                         ');
  fdqryRel_Imposto.SQL.Add('       or                                                                           ');
  fdqryRel_Imposto.SQL.Add('       (tb_natureza_operacao.nop_emitir_receber = ''R'')                            ');
  fdqryRel_Imposto.SQL.Add('     )                                                                              ');

  fdqryRel_Imposto.SQL.Add(' group by tb_natureza_operacao.nop_tipo, tb_nota_fiscal_item.nfi_cfop, tb_nota_fiscal_item.nfi_icms_origem, tb_nota_fiscal_item.nfi_icms_cst, tb_nota_fiscal_item.nfi_icms_csosn  ');
  fdqryRel_Imposto.SQL.Add(' order by tb_natureza_operacao.nop_tipo desc                                                                                                                                      ');

  fdqryRel_Imposto.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  fdqryRel_Imposto.ParamByName('data_inicial').AsDate   := vDataInicial;
  fdqryRel_Imposto.ParamByName('data_final').AsDate     := vDataFinal;
  fdqryRel_Imposto.Open();
end;

procedure TFrmRelFaturamentoCFOPCST.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;
      ImprimirRelatorio;
    finally
      FecharQueryImposto;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelFaturamentoCFOPCST.btnExcluirCFOPClick(Sender: TObject);
begin
  inherited;
  if (fdmtbCfop.RecordCount > 0) then
  begin
    fdmtbCfop.Delete;
    fdmtbCfop.Refresh;
  end;
end;

procedure TFrmRelFaturamentoCFOPCST.btnExcluirProdutoClick(Sender: TObject);
begin
  inherited;
  if (fdmtbGrupos.RecordCount > 0) then
  begin
    fdmtbGrupos.Delete;
    fdmtbGrupos.Refresh;
  end;
end;

procedure TFrmRelFaturamentoCFOPCST.btnIncluirCFOPClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCFOP.RetornarQueryListaPesquisaCFOP, 630, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CFOP';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        fdmtbCfop.Open;
        fdmtbCfop.Insert;
          fdqryCfopCFOP_ID.AsString := DMCFOP.fdqryLISTA_PESQUISA_CFOPCFOP_CODIGO.AsString;
        fdmtbCfop.Post;
        fdmtbCfop.Refresh;
      end;
    finally
      FrmPesquisar.Release;
      UClassCFOP.FecharQueryListaPesquisaCFOP;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelFaturamentoCFOPCST.btnIncluirProdutoClick(Sender: TObject);
begin
  inherited;
  try
    UClassProdGrupo.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupos de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      fdmtbGrupos.Open;
      fdmtbGrupos.Insert;
        fdqryGruposGRU_ID.AsInteger       := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsInteger;
        fdqryGruposGRU_DESCRICAO.AsString := Copy(DMProdGrupo.fdqryLISTA_GRUPOPGRU_DESCRICAO.AsString, 1, 70);
      fdmtbGrupos.Post;
      fdmtbGrupos.Refresh;
    end;
  finally
    FrmPesquisar.Release;
    UClassProdGrupo.FecharQueryLista;
  end;
end;

procedure TFrmRelFaturamentoCFOPCST.FecharQueryImposto;
begin
  fdqryRel_Imposto.Close;
end;

procedure TFrmRelFaturamentoCFOPCST.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.SetFocus;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
end;

procedure TFrmRelFaturamentoCFOPCST.ImprimirRelatorio;
//var
//  vTotalSaida, vICMSSaida, vTotalEntrada, vICMSEntrada: Currency;
//  vSubSaida, vSubSBase, vSubSIcms, vSubSST, vSubSIpi, vSubSPis, vSubSCofins: Currency;
//  vSubEntrada, vSubEBase, vSubEIcms, vSubEST, vSubEIpi, vSubEPis, vSubECofins: Currency;
//  vEntradaSaida: string; // Variavel para controlar quando mudar de saida para entrada
//  procedure IncrementaLinha();
//  begin
//    if (vLinha = 65) then
//      RDprint.Novapagina
//    else
//      vLinha := vLinha + 1;
//  end;
begin
//  AbrirQueryImposto(vCFOP, vGrupo);
//  vEntradaSaida := EmptyStr;
//  vTotalSaida   := 0;
//  vICMSSaida    := 0;
//  vSubSaida     := 0;
//  vSubSBase     := 0;
//  vSubSIcms     := 0;
//  vSubSST       := 0;
//  vSubSIpi      := 0;
//  vSubSPis      := 0;
//  vSubSCofins   := 0;
//  vSubEntrada   := 0;
//  vSubEBase     := 0;
//  vSubEIcms     := 0;
//  vSubEST       := 0;
//  vSubEIpi      := 0;
//  vSubEPis      := 0;
//  vSubECofins   := 0;
//  RDprint.Abrir;
//  fdqryRel_Imposto.First;
//  while not (fdqryRel_Imposto.Eof) do
//  begin
//
//    if (vEntradaSaida <> fdqryRel_ImpostoNOP_TIPO.AsString) then
//    begin
//      if (fdqryRel_ImpostoNOP_TIPO.AsString = 'S') then
//        RDprint.ImpF(vLinha, 02, 'SAIDAS', [negrito])
//      else
//      begin
//        IncrementaLinha;
//        RDprint.ImpF(vLinha, 02, 'ENTRADAS', [negrito]);
//      end;
//      IncrementaLinha;
//    end;
//
//    RDprint.ImpF(vLinha, 02, fdqryRel_ImpostoNFI_CFOP.AsString, [comp17]);
//
//    if (fdqryRel_ImpostoNFI_ICMS_CST.AsString <> EmptyStr) then
//      RDprint.ImpF(vLinha, 08, fdqryRel_ImpostoNFI_ICMS_ORIGEM.AsString + fdqryRel_ImpostoNFI_ICMS_CST.AsString, [comp17])
//    else
//    if (fdqryRel_ImpostoNFI_ICMS_CSOSN.AsString <> EmptyStr) then
//      RDprint.ImpF(vLinha, 08, fdqryRel_ImpostoNFI_ICMS_ORIGEM.AsString + fdqryRel_ImpostoNFI_ICMS_CSOSN.AsString, [comp17]);
//
//    RDprint.ImpVal(vLinha, 16, '#,###,##0.00', fdqryRel_ImpostoVALOR_FATURADO.AsCurrency, [comp17]);
//    RDprint.ImpVal(vLinha, 28, '#,###,##0.00', fdqryRel_ImpostoBASE_ICMS.AsCurrency, [comp17]);
//    RDprint.ImpVal(vLinha, 40, '#,###,##0.00', fdqryRel_ImpostoVALOR_ICMS.AsCurrency, [comp17]);
//    RDprint.ImpVal(vLinha, 52, '#,###,##0.00', fdqryRel_ImpostoVALOR_ST.AsCurrency, [comp17]);
//    RDprint.ImpVal(vLinha, 64, '#,###,##0.00', fdqryRel_ImpostoVALOR_IPI.AsCurrency, [comp17]);
//    RDprint.ImpVal(vLinha, 76, '#,###,##0.00', fdqryRel_ImpostoVALOR_PIS.AsCurrency, [comp17]);
//    RDprint.ImpVal(vLinha, 88, '#,###,##0.00', fdqryRel_ImpostoVALOR_COFINS.AsCurrency, [comp17]);
//
//    vEntradaSaida := fdqryRel_ImpostoNOP_TIPO.AsString;
//    // Alimentar Totalizadores
//    if (fdqryRel_ImpostoNOP_TIPO.AsString = 'S') then
//    begin
//      vTotalSaida := vTotalSaida + fdqryRel_ImpostoVALOR_FATURADO.AsCurrency;
//      vICMSSaida  := vICMSSaida  + fdqryRel_ImpostoVALOR_ICMS.AsCurrency;
//      vSubSaida   := vSubSaida   + fdqryRel_ImpostoVALOR_FATURADO.AsCurrency;
//      vSubSBase   := vSubSBase   + fdqryRel_ImpostoBASE_ICMS.AsCurrency;
//      vSubSIcms   := vSubSIcms   + fdqryRel_ImpostoVALOR_ICMS.AsCurrency;
//      vSubSST     := vSubSST     + fdqryRel_ImpostoVALOR_ST.AsCurrency;
//      vSubSIpi    := vSubSIpi    + fdqryRel_ImpostoVALOR_IPI.AsCurrency;
//      vSubSPis    := vSubSPis    + fdqryRel_ImpostoVALOR_PIS.AsCurrency;
//      vSubSCofins := vSubSCofins + fdqryRel_ImpostoVALOR_COFINS.AsCurrency;
//    end
//    else
//    if (fdqryRel_ImpostoNOP_TIPO.AsString = 'E') then
//    begin
//      vTotalEntrada := vTotalEntrada + fdqryRel_ImpostoVALOR_FATURADO.AsCurrency;
//      vICMSEntrada  := vICMSEntrada  + fdqryRel_ImpostoVALOR_ICMS.AsCurrency;
//      vSubEntrada   := vSubEntrada   + fdqryRel_ImpostoVALOR_FATURADO.AsCurrency;
//      vSubEBase     := vSubEBase     + fdqryRel_ImpostoBASE_ICMS.AsCurrency;
//      vSubEIcms     := vSubEIcms     + fdqryRel_ImpostoVALOR_ICMS.AsCurrency;
//      vSubEST       := vSubEST       + fdqryRel_ImpostoVALOR_ST.AsCurrency;
//      vSubEIpi      := vSubEIpi      + fdqryRel_ImpostoVALOR_IPI.AsCurrency;
//      vSubEPis      := vSubEPis      + fdqryRel_ImpostoVALOR_PIS.AsCurrency;
//      vSubECofins   := vSubECofins   + fdqryRel_ImpostoVALOR_COFINS.AsCurrency;
//    end;
//    IncrementaLinha;
//
//    fdqryRel_Imposto.Next;
//
//    if ((vEntradaSaida <> fdqryRel_ImpostoNOP_TIPO.AsString) or (fdqryRel_Imposto.Eof)) then
//    begin
//      if (vEntradaSaida = 'S') then
//      begin
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//        RDprint.ImpF(vLinha, 02, 'TOTAL DE SAIDAS:', [negrito] + [comp17]);
//        RDprint.ImpVal(vLinha, 16, '#,###,##0.00', vSubSaida, [negrito] + [comp17]);
//        RDprint.ImpVal(vLinha, 28, '#,###,##0.00', vSubSBase, [negrito] + [comp17]);
//        RDprint.ImpVal(vLinha, 40, '#,###,##0.00', vSubSIcms, [negrito] + [comp17]);
//        RDprint.ImpVal(vLinha, 52, '#,###,##0.00', vSubSST, [negrito] + [comp17]);
//        RDprint.ImpVal(vLinha, 64, '#,###,##0.00', vSubEIpi, [negrito] + [comp17]);
//        RDprint.ImpVal(vLinha, 76, '#,###,##0.00', vSubSPis, [negrito] + [comp17]);
//        RDprint.ImpVal(vLinha, 88, '#,###,##0.00', vSubSCofins, [negrito] + [comp17]);
//        IncrementaLinha;
//      end;
//      if (vEntradaSaida = 'E') then
//      begin
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//        RDprint.ImpF(vLinha, 02, 'TOTAL DE ENTRADAS:', [negrito] + [comp17]);
//        RDprint.ImpVal(vLinha, 16, '#,###,##0.00', vSubEntrada, [negrito] + [comp17]);
//        RDprint.ImpVal(vLinha, 28, '#,###,##0.00', vSubEBase, [negrito] + [comp17]);
//        RDprint.ImpVal(vLinha, 40, '#,###,##0.00', vSubEIcms, [negrito] + [comp17]);
//        RDprint.ImpVal(vLinha, 52, '#,###,##0.00', vSubEST, [negrito] + [comp17]);
//        RDprint.ImpVal(vLinha, 64, '#,###,##0.00', vSubEIpi, [negrito] + [comp17]);
//        RDprint.ImpVal(vLinha, 76, '#,###,##0.00', vSubEPis, [negrito] + [comp17]);
//        RDprint.ImpVal(vLinha, 88, '#,###,##0.00', vSubECofins, [negrito] + [comp17]);
//        IncrementaLinha;
//      end;
//    end;
//  end;
//
////  RDprint.LinhaH(vLinha, 01, 96, 0, false);
////  IncrementaLinha;
////  RDprint.ImpF(vLinha, 02, 'TOTAL GERAL ->         TOTAL SAIDA   ICMS SAIDA   TOTAL ENTRADA  ICMS ENTRADA ', [negrito]);
////  IncrementaLinha;
////  RDprint.ImpVal(vLinha, 24, '#,###,##0.00', vTotalSaida, []);
////  RDprint.ImpVal(vLinha, 39, '###,##0.00', vICMSSaida, []);
////  RDprint.ImpVal(vLinha, 53, '#,###,##0.00', vTotalEntrada, []);
////  RDprint.ImpVal(vLinha, 69, '###,##0.00', vICMSEntrada, []);
////  IncrementaLinha;
////  RDprint.LinhaH(vLinha, 01, 96, 0, false);
//  RDprint.Fechar;

end;

procedure TFrmRelFaturamentoCFOPCST.PreencherFiltros;
begin
  vCFOP         := EmptyStr;
  vGrupo        := EmptyStr;
  vDataInicial  := edtDataInicial.Date;
  vDataFinal    := edtDataFinal.Date;

  if (fdmtbCfop.RecordCount > 0) then
  begin
    fdmtbCfop.First;
    while not(fdmtbCfop.Eof) do
    begin
      vCFOP := vCFOP + '(tb_nota_fiscal_item.nfi_cfop = ' + QuotedStr(fdqryCfopCFOP_ID.AsString) + ')' ;
      fdmtbCfop.Next;
      if not(fdmtbCfop.Eof) then
        vCFOP := vCFOP + ' or ';
    end;
  end;

  if (fdmtbGrupos.RecordCount > 0) then
  begin
    fdmtbGrupos.First;
    while not(fdmtbGrupos.Eof) do
    begin
      vGrupo := vGrupo + '(tb_produto.prd_grupo = ' + QuotedStr(fdqryGruposGRU_ID.AsString) + ')' ;
      fdmtbGrupos.Next;
      if not(fdmtbGrupos.Eof) then
        vGrupo := vGrupo + ' or ';
    end;
  end;
end;

procedure TFrmRelFaturamentoCFOPCST.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
//         10        20        30        40        50        60        70        80        90    96
//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                                     RAZAO SOCIAL DA EMPRESA
// LISTAGEM DE IMPOSTO POR CFOP E CST
// PERIODO DE DD/MM/AAAA A DD/MM/AAAA                         EMISSAO: 01/01/9999         PAG: 999
//------------------------------------------------------------------------------------------------
// CFOP  CST   VLR FATURADO       VLR ICMS
//------------------------------------------------------------------------------------------------
// SAIDAS
// 5101  000   #,###,##0.00   #,###,##0.00
// 5101  090   #,###,##0.00   #,###,##0.00
//
// ENTRADAS
// 1101  000   #,###,##0.00   #,###,##0.00
// 1101  090   #,###,##0.00   #,###,##0.00
//------------------------------------------------------------------------------------------------
// TOTAL GERAL ->         TOTAL SAIDA   ICMS SAIDA   TOTAL ENTRADA  ICMS ENTRADA
//                       0.000.000,00   000.000,00    0.000.000,00    000.000,00
//------------------------------------------------------------------------------------------------
//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [negrito]);
//  RDprint.ImpF(03, 02, 'LISTAGEM DE IMPOSTO POR CFOP E CST' , [negrito]);
//  RDprint.ImpF(04, 02, 'PERIODO DE ' + FormatDateTime('dd/mm/yyyy', edtDataInicial.Date) + ' A ' + FormatDateTime('dd/mm/yyyy', edtDataFinal.Date), []);
//  RDprint.ImpF(04, 60, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), []);
//  RDprint.ImpF(04, 88, 'PAG: ' + IntToStr(Pagina), []);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//  RDprint.ImpF(06, 02, 'CFOP    CST         VLR FATURADO        BASE ICMS         VLR ICMS           VLR ST          VLR IPI          VLR PIS       VLR COFINS' , [negrito] + [comp17]);
//  RDprint.LinhaH(07, 01, 96, 0, false);
//  vLinha := 8;
end;

end.
