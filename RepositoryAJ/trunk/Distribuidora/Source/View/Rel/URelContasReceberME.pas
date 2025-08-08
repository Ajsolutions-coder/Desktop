unit URelContasReceberME;

interface

uses
  System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls,
  Vcl.ExtCtrls, JvCombobox,


  Vcl.Mask, JvToolEdit, System.DateUtils, JvExMask, JvExStdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TFrmRelContasReceberME = class(TFrmRelPadrao)
    chkDestacarRecAtrasados: TCheckBox;
    pnlFiltro1: TPanel;
    grpTipo: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    grpDataBase: TGroupBox;
    lbl5: TLabel;
    edtDataBase: TJvDateEdit;
    pnlFiltro2: TPanel;
    grpTipoData: TGroupBox;
    cbbTipoData: TJvComboBox;
    grpCliente: TGroupBox;
    edtNomeCliente: TEdit;
    edtCodigoCliente: TJvComboEdit;
    grpBoletos: TGroupBox;
    cbbListaBoletos: TJvComboBox;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpPagCartao: TGroupBox;
    cbbPgCartao: TJvComboBox;
    pnl1: TPanel;
    grp1: TGroupBox;
    edtDescricaoRegiao: TEdit;
    edtRegiao: TJvComboEdit;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edtDatainicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpSistema: TGroupBox;
    cbbSistema: TJvComboBox;
    grpQuebra: TGroupBox;
    cbbQuebra: TJvComboBox;
    Panel1: TPanel;
    grpEmpresa: TGroupBox;
    cbbEmpresa: TcxLookupComboBox;
    grpStatusEmpresa: TGroupBox;
    cbbStatusEmpresa: TJvComboBox;
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure cbbStatusChange(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtRegiaoExit(Sender: TObject);
    procedure cbbTipoRelatorioExit(Sender: TObject);
    procedure cbbStatusEmpresaExit(Sender: TObject);
  private
    { Private declarations }
    procedure ImprimirRelatorio;
    procedure GerarRelatorio;
    procedure PreencherFiltros;
    procedure CarregarDadosCliente;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosRegiao;
  public
    { Public declarations }
  end;

var
  FrmRelContasReceberME: TFrmRelContasReceberME;
  vLinha: Integer;
  vTipoData, vStatus, vSistema, vCliente, vBoletos, vQuebra, vCartao, vVendedor, vEmpresa, vStatusEmpresa, vRegiao, vFiltro: string;
  vDataInicial, vDataFinal, vDataBase: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UClassRecebimento, UDMRecebimento, UClassCliente,
  UntPesquisar, UDMCliente, UClassVendedor, UDMVendedor, UClassRegiao, UClassEmpresa;

procedure TFrmRelContasReceberME.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataBase <= 0) then
      begin
        edtDataBase.SetFocus;
        raise Exception.Create('Data Base não informada - VERIFIQUE!!!');
      end;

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
      GerarRelatorio;
    finally
      if (cbbTipoRelatorio.Text = 'SINTÉTICO') then
        UClassRecebimento.FecharQueryRelContasReceberSintetico
      else
        UClassRecebimento.FecharQueryRelContasReceberAnalitico;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelContasReceberME.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodigoCliente.Text = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtCodigoCliente.Text := IntToStr(vCliente.CliId);
    edtNomeCliente.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmRelContasReceberME.CarregarDadosRegiao;
var
  vRegiao: TRegiao;
begin
  if (edtRegiao.Text = EmptyStr) Then
  begin
    edtDescricaoRegiao.Clear;
    Exit;
  end;
  vRegiao := UClassRegiao.RetornaDadosRegiao(StrToInt(edtRegiao.Text));
  try
    edtRegiao.Text := IntToStr(vRegiao.RegId);
    edtDescricaoRegiao.Text := vRegiao.RegDescricao;
  finally
    FreeAndNil(vRegiao);
  end;
end;

