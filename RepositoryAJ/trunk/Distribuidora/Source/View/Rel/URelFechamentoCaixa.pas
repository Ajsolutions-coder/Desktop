unit URelFechamentoCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, JvToolEdit, Vcl.Mask, JvExMask,
  cxTextEdit, JvExStdCtrls, JvCombobox, dxSkinsCore, dxSkinBasic, dxSkinBlack,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmRelFechamentoCaixa = class(TFrmRelPadrao)
    pnlTopo: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpFechamento: TGroupBox;
    edtFechamento: TcxTextEdit;
    grpPerido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpSistema: TGroupBox;
    cbbSistema: TJvComboBox;
    pnlCaixa: TPanel;
    grpCaixa: TGroupBox;
    edtCaixa: TJvComboEdit;
    edtDescricaoCaixa: TcxTextEdit;
    pnlUsuario: TPanel;
    grpProduto: TGroupBox;
    edtUsuario: TJvComboEdit;
    edtNomeUsuario: TcxTextEdit;
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure edtCaixaButtonClick(Sender: TObject);
    procedure edtCaixaExit(Sender: TObject);
    procedure edtUsuarioButtonClick(Sender: TObject);
    procedure edtUsuarioExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCaixa();
    procedure CarregarDadosUsuario();
    procedure PreencherFiltros();
    procedure ImprimirRelatorio;
  public
    { Public declarations }
  end;

var
  FrmRelFechamentoCaixa: TFrmRelFechamentoCaixa;
  vLinha: Integer;
  vSistema, vStatus, vFiltro, vCaixa, vUsuario, vFechamento: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UClassECF, UClassUsuario, UntPesquisar, UDMECF, UDMUsuario,
  UClassFechamentoCaixa, UDMFechamentoCaixa;

procedure TFrmRelFechamentoCaixa.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros; //Preencho as variaveis necessarias
    try
      UClassFechamentoCaixa.AbrirQueryRelatorioFechamento(vSistema, vStatus, vFechamento, vCaixa, vUsuario, vDataInicial, vDataFinal);
      if (DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.RecordCount > 0) then
        ImprimirRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
    finally
      UClassFechamentoCaixa.FecharQueryRelatorioFechamento;;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelFechamentoCaixa.CarregarDadosCaixa;
var
  vCaixa: TECF;
begin
  edtDescricaoCaixa.Clear;
  if (edtCaixa.Text = EmptyStr) then
    Exit;
  vCaixa := UClassECF.RetornarDadosECF(StrToInt(edtCaixa.Text));
  try
    if (vCaixa.ECFId = 0) then
    begin
      edtCaixa.Clear;
      edtCaixa.SetFocus;
      raise Exception.Create('Caixa informado não existe.');
    end;
    edtDescricaoCaixa.Text := vCaixa.ECFDescricao;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmRelFechamentoCaixa.CarregarDadosUsuario;
var
  vUsuario: TUsuario;
begin
  edtNomeUsuario.Clear;
  if (edtUsuario.Text = EmptyStr) then
    Exit;

  vUsuario := UClassUsuario.RetornarDadosUsuario(StrToInt(edtUsuario.Text));
  try
    if (vUsuario.UsuId = 0) then
    begin
      edtUsuario.Clear;
      edtUsuario.SetFocus;
      raise Exception.Create('Usuário informado não existe.');
    end;
    edtNomeUsuario.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TFrmRelFechamentoCaixa.edtCaixaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassECF.RetornaQueryPesquisa, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCaixa.Text := DMECF.fdqryPESQUISA_ECFECF_ID.AsString;
      CarregarDadosCaixa;
      edtCaixa.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelFechamentoCaixa.edtCaixaExit(Sender: TObject);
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

procedure TFrmRelFechamentoCaixa.edtUsuarioButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMUsuario.fdqryPESQUISA_USUARIO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Usuários';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtUsuario.Text := DMUsuario.fdqryPESQUISA_USUARIOUSU_ID.AsString;
      CarregarDadosUsuario;
      edtUsuario.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelFechamentoCaixa.edtUsuarioExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosUsuario;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelFechamentoCaixa.ImprimirRelatorio;
