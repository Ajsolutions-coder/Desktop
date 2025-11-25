unit URelComissaoSupervisor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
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
  dxSkinXmas2008Blue, cxTextEdit, JvToolEdit, Vcl.StdCtrls, JvExStdCtrls,
  JvCombobox, Vcl.Mask, JvExMask, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  System.DateUtils, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TFrmRelComissaoSupervisor = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpPeriodo: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpTipo: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    gpbOrdem: TGroupBox;
    cbbOrdem: TJvComboBox;
    grpVendedor: TGroupBox;
    edtCodigoSupervisor: TJvComboEdit;
    edtNomeSupervisor: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure cbbTipoRelatorioChange(Sender: TObject);
    procedure edtCodigoSupervisorButtonClick(Sender: TObject);
    procedure edtCodigoSupervisorExit(Sender: TObject);
  private
    { Private declarations }
    procedure HabilitaDesabilitaSupervisor();
    procedure CarregarDadosSupervisor;
    procedure PreencherFiltros;
    procedure ImprimirRelatorio();
  public
    { Public declarations }
  end;

var
  FrmRelComissaoSupervisor: TFrmRelComissaoSupervisor;
  vTitulo, vOrdem, vTipo, vSupervisor, vCarga: string;
  vLinha, i: Integer;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UClassGlobal, UClassVendedor, UDMVendedor, UntPesquisar;

{$R *.dfm}

procedure TFrmRelComissaoSupervisor.btnConfirmarClick(Sender: TObject);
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
      UClassVendedor.AbrirQueryRelComissaoSupervisorSinteticoRdPrint(vOrdem, vSupervisor, vCarga, vDataInicial, vDataFinal);
      if (DMVendedor.fdqryRelComissaoSupervisorSintetico.RecordCount > 0) then
        ImprimirRelatorio
      else
        MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
    finally
      UClassVendedor.FecharQueryRelComissaoSupervisorSinteticoRdPrint;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelComissaoSupervisor.CarregarDadosSupervisor;
var
  vSupervisor: TVendedor;
begin
  edtNomeSupervisor.Clear;
  if (edtCodigoSupervisor.Text = EmptyStr) then
    Exit;
  vSupervisor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoSupervisor.Text));
  try
    edtCodigoSupervisor.Text := IntToStr(vSupervisor.VdrId);
    edtNomeSupervisor.Text := vSupervisor.VdrApelido;
    if (vSupervisor.VdrSupervisor <> 'S') then
    begin
      edtCodigoSupervisor.Clear;
      edtCodigoSupervisor.SetFocus;
      edtNomeSupervisor.Clear;
      raise Exception.Create('Vendedor informado não é SUPERVISOR.');
    end;

  finally
    FreeAndNil(vSupervisor);
  end;
end;