procedure TFrmRelContasReceberME.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  if (edtCodigoVendedor.Text = EmptyStr) then
  begin
    edtNomeVendedor.Clear;
    Exit;
  end;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoVendedor.Text));
  try
    edtCodigoVendedor.Text := IntToStr(vVendedor.VdrId);
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TFrmRelContasReceberME.cbbStatusEmpresaExit(Sender: TObject);
begin
  inherited;
  if (cbbStatusEmpresa.ItemIndex = 0) then
    UClassEmpresa.AbrirQueryEmpresaRelatorio
  else
  if (cbbStatusEmpresa.ItemIndex = 1) then
    UClassEmpresa.AbrirQueryEmpresaRelatorio('A')
  else
  if (cbbStatusEmpresa.ItemIndex = 2) then
    UClassEmpresa.AbrirQueryEmpresaRelatorio('I');
end;

procedure TFrmRelContasReceberME.cbbStatusChange(Sender: TObject);
begin
  inherited;
  if (cbbStatus.ItemIndex = 2) then
    grpBoletos.Enabled := False
  else
    grpBoletos.Enabled := True;
end;

procedure TFrmRelContasReceberME.cbbTipoRelatorioExit(Sender: TObject);
var
  vOpcoes: TStrings;
begin
  inherited;
  try
    vOpcoes := TStringList.Create;
    if (cbbTipoRelatorio.ItemIndex = 0) then
    begin
      vOpcoes.Add('CLIENTE');
      vOpcoes.Add('VENDEDOR');
      vOpcoes.Add('REGIAO');
    end
    else
    begin
      vOpcoes.Add('CLIENTE');
      vOpcoes.Add('VENDEDOR');
      vOpcoes.Add('REGIAO');
      vOpcoes.Add('EMISSAO');
      vOpcoes.Add('VENCIMENTO');
//      vOpcoes.Add('NOTA FISCAL');
    end;
    cbbQuebra.Items.Clear;
    cbbQuebra.Items.AddStrings(vOpcoes);
    cbbQuebra.ItemIndex := 0;
  finally
    FreeAndNil(vOpcoes);
  end;
end;

procedure TFrmRelContasReceberME.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoCliente.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelContasReceberME.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  CarregarDadosCliente;
end;

procedure TFrmRelContasReceberME.edtCodigoVendedorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoVendedor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoVendedor.SetFocus;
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

procedure TFrmRelContasReceberME.edtCodigoVendedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelContasReceberME.edtRegiaoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRegiao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelContasReceberME.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassCliente.FecharQueryPesquisa;
end;

procedure TFrmRelContasReceberME.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);

  cbbStatusEmpresa.SetFocus;

  // Abrir Query Pesquisa Cliente para Lookup
  UClassCliente.AbrirQueryPesquisa;
  cbbQuebra.ItemIndex := 0;
  cbbTipoRelatorioExit(Self);
end;

