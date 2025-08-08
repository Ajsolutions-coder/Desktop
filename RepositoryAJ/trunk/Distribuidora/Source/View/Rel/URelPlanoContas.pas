unit URelPlanoContas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, JvToolEdit, Vcl.Mask, JvExMask,
  cxTextEdit, JvExStdCtrls, JvCombobox, System.DateUtils, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TFrmRelPlanoContas = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpValores: TGroupBox;
    cbbValores: TJvComboBox;
    pnl3: TPanel;
    grpPlanoContas: TGroupBox;
    edtCodigoPlano: TJvComboEdit;
    edtDescricaoPlano: TcxTextEdit;
    pnl4: TPanel;
    grpCaixa: TGroupBox;
    edtCodigoCaixa: TJvComboEdit;
    edtNomeCaixa: TcxTextEdit;
    grpTipoRel: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    grpTipoMovimento: TGroupBox;
    cbbTipoMovimento: TJvComboBox;
    pnl2: TPanel;
    grpDataEmissao: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpTipoData: TGroupBox;
    cbbTipoData: TJvComboBox;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoPlanoButtonClick(Sender: TObject);
    procedure edtCodigoCaixaButtonClick(Sender: TObject);
    procedure edtCodigoCaixaExit(Sender: TObject);
    procedure edtCodigoPlanoExit(Sender: TObject);
    procedure cbbTipoDataExit(Sender: TObject);
    procedure cbbStatusExit(Sender: TObject);

  private
    { Private declarations }
    procedure ImprimirRelatorio();
    procedure ImprimirMovimentacoesBancaria();
    procedure ImprimirMovimentacoesCaixa();
    procedure ImprimirRecebimentos();
    procedure ImprimirPagamentos();
    procedure PreencherFiltros;
    procedure IncrementaLinha();
    procedure CarregarDadosCaixa();
    procedure CarregarDadosPlanoContas();

  public
    { Public declarations }
  end;

var
  FrmRelPlanoContas: TFrmRelPlanoContas;
  vTitulo, vTipoMov, vComValor, vFiltro, vCaixa, vPlanoContas, vStatus, vTipoData, vBanco: string;
  vDataInicial, vDataFinal: TDate;
  vLinha: Integer;

implementation

{$R *.dfm}

uses UClassGlobal, UClassPlanoContas, UDMPlanoContas, UntPesquisar, UClassCaixa,
  UDMCaixa, UClassBanco, UDMBanco;