//  procedure IncrementaLinha();
//  begin
//    if (vLinha = 65) then
//      RDprint.Novapagina
//    else
//      vLinha := vLinha + 1;
//  end;
begin
//  RDprint.Abrir;
//  DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.First;
//  try
//    while not(DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.Eof) do
//    begin
//      if (DMFechamentoCaixa.fdqryRel_Fechamento_CaixaFHC_VALOR_TOTAL.AsCurrency = 0) then
//      begin
//        DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.Next;
//        Continue;
//      end;
//      RDprint.ImpVal(vLinha, 02, '000000', DMFechamentoCaixa.fdqryRel_Fechamento_CaixaFHC_ID.AsInteger, []);
//      RDprint.Impf(vLinha, 10, DMFechamentoCaixa.fdqryRel_Fechamento_CaixaFHC_STATUS.AsString, []);
//      RDprint.Impf(vLinha, 20, DMFechamentoCaixa.fdqryRel_Fechamento_CaixaFHC_DT_FECHAMENTO.AsString, []);
//      RDprint.Impf(vLinha, 32, DMFechamentoCaixa.fdqryRel_Fechamento_CaixaFHC_SISTEMA.AsString, []);
//      RDprint.ImpVal(vLinha, 40, '000', DMFechamentoCaixa.fdqryRel_Fechamento_CaixaFHC_ECF.AsInteger, []);
//      RDprint.Impf(vLinha, 44, DMFechamentoCaixa.fdqryRel_Fechamento_CaixaECF_DESCRICAO.AsString, []);
//      RDprint.Impf(vLinha, 73, DMFechamentoCaixa.fdqryRel_Fechamento_CaixaUSU_NOME.AsString, []);
////      IncrementaLinha;
////      RDprint.LinhaH(vLinha, 01, 96, 0, false);
//      IncrementaLinha;
//      RDprint.Impf(vLinha, 02, 'TIPO MOEDA   VALOR VENDA   SUPRIMENTO    SANGRIA   TOTAL CAIXA  VALOR GAVETA  DIFERENCA', [negrito]);
////      IncrementaLinha;
////      RDprint.LinhaH(vLinha, 05, 92, 0, false);
//      IncrementaLinha;
//      UClassFechamentoCaixa.AbrirQueryRelatorioFechamentoItem(DMFechamentoCaixa.fdqryRel_Fechamento_CaixaFHC_ID.AsInteger);
//      try
//        while not(DMFechamentoCaixa.fdqryRel_Fechamento_Caixa_Item.Eof) do
//        begin
//          RDprint.Impf(vLinha, 02, DMFechamentoCaixa.fdqryRel_Fechamento_Caixa_ItemFHCI_ESPECIE_MOEDA.AsString, []);
//          RDprint.ImpVal(vLinha, 16, '###,##0.00', DMFechamentoCaixa.fdqryRel_Fechamento_Caixa_ItemFHCI_VALOR_MOEDA.AsCurrency, []);
//          RDprint.ImpVal(vLinha, 29, '###,##0.00', DMFechamentoCaixa.fdqryRel_Fechamento_Caixa_ItemFHCI_VALOR_SUPRIMENTO.AsCurrency, []);
//          RDprint.ImpVal(vLinha, 41, '###,##0.00', DMFechamentoCaixa.fdqryRel_Fechamento_Caixa_ItemFHCI_VALOR_SANGRIA.AsCurrency, []);
//          RDprint.ImpVal(vLinha, 54, '###,##0.00', DMFechamentoCaixa.fdqryRel_Fechamento_Caixa_ItemFHCI_TOTAL_MOEDA.AsCurrency, []);
//          RDprint.ImpVal(vLinha, 68, '###,##0.00', DMFechamentoCaixa.fdqryRel_Fechamento_Caixa_ItemFHCI_VALOR_GAVETA.AsCurrency, []);
//          RDprint.ImpVal(vLinha, 80, '###,##0.00', DMFechamentoCaixa.fdqryRel_Fechamento_Caixa_ItemFHCI_DIFERENCA.AsCurrency, []);
//          IncrementaLinha;
//          DMFechamentoCaixa.fdqryRel_Fechamento_Caixa_Item.Next;
//        end;
//      finally
//        UClassFechamentoCaixa.FecharQueryRelatorioFechamentoItem
//      end;
////      RDprint.LinhaH(vLinha, 05, 92, 0, false);
////      IncrementaLinha;
//      RDprint.Impf(vLinha, 02, 'TOTAL', [negrito]);
//      RDprint.ImpVal(vLinha, 16, '###,##0.00', DMFechamentoCaixa.fdqryRel_Fechamento_CaixaFHC_VALOR_VENDA.AsCurrency, [negrito]);
//      RDprint.ImpVal(vLinha, 29, '###,##0.00', DMFechamentoCaixa.fdqryRel_Fechamento_CaixaFHC_VALOR_SUP.AsCurrency, [negrito]);
//      RDprint.ImpVal(vLinha, 41, '###,##0.00', DMFechamentoCaixa.fdqryRel_Fechamento_CaixaFHC_VALOR_SAN.AsCurrency, [negrito]);
//      RDprint.ImpVal(vLinha, 54, '###,##0.00', DMFechamentoCaixa.fdqryRel_Fechamento_CaixaFHC_VALOR_TOTAL.AsCurrency, [negrito]);
//      RDprint.ImpVal(vLinha, 68, '###,##0.00', DMFechamentoCaixa.fdqryRel_Fechamento_CaixaFHC_VALOR_GAVETA.AsCurrency, [negrito]);
//      RDprint.ImpVal(vLinha, 80, '###,##0.00', DMFechamentoCaixa.fdqryRel_Fechamento_CaixaFHC_VALOR_DIFERENCA.AsCurrency, [negrito]);
//      IncrementaLinha;
//      RDprint.LinhaH(vLinha, 01, 96, 0, false);
//      IncrementaLinha;
//      DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.Next;
//    end;
//  finally
//    RDprint.Fechar;
//  end;
end;