procedure TFrmRelContasReceberME.GerarRelatorio;
begin
  try
    //Abrir Query Filtrando
    if (cbbTipoRelatorio.Text = 'SINTÉTICO') then
    begin
      UClassRecebimento.AbrirQueryRelContasReceberSintetico(vStatus,
                                                            vSistema,
                                                            vCliente,
                                                            vTipoData,
                                                            vBoletos,
                                                            vCartao,
                                                            vQuebra,
                                                            vVendedor,
                                                            vRegiao,
                                                            vEmpresa,
                                                            vStatusEmpresa,
                                                            vDataBase,
                                                            vDataInicial,
                                                            vDataFinal);

      if (DMRecebimento.fdqryRel_Contas_Receber_Sintetico.RecordCount > 0) then
      begin
        if (vQuebra = 'CLIENTE') then
        begin
          DMRecebimento.frxRelContasRecMESintetico.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Sintético');
          DMRecebimento.frxRelContasRecMESintetico.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
          DMRecebimento.frxRelContasRecMESintetico.ShowReport();
        end
        else
        begin
          if (vQuebra <> EmptyStr) then
            DMRecebimento.frxRelContasRecMESinteticoQuebra.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Sintético por ' + vQuebra)
          else
            DMRecebimento.frxRelContasRecMESinteticoQuebra.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Sintético');
          DMRecebimento.frxRelContasRecMESinteticoQuebra.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
          DMRecebimento.frxRelContasRecMESinteticoQuebra.variables['vQuebra']          := QuotedStr(vQuebra);
          DMRecebimento.frxRelContasRecMESinteticoQuebra.ShowReport();
        end;
      end
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    end
    else
    begin
      UClassRecebimento.AbrirQueryRelContasReceberAnalitico(vStatus,
                                                            vSistema,
                                                            vCliente,
                                                            vTipoData,
                                                            vBoletos,
                                                            vCartao,
                                                            vQuebra,
                                                            vVendedor,
                                                            vRegiao,
                                                            vEmpresa,
                                                            vStatusEmpresa,
                                                            vDataBase,
                                                            vDataInicial,
                                                            vDataFinal);
      if (DMRecebimento.fdqryRel_Contas_Receber_Analitico.RecordCount > 0) then
      begin
        if (vQuebra = 'CLIENTE') then
        begin
          DMRecebimento.frxRelContasRecMEAnalitico.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Analítico');
          DMRecebimento.frxRelContasRecMEAnalitico.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
          DMRecebimento.frxRelContasRecMEAnalitico.ShowReport();
        end
        else
        begin
          if (vQuebra <> EmptyStr) then
            DMRecebimento.frxRelContasRecMEAnaliticoQuebra.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Analítico por ' + vQuebra)
          else
            DMRecebimento.frxRelContasRecMEAnaliticoQuebra.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Analítico');
          DMRecebimento.frxRelContasRecMEAnaliticoQuebra.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
          DMRecebimento.frxRelContasRecMEAnaliticoQuebra.variables['vQuebra']          := QuotedStr(vQuebra);
          DMRecebimento.frxRelContasRecMEAnaliticoQuebra.ShowReport();
        end;
      end
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmRelContasReceberME.ImprimirRelatorio;
var
  vTotalAberto, vTotalPago, vValorTotal: Currency;
  vCor: TColor; // Variavel pra receber cor vermelha caso recebimento esteja em aberto e vencido