procedure TFrmRelComissaoSupervisor.cbbTipoRelatorioChange(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaSupervisor;
end;

procedure TFrmRelComissaoSupervisor.edtCodigoSupervisorButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa('S'), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Supervisor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoSupervisor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosSupervisor;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoSupervisor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelComissaoSupervisor.edtCodigoSupervisorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSupervisor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelComissaoSupervisor.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  cbbTipoRelatorio.SetFocus;
  HabilitaDesabilitaSupervisor;
end;

procedure TFrmRelComissaoSupervisor.HabilitaDesabilitaSupervisor;
begin
  if (cbbTipoRelatorio.ItemIndex = 0) then
  begin
    edtCodigoSupervisor.Enabled := False;
    edtCodigoSupervisor.Text := '';
    edtNomeSupervisor.Text := ''
  end
  else
    edtCodigoSupervisor.Enabled := True;
end;

procedure TFrmRelComissaoSupervisor.ImprimirRelatorio;
var
  vTotalVendido, vTotalComissao, vSupervisorTotal, vSupervisorComissao, vTotalDevolucao, vDevolucao, vComissaoFinal: Currency;
  procedure IncrementaLinha();
  begin
    if (vLinha = 65) then
      //RDprint.Novapagina
    else
      vLinha := vLinha + 1;
  end;
begin
//  i              := 0;
//  vTotalVendido  := 0;
//  vTotalComissao := 0;
//  vDevolucao     := 0;
//  vComissaoFinal := 0;
//  vTotalDevolucao := 0;
//  RDprint.Abrir;
//  if (DMVendedor.fdqryRelComissaoSupervisorSintetico.RecordCount > 0) then
//  begin
//    DMVendedor.fdqryRelComissaoSupervisorSintetico.First;
//    while not(DMVendedor.fdqryRelComissaoSupervisorSintetico.Eof) do
//    begin
//      i := i + 1;
//      //SINTETICO
//      if (cbbTipoRelatorio.ItemIndex = 0) then
//      begin
//        RDprint.ImpVal(vLinha, 2, '000', i, [comp12]);
//        RDprint.ImpF(vLinha, 6, Copy(DMVendedor.fdqryRelComissaoSupervisorSinteticoVDR_FANTASIA_APELIDO.AsString, 01, 23), [comp12]);
//        RDprint.ImpVal(vLinha, 30, '###,##0', DMVendedor.fdqryRelComissaoSupervisorSinteticoNR_PEDIDOS.AsInteger, [comp12]);
//        RDprint.ImpVal(vLinha, 38, '###,##0', DMVendedor.fdqryRelComissaoSupervisorSinteticoNR_CLIENTES.AsInteger, [comp12]);
//        RDprint.ImpVal(vLinha, 46, '###,##0.00', DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_PEDIDO.AsCurrency, [comp12]);
//        RDprint.ImpVal(vLinha, 57, '##0.00', ((DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_COMISSAO.AsCurrency * 100) / DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_PEDIDO.AsCurrency), [comp12]);
//        RDprint.ImpVal(vLinha, 66, '##,##0.00', DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_COMISSAO.AsCurrency, [comp12]);
//        RDprint.ImpVal(vLinha, 76, '##,##0.00', DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_DEV.AsCurrency, [comp12]);
//        RDprint.ImpVal(vLinha, 87, '##,##0.00', (DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_COMISSAO.AsCurrency - DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_DEV.AsCurrency), [comp12]);
//        IncrementaLinha; //Incrementa linha
//      end
//      else
//      begin
//        //Filtro os dados Analiticos
//        UClassVendedor.AbrirQueryRelComissaoSupervisorAnaliticoRdPrint(DMVendedor.fdqryRelComissaoSupervisorSinteticoPEV_SUPERVISOR.AsString, vDataInicial, vDataFinal);
//        UClassVendedor.AbrirQueryRelComissaoSupervisorDevolucaoRdPrint(DMVendedor.fdqryRelComissaoSupervisorSinteticoPEV_SUPERVISOR.AsString, vDataInicial, vDataFinal);
//        //Cabecalho da quebra por supervisor
//        RDprint.ImpF(vLinha, 02, 'NOME SUPERVISOR:', [comp12, negrito]);
//        RDprint.ImpVal(vLinha, 20, '000', DMVendedor.fdqryRelComissaoSupervisorSinteticoPEV_SUPERVISOR.AsInteger, [comp12, negrito]);
//        RDprint.ImpF(vLinha, 21, '-', [comp12, negrito]);
//        RDprint.ImpF(vLinha, 26, DMVendedor.fdqryRelComissaoSupervisorSinteticoVDR_FANTASIA_APELIDO.AsString, [comp12, negrito]);
//        IncrementaLinha;
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//        if (DMVendedor.fdqryRelComissaoSupervisorAnalitico.RecordCount > 0) then
//        begin
//          RDprint.ImpF(vLinha, 02, 'PEDIDOS VENDA', [comp12, negrito]);
//          IncrementaLinha;
//          DMVendedor.fdqryRelComissaoSupervisorAnalitico.First; //Posiciona no primeiro registro da tabela filtrada
//          while not(DMVendedor.fdqryRelComissaoSupervisorAnalitico.Eof) do
//          begin
//
//            RDprint.ImpVal(vLinha, 02, '000000', DMVendedor.fdqryRelComissaoSupervisorAnaliticoPEV_ID.AsInteger, [comp12]);
//            RDprint.ImpF(vLinha, 09, FormatDateTime('dd/mm/yy', DMVendedor.fdqryRelComissaoSupervisorAnaliticoPEV_DT_FATURAMENTO.AsDateTime), [comp12]);
//            RDprint.ImpF(vLinha, 18, Copy(DMVendedor.fdqryRelComissaoSupervisorAnaliticoPEV_CLIENTE.AsString + ' - ' +DMVendedor.fdqryRelComissaoSupervisorAnaliticoCLI_RSOCIAL_NOME.AsString, 1, 44), [comp12]);
//            RDprint.ImpVal(vLinha, 62, '##,###,##0.00', DMVendedor.fdqryRelComissaoSupervisorAnaliticoPEV_VALOR_TOTAL.AsCurrency, [comp12]);
//            RDprint.ImpVal(vLinha, 78, '##0.00', ((DMVendedor.fdqryRelComissaoSupervisorAnaliticoPEV_VALOR_COMISSAO_SUPERVISOR.AsCurrency * 100) / DMVendedor.fdqryRelComissaoSupervisorAnaliticoPEV_VALOR_TOTAL.AsCurrency), [comp12]);
//            RDprint.ImpVal(vLinha, 85, '#,###,##0.00', DMVendedor.fdqryRelComissaoSupervisorAnaliticoPEV_VALOR_COMISSAO_SUPERVISOR.AsCurrency, [comp12]);
//            IncrementaLinha;
//
//            DMVendedor.fdqryRelComissaoSupervisorAnalitico.Next; //Proximo registro
//          end;
//        end;
//        if (DMVendedor.fdqryRelComissaoSupervisorDevolucao.RecordCount > 0) then
//          RDprint.ImpF(vLinha, 43, 'TOTAL VENDA ->', [comp12, negrito])
//        else
//        begin
//          RDprint.LinhaH(vLinha, 01, 96, 0, false);
//          IncrementaLinha;
//          RDprint.ImpF(vLinha, 43, 'TOTAL VENDEDOR ->', [comp12, negrito]);
//        end;
//        RDprint.ImpVal(vLinha, 62, '##,###,##0.00', DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_PEDIDO.AsCurrency, [comp12, negrito]);
//        RDprint.ImpVal(vLinha, 78, '##0.00', ((DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_COMISSAO.AsCurrency * 100) / DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_PEDIDO.AsCurrency), [comp12, negrito]);
//        RDprint.ImpVal(vLinha, 85, '#,###,##0.00', DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_COMISSAO.AsCurrency, [comp12, negrito]);
//        IncrementaLinha;
//
//        // DEVOLUCOES
//        vTotalDevolucao := 0;
//        if (DMVendedor.fdqryRelComissaoSupervisorDevolucao.RecordCount > 0) then
//        begin
//          RDprint.ImpF(vLinha, 02, 'DEVOLUCOES', [comp12, negrito]);
//        IncrementaLinha;
//          DMVendedor.fdqryRelComissaoSupervisorDevolucao.First;
//          while not(DMVendedor.fdqryRelComissaoSupervisorDevolucao.Eof) do
//          begin
//
//            RDprint.ImpVal(vLinha, 02, '000000', DMVendedor.fdqryRelComissaoSupervisorDevolucaoDEV_PEDIDO.AsInteger, [comp12]);
//            RDprint.ImpF(vLinha, 09, FormatDateTime('dd/mm/yy', DMVendedor.fdqryRelComissaoSupervisorDevolucaoDEV_DT_EMISSAO.AsDateTime), [comp12]);
//            RDprint.ImpF(vLinha, 18, Copy(DMVendedor.fdqryRelComissaoSupervisorDevolucaoDEV_CLIENTE.AsString + ' - ' +DMVendedor.fdqryRelComissaoSupervisorDevolucaoCLI_RSOCIAL_NOME.AsString, 1, 44), [comp12]);
//            RDprint.ImpVal(vLinha, 62, '##,###,##0.00', DMVendedor.fdqryRelComissaoSupervisorDevolucaoDEV_TOTAL_DEVOLUCAO.AsCurrency, [comp12]);
//            RDprint.ImpVal(vLinha, 78, '##0.00', ((DMVendedor.fdqryRelComissaoSupervisorDevolucaoDEV_VALOR_COMISSAO.AsCurrency * 100) / DMVendedor.fdqryRelComissaoSupervisorDevolucaoDEV_TOTAL_DEVOLUCAO.AsCurrency), [comp12]);
//            RDprint.ImpVal(vLinha, 85, '#,###,##0.00', DMVendedor.fdqryRelComissaoSupervisorDevolucaoDEV_VALOR_COMISSAO.AsCurrency, [comp12]);
//            IncrementaLinha;
//
//            vTotalDevolucao := vTotalDevolucao + DMVendedor.fdqryRelComissaoSupervisorDevolucaoDEV_TOTAL_DEVOLUCAO.AsCurrency;
//            DMVendedor.fdqryRelComissaoSupervisorDevolucao.Next;
//          end;
//          RDprint.ImpF(vLinha, 43, 'TOTAL DEVOLUCAO ->', [comp12, negrito]);
//          RDprint.ImpVal(vLinha, 62, '##,###,##0.00', vTotalDevolucao, [comp12, negrito]);
//          RDprint.ImpVal(vLinha, 78, '##0.00', ((DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_DEV.AsCurrency * 100) / vTotalDevolucao), [comp12, negrito]);
//          RDprint.ImpVal(vLinha, 85, '#,###,##0.00', DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_DEV.AsCurrency, [comp12, negrito]);
//          IncrementaLinha;
//          RDprint.LinhaH(vLinha, 01, 96, 0, false);
//          IncrementaLinha;
//          RDprint.ImpF(vLinha, 43, 'TOTAL VENDEDOR ->', [comp12, negrito]);
//          RDprint.ImpVal(vLinha, 62, '##,###,##0.00', (DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_PEDIDO.AsCurrency - vTotalDevolucao), [comp12, negrito]);
//          RDprint.ImpVal(vLinha, 78, '##0.00', (((DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_COMISSAO.AsCurrency - DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_DEV.AsCurrency) * 100) / (DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_PEDIDO.AsCurrency - vTotalDevolucao)), [comp12, negrito]);
//          RDprint.ImpVal(vLinha, 85, '#,###,##0.00', (DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_COMISSAO.AsCurrency - DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_DEV.AsCurrency), [comp12, negrito]);
//          IncrementaLinha;
//        end;
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//      end;
//
//      vTotalVendido  := vTotalVendido + DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_PEDIDO.AsCurrency - vTotalDevolucao;
//      vTotalComissao := vTotalComissao + DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_COMISSAO.AsCurrency;
//      vDevolucao     := vDevolucao + DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_DEV.AsCurrency;
//      vComissaoFinal := vComissaoFinal + (DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_COMISSAO.AsCurrency - DMVendedor.fdqryRelComissaoSupervisorSinteticoVALOR_DEV.AsCurrency);
//      DMVendedor.fdqryRelComissaoSupervisorSintetico.Next;
//    end;
//  end;
//  //SINTETICO
//  if (cbbTipoRelatorio.ItemIndex = 0) then
//  begin
//    RDprint.LinhaH(vLinha, 01, 96, 0, false);
//    IncrementaLinha;
//    RDprint.ImpF(vLinha, 02, 'TOTAL GERAL ->', [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 43, '##,###,##0.00', vTotalVendido, [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 57, '##0.00', ((vTotalComissao * 100) / vTotalVendido), [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 66, '###,##0.00', vTotalComissao, [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 76, '##,##0.00', vDevolucao, [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 87, '##,##0.00', vComissaoFinal, [comp12, negrito]);
//
//    IncrementaLinha;
//  end
//  else
//  begin
//    RDprint.ImpF(vLinha, 46, 'TOTAL GERAL ->', [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 62, '##,###,##0.00', vTotalVendido, [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 78, '##0.00', (((vTotalComissao - vDevolucao) * 100) / vTotalVendido), [comp12, negrito]);
//    RDprint.ImpVal(vLinha, 85, '#,###,##0.00', (vTotalComissao - vDevolucao), [comp12, negrito]);
//    IncrementaLinha;
//  end;
//  RDprint.Fechar;
end;

procedure TFrmRelComissaoSupervisor.PreencherFiltros;
begin
  vTipo          := EmptyStr;
  vOrdem         := EmptyStr;
  vSupervisor    := EmptyStr;
  vCarga         := EmptyStr;
  vTitulo        := EmptyStr;
  vDataInicial   := 0;
  vDataFinal     := 0;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vTitulo := ('PERIODO: ' + edtDataInicial.Text + ' ATE ' + edtDataFinal.Text);

  case (cbbTipoRelatorio.ItemIndex) of
    0 : vTipo := 'S';
    1 : vTipo := 'A';
  end;

  case (cbbOrdem.ItemIndex) of
    0 : vOrdem := 'VALOR COMISSAO';
    1 : vOrdem := 'TOTAL VENDA';
    2 : vOrdem := 'NR CLIENTES';
    3 : vOrdem := 'NR PEDIDOS';
  end;

  if (edtCodigoSupervisor.Text <> EmptyStr) then
  begin
    vSupervisor := edtCodigoSupervisor.Text;
    vTitulo := vTitulo + ' \ SUPERVISOR: ' + edtNomeSupervisor.Text;
  end;
end;

procedure TFrmRelComissaoSupervisor.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12,  negrito]);
//  RDprint.ImpF(03, 02, vTitulo, [comp12,  negrito]);
//  RDprint.ImpF(04, 02, ('RELATORIO COMISSAO DE SUPERVISORES ' + cbbTipoRelatorio.Text), [comp12,  negrito]);
//  RDprint.ImpF(04, 63, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), [comp12, negrito]);
//  RDprint.ImpF(04, 89, 'PAG: ' + IntToStr(Pagina), [comp12, negrito]);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//
//  if (cbbTipoRelatorio.ItemIndex = 0) then
//    RDprint.ImpF(06, 02, 'ORD SUPERVISOR               NR PED. NR CLI. VLR.VENDA COMIS(%) VLR COMIS  VLR DEV. TOTAL COMIS', [comp12, negrito])
//  else
//    RDprint.ImpF(06, 02, 'PEDIDO FATURADO CLIENTE - RAZAO SOCIAL                         VLR TOTAL  COMISSAO VLR COMISSAO', [comp12, negrito]);
//
//  RDprint.LinhaH(07, 01, 96, 0, false);
  vLinha := 8;
end;

end.