procedure TFrmRelFechamentoCaixa.PreencherFiltros;
begin
  vSistema    := EmptyStr;
  vStatus     := EmptyStr;
  vCaixa      := EmptyStr;
  vUsuario    := EmptyStr;
  vFechamento := EmptyStr;
  vFiltro     := EmptyStr;

  //Alimento as datas
  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;

  if (vDataFinal > 0) then
    vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  //Sistema
  case (cbbSistema.ItemIndex) of
    0: vSistema := EmptyStr;
    1: vSistema := 'S';
    2: vSistema := 'N';
  end;

  //Status do pedido: ABERTO, FATURADO, CANCELADO.
  case (cbbStatus.ItemIndex) of
    0: vStatus := 'A';
    1: vStatus := 'C';
  end;
  vFiltro := vFiltro + ' \\ Status: ' + cbbStatus.Text;

  //Pego código do Caixa
  if (edtCaixa.Text <> EmptyStr) then
  begin
    vCaixa := edtCaixa.Text;
    vFiltro := vFiltro + ' \\ Caixa: ' + edtCaixa.Text;
  end;

  //Pego código do Usuario
  if (edtUsuario.Text <> EmptyStr) then
  begin
    vUsuario := edtUsuario.Text;
    vFiltro := vFiltro + ' \\ Usuário: ' + edtUsuario.Text;
  end;

  //Pego código do Fechamento
  if (edtFechamento.Text <> EmptyStr) then
  begin
    vFechamento := edtFechamento.Text;
    vFiltro := vFiltro + ' \\ Fechamento: ' + edtFechamento.Text;
  end;

end;

procedure TFrmRelFechamentoCaixa.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
{
                                RAZAO SOCIAL DA EMPRESA
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
 RELATORIO DE FECHAMENTO DE CAIXAS                               EMISSAO: 01/01/9999   PAG: 999
------------------------------------------------------------------------------------------------
 STATUS   CODIGO  DATA        SIST. CAIXA DESCRICAO CAIXA              USUARIO
------------------------------------------------------------------------------------------------
CANCELADO 000000  DD/MM/YYYY  SIM   00000 XXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXX
  -----------------------------------------------------------------------------------------
	TIPO MOEDA   VALOR VENDA   SUPRIMENTO    SANGRIA   TOTAL CAIXA  VALOR GAVETA  DIFERENCA
	-----------------------------------------------------------------------------------------
	DINHEIRO      999.999,00   999.999,00  999.999,00   999.999,00    999.999,00  999.999,00
	CARTAO        999.999,00   999.999,00  999.999,00   999.999,00    999.999,00  999.999,00
	CHEQUE        999.999,00   999.999,00  999.999,00   999.999,00    999.999,00  999.999,00
	PRAZO         999.999,00   999.999,00  999.999,00   999.999,00    999.999,00  999.999,00
	-----------------------------------------------------------------------------------------
	TOTAL         999.999,00   999.999,00  999.999,00   999.999,00    999.999,00  999.999,00
------------------------------------------------------------------------------------------------
CANCELADO 000000  DD/MM/YYYY  SIM   00000 XXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXX
  -----------------------------------------------------------------------------------------
	TIPO MOEDA   VALOR VENDA   SUPRIMENTO    SANGRIA   TOTAL CAIXA  VALOR GAVETA  DIFERENCA
	-----------------------------------------------------------------------------------------
	DINHEIRO      999.999,00   999.999,00  999.999,00   999.999,00    999.999,00  999.999,00
	-----------------------------------------------------------------------------------------
	TOTAL         999.999,00   999.999,00  999.999,00   999.999,00    999.999,00  999.999,00
------------------------------------------------------------------------------------------------
}
//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12, negrito]);
//  RDprint.ImpF(03, 02, vFiltro, [comp20, negrito]);
//  RDprint.ImpF(04, 02, ('RELATORIO DE FECHAMENTO DE CAIXAS'), [comp12, negrito]);
//  RDprint.ImpF(04, 63, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), [comp12,  negrito]);
//  RDprint.ImpF(04, 89, 'PAG: ' + IntToStr(Pagina), [comp12,  negrito]);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//  RDprint.ImpF(06, 02, 'CODIGO  STATUS    DATA        SIST.   CAIXA                            USUARIO', [comp12, negrito]);
//  RDprint.LinhaH(07, 01, 96, 0, false);
//  vLinha := 8;


end;


end.