//  procedure IncrementaLinha();
//  begin
//    if (vLinha = 65) then
//      RDprint.Novapagina
//    else
//      vLinha := vLinha + 1;
//  end;
begin
//  vTotalAberto := 0;
//  vTotalPago   := 0;
//  vValorTotal  := 0;
//  RDprint.Abrir;
//  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.First;
//  while not(DMRecebimento.fdqryRel_Contas_Receber_Sintetico.Eof) do
//  begin
//    // imprime Cabeçalho das colunas se for o primeiro produto a ser impresso
//    // ou relatorio for do tipo analitico
//    if (DMRecebimento.fdqryRel_Contas_Receber_Sintetico.Bof) or (cbbTipoRelatorio.ItemIndex = 1) then
//    begin
//      RDprint.ImpF(vLinha, 01, 'COD CLIENTE NOME CLIENTE                                      VLR ABERTO VLR BAIXADO VALOR TOTAL', [negrito]);
//      IncrementaLinha;
//      RDprint.LinhaH(vLinha, 01, 96, 0, false);
//      IncrementaLinha;
//    end;
//    // imprime código cliente
//    RDprint.ImpVal(vLinha, 01, '00000000000',  DMRecebimento.fdqryRel_Contas_Receber_SinteticoCLI_ID.AsInteger, []);
//    // Inprime razão social / nome
//    RDprint.ImpF(vLinha, 13, Copy(DMRecebimento.fdqryRel_Contas_Receber_SinteticoCLI_RSOCIAL_NOME.AsString, 01, 47), []);
//    // Imprimir Valor em Aberto
//    RDprint.ImpVal(vLinha, 62, '###,##0.00',  DMRecebimento.fdqryRel_Contas_Receber_SinteticoVALOR_ABERTO.AsCurrency, []);
//    // Imprimir Valor Baixado
//    RDprint.ImpVal(vLinha, 75, '###,##0.00',  DMRecebimento.fdqryRel_Contas_Receber_SinteticoVALOR_PAGO.AsCurrency, []);
//    // Imprimir Valor total
//    RDprint.ImpVal(vLinha, 85, '#,###,##0.00',  DMRecebimento.fdqryRel_Contas_Receber_SinteticoVALOR_DOCUMENTO.AsCurrency, []);
//
//    // Imprimir parte Anlitica do Relatório
//    if (cbbTipoRelatorio.ItemIndex = 1) then
//    begin
//      UClassRecebimento.AbrirQueryRelContasReceberAnalitico(vStatus,
//                                                            vSistema,
//                                                            DMRecebimento.fdqryRel_Contas_Receber_SinteticoCLI_ID.AsString,
//                                                            vTipoData,
//                                                            vBoletos,
//                                                            vCartao,
//                                                            vQuebra,
//                                                            vVendedor,
//                                                            vRegiao,
//                                                            vEmpresa,
//                                                            vStatusEmpresa,
//                                                            vDataBase,
//                                                            vDataInicial,
//                                                            vDataFinal);
//      DMRecebimento.fdqryRel_Contas_Receber_Analitico.First;
//      while not(DMRecebimento.fdqryRel_Contas_Receber_Analitico.Eof) do
//      begin
//        IncrementaLinha;
//        // imprime Cabeçalho das colunas se for a primeiro recebimento a ser impresso
//        if (DMRecebimento.fdqryRel_Contas_Receber_Analitico.Bof) then
//        begin
//          RDprint.LinhaH(vLinha, 04, 90, 0, false);
//          IncrementaLinha;
//          RDprint.ImpF(vLinha, 04, 'STATUS  TIPO    COD REC DOCUMENTO DT.EMISSAO DT.VENCTO  VLR ABERTO VLR BAIX.  VLR TOTAL', [negrito]);
//          IncrementaLinha;
//          RDprint.LinhaH(vLinha, 04, 90, 0, false);
//          IncrementaLinha;
//        end;
//        // Se Destacar Recebimentos Atrasados estiver marcado colore impressão de vermelho
//        // para todos os recebimentos atrasados
//        if (chkDestacarRecAtrasados.Checked) and (DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_DT_VENCIMENTO.AsDateTime < Date)
//         and ((DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_STATUS.AsString = 'ABERTO')
//         or (DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_STATUS.AsString = 'PARC.BX'))then
//          vCor := clRed
//        else
//          vCor := clBlack;
//
//        // Imprimie Status do Recebimento
//        RDprint.ImpF(vLinha, 04, Copy(DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_STATUS.AsString, 01, 07), [], vCor);
//        // Imprimie Tipo do Recebimento
//        RDprint.ImpF(vLinha, 12, Copy(DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_TIPO.AsString, 01, 07), [], vCor);
//        // Imprimie Código do Recebimento
//        RDprint.ImpVal(vLinha, 20, '0000000',DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_ID.AsInteger, [], vCor);
//        // Imprime Documento
//        RDprint.ImpF(vLinha, 28, Copy(DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_DOCUMENTO.AsString, 01, 11), [], vCor);
//        // Imprime Data de Emissão
//        RDprint.ImpF(vLinha, 38, FormatDateTime('dd/mm/yyyy', DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_DT_EMISSAO.AsDateTime), [], vCor);
//        // Imprime Data de Vencimento
//        RDprint.ImpF(vLinha, 49, FormatDateTime('dd/mm/yyyy', DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_DT_VENCIMENTO.AsDateTime), [], vCor);
//        // Imprimie Valor Aberto do Recebimento
////        RDprint.ImpVal(vLinha, 61, '##,##0.00',DMRecebimento.fdqryRel_Contas_Receber_AnaliticoVALOR_ABERTO.AsCurrency, [], vCor);
//        // Imprimie Valor Baixado do Recebimento
////        RDprint.ImpVal(vLinha, 71, '##,##0.00',DMRecebimento.fdqryRel_Contas_Receber_AnaliticoVALOR_PAGO.AsCurrency, [], vCor);
//        // Imprimie Valor total do Recebimento
////        RDprint.ImpVal(vLinha, 81, '###,##0.00',DMRecebimento.fdqryRel_Contas_Receber_AnaliticoVALOR_DOCUMENTO.AsCurrency, [], vCor);
//
//        DMRecebimento.fdqryRel_Contas_Receber_Analitico.Next;
//      end;
//      // Fechar Query RelContasReceberMEAnalitico
//      UClassRecebimento.FecharQueryRelContasReceberAnalitico;
//      IncrementaLinha;
//      RDprint.LinhaH(vLinha, 01, 96, 0, false);
//    end;
//    IncrementaLinha;
//    // Alimentar totalizdores
//    vTotalAberto := vTotalAberto + DMRecebimento.fdqryRel_Contas_Receber_SinteticoVALOR_ABERTO.AsCurrency;
//    vTotalPago   := vTotalPago   + DMRecebimento.fdqryRel_Contas_Receber_SinteticoVALOR_PAGO.AsCurrency;
//    vValorTotal  := vValorTotal  + DMRecebimento.fdqryRel_Contas_Receber_SinteticoVALOR_DOCUMENTO.AsCurrency;
//    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.Next;
//  end;
//  // Imprimir Total Geral
//  if (cbbTipoRelatorio.ItemIndex = 0) then
//  begin
//    RDprint.LinhaH(vLinha, 01, 96, 0, false);
//    IncrementaLinha;
//  end;
//
//  RDprint.ImpF(vLinha, 04, 'TOTAL GERAL ->  VLR ABERTO:               VLR BAIXADO:               VLR TOTAL: ', [negrito]);
//  RDprint.ImpVal(vLinha, 32, ',0.00', vTotalAberto, []);
//  RDprint.ImpVal(vLinha, 59, ',0.00', vTotalPago, []);
//  RDprint.ImpVal(vLinha, 84, ',0.00', vValorTotal, []);
//  IncrementaLinha;
//  RDprint.LinhaH(vLinha, 01, 96, 0, false);
//
//  RDprint.Fechar;
end;