procedure TFrmRelPlanoContas.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros; //Preencho as variaveis necessarias
      if (vDataFinal < vDataInicial) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
      end;
      UClassPlanoContas.AbrirQueryRelatorio(StrToIntDef(vCaixa, 0),
                                                        StrToIntDef(vPlanoContas, 0),
                                                        vTipoMov,
                                                        vComValor,
                                                        vStatus,
                                                        vTipoData,
                                                        vBanco,
                                                        vDataInicial,
                                                        vDataFinal);
      if (DmPlanoContas.fdqryRel_Plano_Contas.RecordCount > 0) then
        ImprimirRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
    finally
      UClassPlanoContas.FecharQueryRelatorio;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPlanoContas.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  edtNomeCaixa.Clear;
  if (edtCodigoCaixa.Text = EmptyStr) then
  begin
    edtNomeCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(edtCodigoCaixa.Text));
  try
    if (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      edtCodigoCaixa.Clear;
      edtCodigoCaixa.SetFocus;
      Exit;
    end;
    edtNomeCaixa.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmRelPlanoContas.CarregarDadosPlanoContas;
Var
  objContaPai: TPlanoConta;
begin
  edtDescricaoPlano.Clear;
  vPlanoContas := EmptyStr;
  if (edtCodigoPlano.Text = EmptyStr) then
    Exit;
  objContaPai := UClassPlanoContas.RetornaDadosPlanoConta(0, Trim(edtCodigoPlano.Text));
  if (objContaPai.pCodigo = '0') then
  begin
    if (Trim(edtCodigoPlano.Text) <> '0') then
    begin
      MessageDlg('Plano de Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
      edtCodigoPlano.Clear;
      edtCodigoPlano.SetFocus;
      Exit;
    end;
  end;
  vPlanoContas           := IntToStr(objContaPai.pId);
  edtCodigoPlano.Text    := objContaPai.pCodigo;
  edtDescricaoPlano.Text := objContaPai.pDescricao;
end;

procedure TFrmRelPlanoContas.cbbStatusExit(Sender: TObject);
begin
  inherited;
  if (cbbStatus.ItemIndex = 2) then
    cbbTipoData.ItemIndex := 2;

  cbbTipoData.Enabled := (cbbStatus.ItemIndex <> 2)
end;

procedure TFrmRelPlanoContas.cbbTipoDataExit(Sender: TObject);
begin
  inherited;
  if (cbbTipoData.ItemIndex = 2) then
    cbbStatus.ItemIndex := 2;
end;

procedure TFrmRelPlanoContas.edtCodigoCaixaButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassCaixa.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCaixa.fdqryLISTA_CAIXA, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoCaixa.Text := DMCaixa.fdqryLISTA_CAIXACAX_ID.AsString;
      CarregarDadosCaixa;
      edtCodigoCaixa.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryLista;
  end;
end;

procedure TFrmRelPlanoContas.edtCodigoCaixaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPlanoContas.edtCodigoPlanoButtonClick(Sender: TObject);
var
  vTipo: string;
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, EmptyStr);
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoPlano.Text := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_CODIGO.AsString;
      CarregarDadosPlanoContas;
      edtCodigoPlano.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmRelPlanoContas.edtCodigoPlanoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPlanoContas.FormShow(Sender: TObject);
begin
  inherited;
  vPlanoContas := EmptyStr;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
end;

procedure TFrmRelPlanoContas.ImprimirMovimentacoesBancaria;
var
  vLinhaIni, vLinhaFim: Integer;
begin
//  UClassPlanoContas.AbrirQueryRelatorioMovBanc(DmPlanoContas.fdqryRel_Plano_ContasPLC_ID.AsInteger, EmptyStr, vStatus, vTipoData, vDataInicial, vDataFinal);
//  try
//    if (DmPlanoContas.fdqryRel_Plano_Contas_Banc.RecordCount > 0) then
//    begin
//      if (vLinha > 60) then
//        RDprint.Novapagina;
//      RDprint.ImpF(vLinha, 02, ' MOVIMENTACOES DE CONTA BANCARIA ' , [comp20]);
//      IncrementaLinha;
//      vLinhaIni := vLinha;
//      IncrementaLinha;
//      RDprint.ImpF(vLinha, 03, 'COD MOV  EMISSAO                  NR CONTA            HISTORICO                     VALOR   ' , [comp12, negrito]);
//      if (vTipoData = 'R') then
//        RDprint.ImpF(vLinha, 24, 'COMPENSAÇÃO' , [comp12, negrito])
//      else
//        RDprint.ImpF(vLinha, 24, 'AGENDAMENTO' , [comp12, negrito]);
//      IncrementaLinha;
//      DmPlanoContas.fdqryRel_Plano_Contas_Banc.First;
//      while not(DmPlanoContas.fdqryRel_Plano_Contas_Banc.Eof) do
//      begin
//        RDprint.ImpVal(vLinha, 03, '0000000', DmPlanoContas.fdqryRel_Plano_Contas_BancCBCM_ID.AsInteger, [comp12]);
//        RDprint.ImpF(vLinha, 12, FormatDateTime('dd/mm/yyyy', DmPlanoContas.fdqryRel_Plano_Contas_BancCBCM_DT_EMISSAO.AsDateTime), [comp12]);
//        if (vTipoData = 'R') then
//          RDprint.ImpF(vLinha, 25, FormatDateTime('dd/mm/yyyy', DmPlanoContas.fdqryRel_Plano_Contas_BancCBCM_DT_COMPENSADO.AsDateTime), [comp12])
//        else
//          RDprint.ImpF(vLinha, 25, FormatDateTime('dd/mm/yyyy', DmPlanoContas.fdqryRel_Plano_Contas_BancCBCM_DT_AGENDADO.AsDateTime), [comp12]);
//        RDprint.ImpF(vLinha, 37, Copy(DmPlanoContas.fdqryRel_Plano_Contas_BancCBC_NUMERO_CONTA.AsString, 01, 18), [comp12]);
//        RDprint.ImpF(vLinha, 56, Copy(DmPlanoContas.fdqryRel_Plano_Contas_BancCBCM_HISTORICO.AsString, 01, 28), [comp12]);
//        RDprint.ImpVal(vLinha, 86, '###,##0.00', DmPlanoContas.fdqryRel_Plano_Contas_BancCBCM_VALOR.AsCurrency, [comp12]);
//        IncrementaLinha;
//        if (vLinha = 65) then
//        begin
//          RDprint.Box(vLinhaIni, 02, 66, 96, False);
//          IncrementaLinha;
//          vLinhaIni := 8;
//          IncrementaLinha;
//        end;
//        DmPlanoContas.fdqryRel_Plano_Contas_Banc.Next;
//      end;
//      vLinhaFim := vLinha;
//      RDprint.Box(vLinhaIni, 02, vLinhaFim, 96, False);
//      IncrementaLinha;
//    end;
//  finally
//    UClassPlanoContas.FecharQueryRelatorioMovCaixa;
//  end;
end;

procedure TFrmRelPlanoContas.ImprimirMovimentacoesCaixa;
var
  vLinhaIni, vLinhaFim: Integer;
begin
//  UClassPlanoContas.AbrirQueryRelatorioMovCaixa(DmPlanoContas.fdqryRel_Plano_ContasPLC_ID.AsInteger, StrToIntDef(vCaixa, 0), vStatus, vTipoData, vDataInicial, vDataFinal);
//  try
//    if (DmPlanoContas.fdqryRel_Plano_Contas_Mov.RecordCount > 0) then
//    begin
//      if (vLinha > 60) then
//        RDprint.Novapagina;
//      RDprint.ImpF(vLinha, 02, ' MOVIMENTACOES DE CAIXA ' , [comp20]);
//      IncrementaLinha;
//      vLinhaIni := vLinha;
//      IncrementaLinha;
//      RDprint.ImpF(vLinha, 03, 'COD MOV  EMISSAO                  CAIXA              HISTORICO                     VALOR   ' , [comp12, negrito]);
//      if (vTipoData = 'R') then
//        RDprint.ImpF(vLinha, 24, 'COMPENSAÇÃO' , [comp12, negrito])
//      else
//        RDprint.ImpF(vLinha, 24, 'AGENDAMENTO' , [comp12, negrito]);
//      IncrementaLinha;
//      DmPlanoContas.fdqryRel_Plano_Contas_Mov.First;
//      while not(DmPlanoContas.fdqryRel_Plano_Contas_Mov.Eof) do
//      begin
//        RDprint.ImpVal(vLinha, 03, '0000000', DmPlanoContas.fdqryRel_Plano_Contas_MovMOV_ID.AsInteger, [comp12]);
//        RDprint.ImpF(vLinha, 12, FormatDateTime('dd/mm/yyyy', DmPlanoContas.fdqryRel_Plano_Contas_MovMOV_DT_EMISSAO.AsDateTime), [comp12]);
//        if (vTipoData = 'R') then
//          RDprint.ImpF(vLinha, 25, FormatDateTime('dd/mm/yyyy', DmPlanoContas.fdqryRel_Plano_Contas_MovMOV_DT_COMPENSADO.AsDateTime), [comp12])
//        else
//          RDprint.ImpF(vLinha, 25, FormatDateTime('dd/mm/yyyy', DmPlanoContas.fdqryRel_Plano_Contas_MovMOV_DT_AGENDADO.AsDateTime), [comp12]);
//        RDprint.ImpF(vLinha, 37, Copy(FormatFloat('000', DmPlanoContas.fdqryRel_Plano_Contas_MovMOV_CAIXA.AsInteger) + ' - ' + DmPlanoContas.fdqryRel_Plano_Contas_MovCAX_DESCRICAO.AsString, 01, 18), [comp12]);
//        RDprint.ImpF(vLinha, 56, Copy(DmPlanoContas.fdqryRel_Plano_Contas_movMOV_HISTORICO.AsString, 01, 28), [comp12]);
//        RDprint.ImpVal(vLinha, 86, '###,##0.00', DmPlanoContas.fdqryRel_Plano_Contas_movMOV_VALOR.AsCurrency, [comp12]);
//        IncrementaLinha;
//        if (vLinha = 65) then
//        begin
//          RDprint.Box(vLinhaIni, 02, 66, 96, False);
//          IncrementaLinha;
//          vLinhaIni := 8;
//          IncrementaLinha;
//        end;
//        DmPlanoContas.fdqryRel_Plano_Contas_Mov.Next;
//      end;
//      vLinhaFim := vLinha;
//      RDprint.Box(vLinhaIni, 02, vLinhaFim, 96, False);
//      IncrementaLinha;
//    end;
//  finally
//    UClassPlanoContas.FecharQueryRelatorioMovCaixa;
//  end;
end;

procedure TFrmRelPlanoContas.ImprimirPagamentos;
var
  vLinhaIni, vLinhaFim: Integer;
begin
//  UClassPlanoContas.AbrirQueryRelatorioPag(DmPlanoContas.fdqryRel_Plano_ContasPLC_ID.AsInteger,
//                                           StrToIntDef(vCaixa, 0),
//                                           vStatus,
//                                           vTipoData,
//                                           vDataInicial,
//                                           vDataFinal);
//  try
//    if (DmPlanoContas.fdqryRel_Plano_Contas_Pag.RecordCount > 0) then
//    begin
//      if (vLinha > 60) then
//        RDprint.Novapagina;
//      RDprint.ImpF(vLinha, 02, ' PAGAMENTOS ' , [comp20]);
//      IncrementaLinha;
//      vLinhaIni := vLinha;
//      IncrementaLinha;
//      RDprint.ImpF(vLinha, 03, 'DOCUMENTO  EMISSAO                 FORNEC.  RAZAO SOCIAL                           VALOR   ' , [comp12, negrito]);
//      if (vTipoData = 'R') then
//        RDprint.ImpF(vLinha, 26, 'DT.PAG.' , [comp12, negrito])
//      else
//        RDprint.ImpF(vLinha, 26, 'VENCIMENTO' , [comp12, negrito]);
//      IncrementaLinha;
//      DmPlanoContas.fdqryRel_Plano_Contas_Pag.First;
//      while not(DmPlanoContas.fdqryRel_Plano_Contas_Pag.Eof) do
//      begin
//        RDprint.ImpF(vLinha, 03, Copy(DmPlanoContas.fdqryRel_Plano_Contas_PagPAG_DOCUMENTO.AsString, 01, 10), [comp12]);
//        RDprint.ImpF(vLinha, 14, FormatDateTime('dd/mm/yyyy', DmPlanoContas.fdqryRel_Plano_Contas_PagPAG_DT_EMISSAO.AsDateTime), [comp12]);
//        RDprint.ImpF(vLinha, 26, FormatDateTime('dd/mm/yyyy', DmPlanoContas.fdqryRel_Plano_Contas_PagPIT_DT_ACAO.AsDateTime), [comp12]);
//        RDprint.ImpVal(vLinha, 38, '0000000', DmPlanoContas.fdqryRel_Plano_Contas_PagPAG_FORNECEDOR.AsInteger, [comp12]);
//        RDprint.ImpF(vLinha, 47, Copy(DmPlanoContas.fdqryRel_Plano_Contas_PagFOR_RSOCIAL_NOME.AsString, 01, 38), [comp12]);
//        RDprint.ImpVal(vLinha, 86, '###,##0.00', DmPlanoContas.fdqryRel_Plano_Contas_PagPIT_VALOR.AsCurrency, [comp12]);
//        IncrementaLinha;
//        if (vLinha = 65) then
//        begin
//          RDprint.Box(vLinhaIni, 02, 66, 96, False);
//          IncrementaLinha;
//          vLinhaIni := 8;
//          IncrementaLinha;
//        end;
//        DmPlanoContas.fdqryRel_Plano_Contas_Pag.Next;
//      end;
//      vLinhaFim := vLinha;
//      RDprint.Box(vLinhaIni, 02, vLinhaFim, 96, False);
//      IncrementaLinha;
//    end;
//  finally
//    UClassPlanoContas.FecharQueryRelatorioPag;
//  end;
end;

procedure TFrmRelPlanoContas.ImprimirRecebimentos;
var
  vLinhaIni, vLinhaFim: Integer;
begin
//  UClassPlanoContas.AbrirQueryRelatorioRec(DmPlanoContas.fdqryRel_Plano_ContasPLC_ID.AsInteger,
//                                           StrToIntDef(vCaixa, 0),
//                                           vStatus,
//                                           vTipoData,
//                                           vDataInicial,
//                                           vDataFinal);
//  try
//    if (DmPlanoContas.fdqryRel_Plano_Contas_Rec.RecordCount > 0) then
//    begin
//      if (vLinha > 60) then
//        RDprint.Novapagina;
//      RDprint.ImpF(vLinha, 02, ' RECEBIMENTOS ' , [comp20]);
//      IncrementaLinha;
//      vLinhaIni := vLinha;
//      IncrementaLinha;
//      RDprint.ImpF(vLinha, 03, 'DOCUMENTO  EMISSAO                 CLIENTE  RAZAO SOCIAL                           VALOR   ' , [comp12, negrito]);
//      if (vTipoData = 'R') then
//        RDprint.ImpF(vLinha, 26, 'DT.RECEB.' , [comp12, negrito])
//      else
//        RDprint.ImpF(vLinha, 26, 'VENCIMENTO' , [comp12, negrito]);
//      IncrementaLinha;
//      DmPlanoContas.fdqryRel_Plano_Contas_Rec.First;
//      while not(DmPlanoContas.fdqryRel_Plano_Contas_Rec.Eof) do
//      begin
//        RDprint.ImpF(vLinha, 03, Copy(DmPlanoContas.fdqryRel_Plano_Contas_RecREC_DOCUMENTO.AsString, 01, 10), [comp12]);
//        RDprint.ImpF(vLinha, 14, FormatDateTime('dd/mm/yyyy', DmPlanoContas.fdqryRel_Plano_Contas_RecREC_DT_EMISSAO.AsDateTime), [comp12]);
//        RDprint.ImpF(vLinha, 26, FormatDateTime('dd/mm/yyyy', DmPlanoContas.fdqryRel_Plano_Contas_RecRIT_DT_ACAO.AsDateTime), [comp12]);
//        RDprint.ImpVal(vLinha, 38, '0000000', DmPlanoContas.fdqryRel_Plano_Contas_RecREC_CLIENTE.AsInteger, [comp12]);
//        RDprint.ImpF(vLinha, 47, Copy(DmPlanoContas.fdqryRel_Plano_Contas_RecCLI_RSOCIAL_NOME.AsString, 01, 38), [comp12]);
//        RDprint.ImpVal(vLinha, 86, '###,##0.00', DmPlanoContas.fdqryRel_Plano_Contas_RecRIT_VALOR.AsCurrency, [comp12]);
//        IncrementaLinha;
//        if (vLinha = 65) then
//        begin
//          RDprint.Box(vLinhaIni, 02, 66, 96, False);
//          IncrementaLinha;
//          vLinhaIni := 8;
//          IncrementaLinha;
//        end;
//        DmPlanoContas.fdqryRel_Plano_Contas_Rec.Next;
//      end;
//      vLinhaFim := vLinha;
//      RDprint.Box(vLinhaIni, 02, vLinhaFim, 96, False);
//      IncrementaLinha;
//    end;
//  finally
//    UClassPlanoContas.FecharQueryRelatorioRec;
//  end;
end;

procedure TFrmRelPlanoContas.IncrementaLinha();
begin
//  if (vLinha = 65) then
//    RDprint.Novapagina
//  else
//    vLinha := vLinha + 1;
end;

procedure TFrmRelPlanoContas.ImprimirRelatorio;
var
  vTotalReceita, vTotalDespesas: Currency;
begin
//  try
//    vTotalReceita := 0;
//    vTotalDespesas := 0;
//    RDprint.Abrir;
//    DmPlanoContas.fdqryRel_Plano_Contas.First;
//    while not(DmPlanoContas.fdqryRel_Plano_Contas.Eof) do
//    begin
//      if (DmPlanoContas.fdqryRel_Plano_ContasPLC_TIPO_CONTA.AsString = 'R') and (DmPlanoContas.fdqryRel_Plano_ContasPLC_PAI.AsString = '0') then
//        vTotalReceita := vTotalReceita + DmPlanoContas.fdqryRel_Plano_ContasVALOR.AsCurrency
//      else
//      if (DmPlanoContas.fdqryRel_Plano_ContasPLC_TIPO_CONTA.AsString = 'D') and (DmPlanoContas.fdqryRel_Plano_ContasPLC_PAI.AsString = '0') then
//        vTotalDespesas := vTotalDespesas + DmPlanoContas.fdqryRel_Plano_ContasVALOR.AsCurrency;
//
//      RDprint.ImpF(vLinha, 02, DmPlanoContas.fdqryRel_Plano_ContasPLC_CODIGO.AsString, [comp12, negrito]);
//      if (cbbTipoRelatorio.ItemIndex = 0) then
//      begin
//        RDprint.ImpF(vLinha, 16, DmPlanoContas.fdqryRel_Plano_ContasPLC_DESCRICAO.AsString, [comp12]);
//        RDprint.ImpVal(vLinha, 83, '##,###,##0.00', DmPlanoContas.fdqryRel_Plano_ContasVALOR.AsCurrency, [comp12]);
//        IncrementaLinha;
//      end
//      else
//      if (cbbTipoRelatorio.ItemIndex = 1) then
//      begin
//        RDprint.ImpF(vLinha, 16, DmPlanoContas.fdqryRel_Plano_ContasPLC_DESCRICAO.AsString, [comp12, negrito]);
//        RDprint.ImpVal(vLinha, 83, '##,###,##0.00', DmPlanoContas.fdqryRel_Plano_ContasVALOR.AsCurrency, [comp12, negrito]);
//        IncrementaLinha;
//
//        // Imprimir Movimentações Bancárias do plano de contas
//        ImprimirMovimentacoesBancaria;
//
//        // Imprimir Movimentações de caixa do plano de contas
//        ImprimirMovimentacoesCaixa;
//
//        // Imprimir Recebimentos do Plano de Contas
//        ImprimirRecebimentos;
//
//        // Imprimir Pagamentos do Plano de Contas
//        ImprimirPagamentos;
//      end;
//
//      DmPlanoContas.fdqryRel_Plano_Contas.Next;
//    end;
//
//    RDprint.LinhaH(vLinha, 01, 96, 0, false);
//    IncrementaLinha;
//    RDprint.ImpF(vLinha, 03,'TOTAL RECEITAS: ' + FormatCurr(',0.00', vTotalReceita), [comp12,  negrito]);
//    RDprint.ImpF(vLinha, 36,'TOTAL DESPESAS: ' + FormatCurr(',0.00', vTotalDespesas), [comp12,  negrito]);
//    RDprint.ImpF(vLinha, 69,'DIFERENCA: ' + FormatCurr(',0.00', (vTotalReceita - vTotalDespesas)), [comp12,  negrito]);
//    IncrementaLinha;
//    RDprint.LinhaH(vLinha, 01, 96, 0, false);
//    IncrementaLinha;
//  finally
//    RDprint.Fechar;
//  end;
end;

procedure TFrmRelPlanoContas.PreencherFiltros;
begin
  vTitulo := EmptyStr;
  vTipoMov   := EmptyStr;
  vComValor := EmptyStr;
  vFiltro := EmptyStr;
  vCaixa  :=   EmptyStr;
  vStatus  :=   EmptyStr;
  vTipoData  :=   EmptyStr;
  vBanco  :=   EmptyStr;
  vDataInicial := 0;
  vDataInicial := 0;

  vTitulo := 'PERIODO: ' + cbbTipoData.Text + ' DE ' + edtDataInicial.Text + ' ATE ' + edtDataFinal.Text;

  case (cbbTipoMovimento.ItemIndex) of
    0: vTipoMov := EmptyStr;
    1: vTipoMov := 'R';
    2: vTipoMov := 'D';
  end;

  if (vTipoMov <> EmptyStr) then
    vTitulo := vTitulo + ' - MOVIMENTO: ' + cbbTipoMovimento.Text;

  case (cbbValores.ItemIndex) of
    0: vComValor := EmptyStr;
    1: vComValor := 'S';
  end;

  if (vComValor <> EmptyStr) then
    vTitulo := vTitulo + ' - COM VALOR: ' + cbbValores.Text;

  case (cbbStatus.ItemIndex) of
    0: vStatus := 'T';
    1: vStatus := 'A';
    2: vStatus := 'R';
  end;

  if (vStatus <> EmptyStr) then
    vTitulo := vTitulo + ' - STATUS: ' + cbbStatus.Text;

  case (cbbTipoData.ItemIndex) of
    0: vTipoData := 'E';
    1: vTipoData := 'V';
    2: vTipoData := 'R';
  end;

  if (edtCodigoPlano.Text <> EmptyStr) then
  begin
    vTitulo := vTitulo + ' - PLANO CONTAS: ' + edtDescricaoPlano.Text;
  end;

  if (edtCodigoCaixa.Text <> EmptyStr) then
  begin
    vCaixa  := edtCodigoCaixa.Text;
    vTitulo := vTitulo + ' - CAIXA: ' + edtNomeCaixa.Text;
  end;

//  if (edtCodigoCaixa.Text <> EmptyStr) then
//  begin
//    vBanco  := edtCodigoBanco.Text;
//    vTitulo := vTitulo + ' - BANCO: ' + edtNomeBanco.Text;
//  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;
end;

procedure TFrmRelPlanoContas.RDprintNewPage(Sender: TObject; Pagina: Integer);
begin
  inherited;
{
                              RAZAO SOCIAL DA EMPRESA
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
 PLANO DE CONTAS                               EMISSAO: 01/01/9999   PAG: 999
------------------------------------------------------------------------------------------------
 CODIGO        PLANO CONTAS                                                       VALOR PERIODO
------------------------------------------------------------------------------------------------
 01            RECEITA                                                            00.001.000,00
 01.01         VENDAS		                                                               1.000,00
 02            DESPESAS                                                                  500,00
 02.01         DESPESAS VARIAVEIS                                                        200,00
 02.01.01      COMPRAS	                                                                 200,00
 02.02         DESPESAS FIXAS                                                            300,00
 02.02.01      LUZ                                                                       200,00
 02.02.02      TRANSPORTE                                                                300,00
------------------------------------------------------------------------------------------------
  TOTAL RECEITAS: ###,###,##0.00   TOTAL DESPESAS: ###,###,##0.00   DIFERENCA: ###,###,##0.00
------------------------------------------------------------------------------------------------
1             RECEITA                                                                 1.000,00
 1.1           VENDAS		                                                       1.000,00
 RECEBIMENTOS
  DOCUMENTO  EMISSAO     DT.RECEB.   CLIENTE  RAZAO SOCIAL                           VALOR
  123456-1   DD/MM/AAAA  DD/MM/AAAA  0000001  NOME DO CLIENTE                        000.000,00
  123456-1   DD/MM/AAAA  DD/MM/AAAA  0000001  NOME DO CLIENTE                        000.000,00
 2             DESPESAS                                                                  500,00
 2.1           DESPESAS VARIAVEIS                                                        200,00
 2.1.1         COMPRAS	                                                                 200,00
 PAGAMENTOS
  DOCUMENTO  EMISSAO     DT.PAG      CLIENTE  RAZAO SOCIAL                           VALOR
  123456-1   DD/MM/AAAA  DD/MM/AAAA  0000001  NOME DO CLIENTE                        000.000,00
 2.2           DESPESAS FIXAS:                                                           300,00
 2.2.1         LUZ                                                                       200,00
  MOVIMENTACOES CAIXA
  COD MOV  EMISSAO     COMPENSAÇÃO CAIXA               HISTORICO                     VALOR
  0000001  DD/MM/AAAA   DD/MM/AAAA 001 - CAIXA PRINCI  DESCRICAO DO MOVIMENTO TESTE  000.000,00
  0000001  DD/MM/AAAA   DD/MM/AAAA 001 - CAIXA         DESCRICAO DO MOVIMENTO TESTE  000.000,00
  0000001  DD/MM/AAAA   DD/MM/AAAA 001 - CAIXA         DESCRICAO DO MOVIMENTO TESTE  000.000,00
  RECEBIMENTOS
  DOCUMENTO  EMISSAO     DT.REC      CLIENTE  RAZAO SOCIAL                           VALOR
  123456-1   DD/MM/AAAA  DD/MM/AAAA  0000001  NOME DO CLIENTE                        000.000,00
  DOCUMENTO  EMISSAO     DT.PAG      FORNECEDOR RAZAO SOCIAL                         VALOR
 2.2.2         TRANSPORTE               0000001                                      300,00
------------------------------------------------------------------------------------------------
  TOTAL RECEITAS: ###,###,##0.00   TOTAL DESPESAS: ###,###,##0.00   DIFERENCA: ###,###,##0.00
------------------------------------------------------------------------------------------------
}

//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12, negrito]);
//  RDprint.ImpF(03, 02, vTitulo, [comp20, negrito]);
//  RDprint.ImpF(04, 02, ('RELATORIO DE PLANO DE CONTAS POR ' + vFiltro + ' ' + cbbTipoRelatorio.Text), [comp12, negrito]);
//  RDprint.ImpF(04, 63, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), [comp12,  negrito]);
//  RDprint.ImpF(04, 89, 'PAG: ' + IntToStr(Pagina), [comp12,  negrito]);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//  RDprint.ImpF(06, 02, 'CODIGO        PLANO CONTAS                                                       VALOR PERIODO', [comp12, negrito]);
//  RDprint.LinhaH(07, 01, 96, 0, false);
//  vLinha := 8;
end;

end.