procedure TFrmRelContasReceberME.PreencherFiltros;
begin
  vStatus   := EmptyStr;
  vSistema  := EmptyStr;
  vTipoData := EmptyStr;
  vCliente  := EmptyStr;
  vBoletos  := EmptyStr;
  vQuebra   := EmptyStr;
  vEmpresa  := EmptyStr;
  vStatusEmpresa := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;
  vDataBase    := 0;

  case cbbTipoData.ItemIndex of
    0 : vTipoData := 'E';
    1 : vTipoData := 'V';
  end;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'B';
    3 : vStatus := 'BL';
    4 : vStatus := 'PC';
  end;

  case cbbSistema.ItemIndex of
    0 : vSistema := EmptyStr;
    1 : vSistema := 'S';
    2 : vSistema := 'N';
  end;

  case cbbStatusEmpresa.ItemIndex of
    0 : vStatusEmpresa := EmptyStr;
    1 : vStatusEmpresa := 'A';
    2 : vStatusEmpresa := 'I';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;
  vDataBase    := edtDataBase.Date;

  if (vDataBase < getDate) then
    vFiltro := 'Data Base: ' + edtDataBase.Text + ' ';

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;
  vFiltro := vFiltro + ' - Status: ' + cbbStatus.Text;

  if (vSistema <> EmptyStr) then
    vFiltro := vFiltro + ' - Sistema: ' + cbbSistema.Text;

  if (edtCodigoCliente.Text <> EmptyStr) then
  begin
    vCliente   := edtCodigoCliente.Text;
    vFiltro := vFiltro + ' - Cliente: ' + edtNomeCliente.Text;
  end
  else
    vCliente := EmptyStr;

  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor   := edtCodigoVendedor.Text;
    vFiltro := vFiltro + ' - Vendedor: ' + edtNomeVendedor.Text;
  end
  else
    vVendedor := EmptyStr;

  if (edtRegiao.Text <> EmptyStr) then
  begin
    vRegiao   := edtRegiao.Text;
    vFiltro := vFiltro + ' - Regiao: ' + edtDescricaoRegiao.Text;
  end
  else
    vRegiao := EmptyStr;

  if (cbbEmpresa.Text <> EmptyStr) then
  begin
    vEmpresa := cbbEmpresa.Properties.ListSource.DataSet.FieldByName('EMP_ID').AsString;
    vFiltro  := vFiltro + ' - Empresa: ' + cbbEmpresa.Text;
  end
  else
    vEmpresa := EmptyStr;

  case cbbListaBoletos.ItemIndex of
    0 : vBoletos := 'T';
    1 : vBoletos := 'S';
    2 : vBoletos := 'N';
  end;

  case cbbPgCartao.ItemIndex of
    0 : vCartao := 'N';
    1 : vCartao := 'S';
  end;

  case cbbQuebra.ItemIndex of
    0 : vQuebra := 'CLIENTE';
    1 : vQuebra := 'VENDEDOR';
    2 : vQuebra := 'REGIAO';
    3 : vQuebra := 'EMISSAO';
    4 : vQuebra := 'VENCIMENTO';
    5 : vQuebra := 'NOTA FISCAL';
  end;

end;

procedure TFrmRelContasReceberME.RDprintNewPage(Sender: TObject; Pagina: Integer);
begin
  inherited;
//         10        20        30        40        50        60        70        80        90    96
//123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456
//                                   RAZAO SOCIAL DA EMPRESA
// LISTAGEM DE CONTAS A RECEBER - ABERTOS - ANALITICO
// PERIODO DE DD/MM/AAAA A DD/MM/AAAA                         EMISSAO: 01/01/9999         PAG: 999
//------------------------------------------------------------------------------------------------
//COD CLIENTE NOME CLIENTE                                     VLR ABERTO VLR BAIXADO VALOR TOTAL
//------------------------------------------------------------------------------------------------
//00000000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXxxxxxxx  000.000,00  000.000,00 0.000.000,00
//   ---------------------------------------------------------------------------------------
//   STATUS  TIPO    COD REC DOCUMENTO DT.EMISSAO DT.VENCTO  VLR ABERTO VLR BAIX.  VLR TOTAL
//   ---------------------------------------------------------------------------------------
//   PARC.BX CREDITO 0000001 0123-1    DD/MM/AAAA DD/MM/AAAA  00.000,00 00.000,00 000.000,00
//   BAIXADO JUROS   0000001 0123-2    DD/MM/AAAA DD/MM/AAAA  00.000,00 00.000,00 000.000,00
//   ABERTO  DEBITO  0000001 4561-1    DD/MM/AAAA DD/MM/AAAA  00.000,00 00.000,00 000.000,00
//   PG.CC   DEBITO  0000001 4561-2    DD/MM/AAAA DD/MM/AAAA  00.000,00 00.000,00 000.000,00
//------------------------------------------------------------------------------------------------
//   TOTAL GERAL ->  VLR ABERTO: 0.000.000,00  VLR BAIXADO: 0.000.000,00  VLR TOTAL: 0.000.000,00
//------------------------------------------------------------------------------------------------

//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [negrito]);
//  RDprint.ImpF(03, 02, 'LISTAGEM DE CONTAS A RECEBER - ' + cbbStatus.Text + ' - '+ TGlobal.GetInstance.iif(cbbTipoRelatorio.ItemIndex = 0, 'SINTETICO', 'ANALITICO'), [negrito]);
//  RDprint.ImpF(04, 02, 'PERIODO: ' + cbbTipoData.Text + ' DE ' + FormatDateTime('dd/mm/yyyy', edtDataInicial.Date) + ' A ' + FormatDateTime('dd/mm/yyyy', edtDataFinal.Date), []);
//
//  RDprint.ImpF(04, 60, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), []);
//  RDprint.ImpF(04, 88, 'PAG: ' + IntToStr(Pagina), []);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//  vLinha := 6;
end;

end.
