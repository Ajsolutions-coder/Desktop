unit URelComissaoVendedor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls,
  JvCombobox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, System.DateUtils, JvBaseEdits, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, FireDAC.Comp.Client;

type
  TfrmRelComissaoVendedor = class(TFrmRelPadrao)
    pnlTipo: TPanel;
    pnlVendedor: TPanel;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpTipo: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    gpbOrdem: TGroupBox;
    cbbOrdem: TJvComboBox;
    tsCFOP: TTabSheet;
    grpSelecao: TGroupBox;
    lbl2: TLabel;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    edtCodigoNatOperacao: TJvComboEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    gridItensDBTableView1CadastroDBTableView1NOP_CFOP: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn;
    pnlPeriodo: TPanel;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    gpbCarga: TGroupBox;
    edtCarga: TJvCalcEdit;
    lblOutrasDespesas: TLabel;
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure cbbOrdemChange(Sender: TObject);
    procedure edtCodigoNatOperacaoButtonClick(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    procedure ImprimirRelatorio();
    procedure CarregarDadosVendedor();
    procedure PreencherFiltros;
    procedure HabilitaDesabilitaVendedor;
    procedure CarregarDadosNaturezaOperacao;
    function MontaSqlSelecao(): string;
    procedure GerarRelatorio;

  public
    { Public declarations }
  end;

var
  frmRelComissaoVendedor: TfrmRelComissaoVendedor;
  vTitulo, vOrdem, vTipo, vVendedor, vCarga, vCFOP: string;
  vLinha, i: Integer;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UntPesquisar, UDMVendedor, UClassVendedor, UClassNaturezaOperacao, UDMNaturezaOperacao, UDMBase;

procedure TfrmRelComissaoVendedor.BitBtn1Click(Sender: TObject);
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

      UClassVendedor.AbrirQueryRelComissaoSinteticoRdPrint(vOrdem,
                                                           vVendedor,
                                                           vCarga,
                                                           vCFOP,
                                                           vDataInicial,
                                                           vDataFinal);

      if (DMVendedor.fdqryRelComissaoSintetico.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
    finally
      UClassVendedor.FecharQueryRelComissaoSinteticoRdPrint;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelComissaoVendedor.btnConfirmarClick(Sender: TObject);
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

      UClassVendedor.AbrirQueryRelComissaoSinteticoRdPrint(vOrdem,
                                                           vVendedor,
                                                           vCarga,
                                                           vCFOP,
                                                           vDataInicial,
                                                           vDataFinal);

      if (DMVendedor.fdqryRelComissaoSintetico.RecordCount > 0) then
        ImprimirRelatorio
      else
        MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
    finally
      UClassVendedor.FecharQueryRelComissaoSinteticoRdPrint;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelComissaoVendedor.btnExcluirRegistroClick(Sender: TObject);
var
  Query: TFDQuery;
begin
  inherited;
  if (DMVendedor.fdqryLISTA_CFOP.RecordCount > 0) then
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMVendedor.fdtrnsVendedor;;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('delete from TB_COMISSAO_CFOP_DEDUZIR     ');
      Query.SQL.Add('where (CCD_EMPRESA = :CCD_EMPRESA) and   ');
      Query.SQL.Add('      (CCD_CFOP = :CCD_CFOP)             ');
      Query.ParamByName('CCD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('CCD_CFOP').AsInteger := DMVendedor.fdqryLISTA_CFOPNOP_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
      DMVendedor.fdqryLISTA_CFOP.Refresh;
    end;
  end;
end;

procedure TfrmRelComissaoVendedor.btnIncluirRegistroClick(Sender: TObject);
var
  Query: TFDQuery;
begin
  if (edtCodigoNatOperacao.Text = EmptyStr) then
    Exit;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMVendedor.fdtrnsVendedor;;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update or insert into TB_COMISSAO_CFOP_DEDUZIR (CCD_EMPRESA, CCD_CFOP)     ');
    Query.SQL.Add('                                        values (:CCD_EMPRESA, :CCD_CFOP)   ');
    Query.SQL.Add('                                      matching (CCD_EMPRESA, CCD_CFOP)     ');
    Query.ParamByName('CCD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CCD_CFOP').AsString := edtCodigoNatOperacao.Text;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
    DMVendedor.fdqryLISTA_CFOP.Refresh;
    edtCodigoNatOperacao.Clear;
  end;
end;

procedure TfrmRelComissaoVendedor.CarregarDadosNaturezaOperacao;
var
  vNaturezaOperacao: TNaturezaOperacao;
begin
  if (edtCodigoNatOperacao.Text = EmptyStr) then
    Exit;

  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(StrToInt(edtCodigoNatOperacao.Text));
  try
    if (vNaturezaOperacao.NopId = 0) then
    begin
      edtCodigoNatOperacao.Clear;
      edtCodigoNatOperacao.SetFocus;
      raise Exception.Create('Natureza Operação informada não existe.');
    end;
    edtCodigoNatOperacao.Text := IntToStr(vNaturezaOperacao.NopId);
  finally
    FreeAndNil(vNaturezaOperacao);
  end;
end;

procedure TfrmRelComissaoVendedor.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  edtNomeVendedor.Clear;
  if (edtCodigoVendedor.Text = EmptyStr) then
    Exit;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoVendedor.Text));
  try
    edtCodigoVendedor.Text := IntToStr(vVendedor.VdrId);
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmRelComissaoVendedor.cbbOrdemChange(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaVendedor;
end;

procedure TfrmRelComissaoVendedor.edtCodigoNatOperacaoButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'), 970, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza de Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoNatOperacao.Text := UClassNaturezaOperacao.RetornarQueryPesquisa('E').FieldByName('nop_id').AsString;
        CarregarDadosNaturezaOperacao;
        btnIncluirRegistro.Click;
        edtCodigoNatOperacao.SetFocus;
      end
      else
        edtCodigoNatOperacao.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelComissaoVendedor.edtCodigoVendedorButtonClick(Sender: TObject);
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

procedure TfrmRelComissaoVendedor.edtCodigoVendedorExit(Sender: TObject);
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

procedure TfrmRelComissaoVendedor.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  edtDataFinal.Date := EndOfTheMonth(edtDataInicial.Date);
end;

procedure TfrmRelComissaoVendedor.FormShow(Sender: TObject);
begin
  inherited;
  pgcManutencao.ActivePage := tsFiltros;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  cbbTipoRelatorio.SetFocus;
  HabilitaDesabilitaVendedor;

  // Abrir a Query que apresenta os dados no GRID
  UClassVendedor.FecharQueryListaCFOP;
  UClassVendedor.AbrirQueryListaCFOP();
end;

procedure TfrmRelComissaoVendedor.GerarRelatorio;
begin
  try
    DMVendedor.frxrprtTICKET_COMISSAO_VENDEDOR.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelComissaoVendedor.HabilitaDesabilitaVendedor;
begin
  if (cbbTipoRelatorio.ItemIndex = 0) then
  begin
    edtCodigoVendedor.Enabled := False;
    edtCodigoVendedor.Text := '';
    edtNomeVendedor.Text := ''
  end
  else
    edtCodigoVendedor.Enabled := True;
end;

procedure TfrmRelComissaoVendedor.ImprimirRelatorio;
var
  vTotalVendido, vTotalComissao, vVendedorTotal, vVendedorComissao, vTotalDevolucao: Currency;
  vDevComissao, vComissaoFinal, vSaldoFlex, vSaldoDevFlex: Currency;
  procedure IncrementaLinha();
  begin
    if (vLinha = 65) then
      RDprint.Novapagina
    else
      vLinha := vLinha + 1;
  end;
begin
  i              := 0;
  vTotalVendido  := 0;
  vTotalComissao := 0;
  vDevComissao     := 0;
  vComissaoFinal := 0;
  vTotalDevolucao := 0;

  RDprint.Abrir;
  if (DMVendedor.fdqryRelComissaoSintetico.RecordCount > 0) then
  begin
    DMVendedor.fdqryRelComissaoSintetico.First; //Posiciona no primeiro registro da tabela filtrada
    while not(DMVendedor.fdqryRelComissaoSintetico.Eof) do
    begin
      i := i + 1;
      //SINTETICO
      if (cbbTipoRelatorio.ItemIndex = 0) then
      begin
        RDprint.ImpVal(vLinha, 2, '000', i, [comp12]);
        RDprint.ImpF(vLinha, 6, Copy(DMVendedor.fdqryRelComissaoSinteticoVDR_FANTASIA_APELIDO.AsString, 01, 23), [comp12]);
        RDprint.ImpVal(vLinha, 21, '###,##0', DMVendedor.fdqryRelComissaoSinteticoNR_PEDIDOS.AsInteger, [comp12]);
        RDprint.ImpVal(vLinha, 29, '###,##0', DMVendedor.fdqryRelComissaoSinteticoNR_CLIENTES.AsInteger, [comp12]);
        RDprint.ImpVal(vLinha, 37, '###,##0.00', DMVendedor.fdqryRelComissaoSinteticoVALOR_PEDIDO.AsCurrency, [comp12]);

        RDprint.ImpVal(vLinha, 48, '##0.00', TGlobal.GetInstance.Arredondar(((DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency * 100) /
                                                                              DMVendedor.fdqryRelComissaoSinteticoVALOR_PEDIDO.AsCurrency), 2), [comp12]);

        RDprint.ImpVal(vLinha, 56, '##,##0.00', DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency, [comp12]);

        RDprint.ImpVal(vLinha, 66, '##,##0.00', DMVendedor.fdqryRelComissaoSinteticoVALOR_DEVOLVIDO.AsCurrency +
                                                DMVendedor.fdqryRelComissaoSinteticoDEDUZIR_VALOR.AsCurrency, [comp12]);

        RDprint.ImpVal(vLinha, 76, '##,##0.00', + DMVendedor.fdqryRelComissaoSinteticoVALOR_DEV_COMISSAO.AsCurrency +
                                                  DMVendedor.fdqryRelComissaoSinteticoDEDUZIR_COMISSAO.AsCurrency, [comp12]);

        RDprint.ImpVal(vLinha, 87, '##,##0.00', (DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency -
                                                (DMVendedor.fdqryRelComissaoSinteticoVALOR_DEV_COMISSAO.AsCurrency +
                                                 DMVendedor.fdqryRelComissaoSinteticoDEDUZIR_COMISSAO.AsCurrency)), [comp12]);

        vTotalDevolucao := vTotalDevolucao + DMVendedor.fdqryRelComissaoSinteticoVALOR_DEVOLVIDO.AsCurrency +
                                             DMVendedor.fdqryRelComissaoSinteticoDEDUZIR_VALOR.AsCurrency;

        vDevComissao     := vDevComissao + DMVendedor.fdqryRelComissaoSinteticoVALOR_DEV_COMISSAO.AsCurrency +
                                           DMVendedor.fdqryRelComissaoSinteticoDEDUZIR_COMISSAO.AsCurrency;

        IncrementaLinha; //Incrementa linha
      end
      else
      begin
        //Filtro os dados Analiticos
        UClassVendedor.AbrirQueryRelComissaoAnaliticoRdPrint(DMVendedor.fdqryRelComissaoSinteticoPEV_VENDEDOR.AsString,
                                                             vDataInicial,
                                                             vDataFinal);

        UClassVendedor.AbrirQueryRelComissaoDevolucaoRdPrint(DMVendedor.fdqryRelComissaoSinteticoPEV_VENDEDOR.AsString,
                                                             vDataInicial,
                                                             vDataFinal);

        UClassVendedor.AbrirQueryRelComissaoDeduzir(DMVendedor.fdqryRelComissaoSinteticoPEV_VENDEDOR.AsString,
                                                    vCarga,
                                                    vCFOP,
                                                    vDataInicial,
                                                    vDataFinal);

        //Cabecalho da quebra por vendedor
        RDprint.ImpF(vLinha, 02, 'NOME VENDEDOR:', [comp12, negrito]);
        RDprint.ImpVal(vLinha, 17, '000', DMVendedor.fdqryRelComissaoSinteticoPEV_VENDEDOR.AsInteger, [comp12, negrito]);
        RDprint.ImpF(vLinha, 21, '-', [comp12, negrito]);
        RDprint.ImpF(vLinha, 23, DMVendedor.fdqryRelComissaoSinteticoVDR_FANTASIA_APELIDO.AsString, [comp12, negrito]);
        IncrementaLinha;

        RDprint.LinhaH(vLinha, 01, 96, 0, false);
        IncrementaLinha;

        if (DMVendedor.fdqryRelComissaoAnalitico.RecordCount > 0) then
        begin
          RDprint.ImpF(vLinha, 02, 'PEDIDOS VENDA', [comp12, negrito]);
          IncrementaLinha;
          DMVendedor.fdqryRelComissaoAnalitico.First; //Posiciona no primeiro registro da tabela filtrada

          while not(DMVendedor.fdqryRelComissaoAnalitico.Eof) do
          begin

            RDprint.ImpVal(vLinha, 02, '000000', DMVendedor.fdqryRelComissaoAnaliticoPEV_ID.AsInteger, [comp12]);
            RDprint.ImpF(vLinha, 09, FormatDateTime('dd/mm/yy', DMVendedor.fdqryRelComissaoAnaliticoPEV_DT_FATURAMENTO.AsDateTime), [comp12]);

            RDprint.ImpF(vLinha, 18, Copy(DMVendedor.fdqryRelComissaoAnaliticoPEV_CLIENTE.AsString + ' - ' +DMVendedor.fdqryRelComissaoAnaliticoCLI_RSOCIAL_NOME.AsString, 1, 44), [comp20]);

            RDprint.ImpVal(vLinha, 53, '#,###,##0.00', DMVendedor.fdqryRelComissaoAnaliticoPEV_VALOR_TOTAL.AsCurrency, [comp12]);

            RDprint.ImpVal(vLinha, 67, '##0.00', ((DMVendedor.fdqryRelComissaoAnaliticoPEV_VALOR_COMISSAO.AsCurrency * 100) / DMVendedor.fdqryRelComissaoAnaliticoPEV_VALOR_TOTAL.AsCurrency), [comp12]);

            RDprint.ImpVal(vLinha, 74, '#,###,##0.00', DMVendedor.fdqryRelComissaoAnaliticoPEV_VALOR_COMISSAO.AsCurrency, [comp12]);

            RDprint.ImpVal(vLinha, 88, '#,##0.00', DMVendedor.fdqryRelComissaoAnaliticoPEV_SALDO_FLEX.AsCurrency, [comp12]);
            IncrementaLinha;

            DMVendedor.fdqryRelComissaoAnalitico.Next; //Proximo registro
          end;
        end;

        if ((DMVendedor.fdqryRelComissaoDevolucao.RecordCount +
             DMVendedor.fdqryRelComissaoDeduzir.RecordCount) > 0)
        then
          RDprint.ImpF(vLinha, 32, 'TOTAL VENDA     ->', [comp12, negrito])
        else
        begin
          RDprint.LinhaH(vLinha, 01, 96, 0, false);
          IncrementaLinha;
          RDprint.ImpF(vLinha, 32, 'TOTAL VENDEDOR  ->', [comp12, negrito]);
        end;

        RDprint.ImpVal(vLinha, 52, '##,###,##0.00', DMVendedor.fdqryRelComissaoSinteticoVALOR_PEDIDO.AsCurrency, [comp12, negrito]);
        RDprint.ImpVal(vLinha, 67, '##0.00', ((DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency * 100) / DMVendedor.fdqryRelComissaoSinteticoVALOR_PEDIDO.AsCurrency), [comp12, negrito]);
        RDprint.ImpVal(vLinha, 74, '#,###,##0.00', DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency, [comp12, negrito]);
        RDprint.ImpVal(vLinha, 88, '#,##0.00', DMVendedor.fdqryRelComissaoSinteticoVALOR_SALDO_FLEX.AsCurrency, [comp12, negrito]);
        IncrementaLinha;

        // DEVOLUCOES
        vTotalDevolucao := 0;
        vSaldoDevFlex := 0;

        if ((DMVendedor.fdqryRelComissaoDevolucao.RecordCount +
             DMVendedor.fdqryRelComissaoDeduzir.RecordCount) > 0)
        then

        begin
          if (DMVendedor.fdqryRelComissaoDevolucao.RecordCount > 0) then
          begin
            RDprint.ImpF(vLinha, 02, 'DEVOLUCOES', [comp12, negrito]);
            IncrementaLinha;

            DMVendedor.fdqryRelComissaoDevolucao.First; //Posiciona no primeiro registro da tabela filtrada
            while not(DMVendedor.fdqryRelComissaoDevolucao.Eof) do
            begin

              RDprint.ImpVal(vLinha, 02, '000000', DMVendedor.fdqryRelComissaoDevolucaoDEV_PEDIDO.AsInteger, [comp12]);
              RDprint.ImpF(vLinha, 09, FormatDateTime('dd/mm/yy', DMVendedor.fdqryRelComissaoDevolucaoDEV_DT_EMISSAO.AsDateTime), [comp12]);
              RDprint.ImpF(vLinha, 18, Copy(DMVendedor.fdqryRelComissaoDevolucaoDEV_CLIENTE.AsString + ' - ' +DMVendedor.fdqryRelComissaoDevolucaoCLI_RSOCIAL_NOME.AsString, 1, 44), [comp20]);
              RDprint.ImpVal(vLinha, 53, '#,###,##0.00', DMVendedor.fdqryRelComissaoDevolucaoDEV_TOTAL_DEVOLUCAO.AsCurrency, [comp12]);
              RDprint.ImpVal(vLinha, 67, '##0.00', ((DMVendedor.fdqryRelComissaoDevolucaoDEV_VALOR_COMISSAO.AsCurrency * 100) / DMVendedor.fdqryRelComissaoDevolucaoDEV_TOTAL_DEVOLUCAO.AsCurrency), [comp12]);
              RDprint.ImpVal(vLinha, 74, '#,###,##0.00', DMVendedor.fdqryRelComissaoDevolucaoDEV_VALOR_COMISSAO.AsCurrency, [comp12]);
              RDprint.ImpVal(vLinha, 88, '#,##0.00', DMVendedor.fdqryRelComissaoDevolucaoDEV_SALDO_FLEX.AsCurrency, [comp12]);
              IncrementaLinha;

              vTotalDevolucao := vTotalDevolucao + DMVendedor.fdqryRelComissaoDevolucaoDEV_TOTAL_DEVOLUCAO.AsCurrency;
              vDevComissao := vDevComissao + DMVendedor.fdqryRelComissaoDevolucaoDEV_VALOR_COMISSAO.AsCurrency;
              vSaldoDevFlex := vSaldoDevFlex + DMVendedor.fdqryRelComissaoDevolucaoDEV_SALDO_FLEX.AsCurrency;

              DMVendedor.fdqryRelComissaoDevolucao.Next; //Proximo registro
            end;
          end;

          if (DMVendedor.fdqryRelComissaoDeduzir.RecordCount > 0) then
          begin
            RDprint.ImpF(vLinha, 02, 'DEDUCOES', [comp12, negrito]);
            IncrementaLinha;

            DMVendedor.fdqryRelComissaoDeduzir.First; //Posiciona no primeiro registro da tabela filtrada
            while not(DMVendedor.fdqryRelComissaoDeduzir.Eof) do
            begin

              RDprint.ImpVal(vLinha, 02, '000000', DMVendedor.fdqryRelComissaoDeduzirPEV_ID.AsInteger, [comp12]);
              RDprint.ImpF(vLinha, 09, FormatDateTime('dd/mm/yy', DMVendedor.fdqryRelComissaoDeduzirPEV_DT_FATURAMENTO.AsDateTime), [comp12]);
              RDprint.ImpF(vLinha, 18, Copy(DMVendedor.fdqryRelComissaoDeduzirPEV_CLIENTE.AsString + ' - ' +DMVendedor.fdqryRelComissaoDeduzirCLI_RSOCIAL_NOME.AsString, 1, 44), [comp20]);
              RDprint.ImpVal(vLinha, 53, '#,###,##0.00', DMVendedor.fdqryRelComissaoDeduzirPEV_VALOR_TOTAL.AsCurrency, [comp12]);
              RDprint.ImpVal(vLinha, 67, '##0.00', ((DMVendedor.fdqryRelComissaoDeduzirPEV_VALOR_COMISSAO.AsCurrency * 100) / DMVendedor.fdqryRelComissaoDevolucaoDEV_TOTAL_DEVOLUCAO.AsCurrency), [comp12]);
              RDprint.ImpVal(vLinha, 74, '#,###,##0.00', DMVendedor.fdqryRelComissaoDeduzirPEV_VALOR_COMISSAO.AsCurrency, [comp12]);
              RDprint.ImpVal(vLinha, 88, '#,##0.00', DMVendedor.fdqryRelComissaoDeduzirPEV_SALDO_FLEX.AsCurrency, [comp12]);
              IncrementaLinha;

              vTotalDevolucao := vTotalDevolucao + DMVendedor.fdqryRelComissaoDeduzirPEV_VALOR_TOTAL.AsCurrency;
              vDevComissao := vDevComissao + DMVendedor.fdqryRelComissaoDeduzirPEV_VALOR_COMISSAO.AsCurrency;
              vSaldoDevFlex := vSaldoDevFlex + DMVendedor.fdqryRelComissaoDeduzirPEV_SALDO_FLEX.AsCurrency;

              DMVendedor.fdqryRelComissaoDeduzir.Next; //Proximo registro
            end;
          end;

          RDprint.ImpF(vLinha, 32, 'TOTAL DEV/DED   ->', [comp12, negrito]);
          RDprint.ImpVal(vLinha, 52, '##,###,##0.00', vTotalDevolucao, [comp12, negrito]);
          RDprint.ImpVal(vLinha, 67, '##0.00', ((DMVendedor.fdqryRelComissaoSinteticoVALOR_DEV_COMISSAO.AsCurrency * 100) / vTotalDevolucao), [comp12, negrito]);
          RDprint.ImpVal(vLinha, 74, '#,###,##0.00', DMVendedor.fdqryRelComissaoSinteticoVALOR_DEV_COMISSAO.AsCurrency, [comp12, negrito]);
          RDprint.ImpVal(vLinha, 88, '#,##0.00', DMVendedor.fdqryRelComissaoSinteticoSALDO_FLEX_DEV.AsCurrency, [comp12, negrito]);
          IncrementaLinha;

          RDprint.LinhaH(vLinha, 01, 96, 0, false);
          IncrementaLinha;

          RDprint.ImpF(vLinha, 32, 'TOTAL VENDEDOR  ->', [comp12, negrito]);
          RDprint.ImpVal(vLinha, 52, '##,###,##0.00', (DMVendedor.fdqryRelComissaoSinteticoVALOR_PEDIDO.AsCurrency -
                                                       vTotalDevolucao), [comp12, negrito]);

          RDprint.ImpVal(vLinha, 67, '##0.00', (((DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency -
                                                  DMVendedor.fdqryRelComissaoSinteticoVALOR_DEV_COMISSAO.AsCurrency) * 100) /
                                                  (DMVendedor.fdqryRelComissaoSinteticoVALOR_PEDIDO.AsCurrency - vTotalDevolucao)), [comp12, negrito]);

          RDprint.ImpVal(vLinha, 74, '#,###,##0.00', DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency - vDevComissao, [comp12, negrito]);

          RDprint.ImpVal(vLinha, 88, '#,##0.00', (DMVendedor.fdqryRelComissaoSinteticoVALOR_SALDO_FLEX.AsCurrency -
                                                 abs(vSaldoDevFlex)), [comp12, negrito]);
          IncrementaLinha;
        end;
        RDprint.LinhaH(vLinha, 01, 96, 0, false);
        IncrementaLinha;
      end;

      vTotalVendido  := vTotalVendido + DMVendedor.fdqryRelComissaoSinteticoVALOR_PEDIDO.AsCurrency;
      vTotalComissao := vTotalComissao + DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency;
      //vDevComissao     := vDevComissao + DMVendedor.fdqryRelComissaoSinteticoVALOR_DEV_COMISSAO.AsCurrency;
      vComissaoFinal := vComissaoFinal + DMVendedor.fdqryRelComissaoSinteticoVALOR_COMISSAO.AsCurrency;
      vSaldoFlex     := vSaldoFlex + (DMVendedor.fdqryRelComissaoSinteticoVALOR_SALDO_FLEX.AsCurrency -
                                     abs(vSaldoDevFlex)); //DMVendedor.fdqryRelComissaoSinteticoSALDO_FLEX_DEV.AsCurrency;
      DMVendedor.fdqryRelComissaoSintetico.Next; //Proximo registro
    end;
  end;
  //SINTETICO
  if (cbbTipoRelatorio.ItemIndex = 0) then
  begin
    RDprint.LinhaH(vLinha, 01, 96, 0, false);
    IncrementaLinha;
    RDprint.ImpF(vLinha, 02, 'TOTAL GERAL ->', [comp12, negrito]);
    RDprint.ImpVal(vLinha, 34, '##,###,##0.00', vTotalVendido, [comp12, negrito]);
    RDprint.ImpVal(vLinha, 48, '##0.00', ((vTotalComissao * 100) / vTotalVendido), [comp12, negrito]);
    RDprint.ImpVal(vLinha, 56, '###,##0.00', vTotalComissao, [comp12, negrito]);
    RDprint.ImpVal(vLinha, 66, '##,##0.00', vTotalDevolucao, [comp12, negrito]);
    RDprint.ImpVal(vLinha, 76, '##,##0.00', vDevComissao, [comp12, negrito]);
    RDprint.ImpVal(vLinha, 87, '##,##0.00', (vComissaoFinal - vDevComissao), [comp12, negrito]);

    IncrementaLinha;
  end
  else
  begin
    RDprint.ImpF(vLinha, 32, 'TOTAL GERAL     ->', [comp12, negrito]);
    RDprint.ImpVal(vLinha, 52, '##,###,##0.00', vTotalVendido - vTotalDevolucao, [comp12, negrito]);
    RDprint.ImpVal(vLinha, 67, '##0.00', (((vTotalComissao - vDevComissao) * 100) / (vTotalVendido - vTotalDevolucao)), [comp12, negrito]);
    RDprint.ImpVal(vLinha, 74, '#,###,##0.00', (vTotalComissao - vDevComissao), [comp12, negrito]);
    RDprint.ImpVal(vLinha, 88, '#,##0.00', vSaldoFlex, [comp12, negrito]);

    IncrementaLinha;
  end;
  RDprint.Fechar;
end;

function TfrmRelComissaoVendedor.MontaSqlSelecao: string;
var
  vSql: string;
begin
  vSql := EmptyStr;
  if (DMVendedor.fdqryLISTA_CFOP.RecordCount > 0) then
  begin
    DMVendedor.fdqryLISTA_CFOP.First;
    vSql := 'and (';
    while not(DMVendedor.fdqryLISTA_CFOP.Eof) do
    begin
      vSql := vSql + '(tb_nat_deduzir.nop_id = ' + QuotedStr(DMVendedor.fdqryLISTA_CFOPNOP_ID.AsString) + ')';
      DMVendedor.fdqryLISTA_CFOP.Next;
      if not(DMVendedor.fdqryLISTA_CFOP.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TfrmRelComissaoVendedor.PreencherFiltros;
begin
  vTipo          := EmptyStr;
  vOrdem         := EmptyStr;
  vVendedor      := EmptyStr;
  vCarga         := EmptyStr;
  vTitulo        := EmptyStr;
  vCFOP          := EmptyStr;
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

  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := edtCodigoVendedor.Text;
    vTitulo := vTitulo + ' \ VENDEDOR: ' + edtNomeVendedor.Text;
  end;

  if (edtCarga.Text <> EmptyStr) then
  begin
    vCarga := edtCarga.Text;
      vTitulo := vTitulo + ' \ CARGA: ' + edtCarga.Text;
  end;

  if (DMVendedor.fdqryLISTA_CFOP.RecordCount > 0) then
    vCFOP := MontaSqlSelecao;
end;

procedure TfrmRelComissaoVendedor.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
//RELATORIO SINTETICO
{
00       10        20        30        40        50        60        70        80        90
1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
                               RAZAO SOCIAL DA EMPRESA
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX        EMISSAO: 01/01/9999  PAG: 999
------------------------------------------------------------------------------------------------
 ORD VENDEDOR       NR PED. NR CLI. VLR.VENDA COMIS(%) VLR COMIS  VLR DEV  COMIS DEV TOTAL COMIS
------------------------------------------------------------------------------------------------
 XXX XXXXXXXXXX     100.100 100.100 999.999,99 999,99  99.999,99 99.999,99 99.999,99  999.999,99
------------------------------------------------------------------------------------------------
                                 99.999.999,99 999,99  99.999,99 99.999,99 99.999,99  999.999,99
}
//RELATORIO ANALITICO
{
00       10        20        30        40        50        60        70        80        90
1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
                               RAZAO SOCIAL DA EMPRESA
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX        EMISSAO: 01/01/9999  PAG: 999
------------------------------------------------------------------------------------------------
 PEDIDO FATURADO CLIENTE - RAZAO SOCIAL              VLR PEDIDO COMISSAO VLR COMISSAO SALDO FLEX
------------------------------------------------------------------------------------------------
 NOME VENDEDOR: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX     NR PEDIDOS: 000.000 NR CLIENTES: 000.000
------------------------------------------------------------------------------------------------
Pedidos Venda
 XXXXXXXXX  XXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXX 9.999.999,99  999,99 9.999.999,99  99.999,99
                               TOTAL VENDA     ->  99.999.999,99  999,99 9.999.999,99  99.999,99
Devoluções
 XXXXXXXXX  XXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXX 9.999.999,99  999,99 9.999.999,99  99.999,99
                               TOTAL DEVOLUCAO ->  99.999.999,99  999,99 9.999.999,99  99.999,99
                               TOTAL VENDEDOR  ->  99.999.999,99  999,99 9.999.999,99  99.999,99
------------------------------------------------------------------------------------------------
                               TOTAL GERAL     ->  99.999.999,99  999,99 9.999.999,99  99.999,99
}
  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12,  negrito]);
  RDprint.ImpF(03, 02, vTitulo, [comp12,  negrito]);
  RDprint.ImpF(04, 02, ('RELATORIO COMISSAO DE VENDEDOR ' + cbbTipoRelatorio.Text), [comp12,  negrito]);
  RDprint.ImpF(04, 63, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), [comp12, negrito]);
  RDprint.ImpF(04, 89, 'PAG: ' + IntToStr(Pagina), [comp12, negrito]);
  RDprint.LinhaH(05, 01, 96, 0, false);

  if (cbbTipoRelatorio.ItemIndex = 0) then
    RDprint.ImpF(06, 02, 'ORD VENDEDOR       NR PED. NR CLI. VLR.VENDA COMIS(%) VLR COMIS  VLR DED  COMIS DED TOTAL COMIS', [comp12, negrito])
  else
    RDprint.ImpF(06, 02, 'PEDIDO FATURADO CLIENTE - RAZAO SOCIAL              VLR PEDIDO COMISSAO VLR COMISSAO SALDO FLEX', [comp12, negrito]);

  RDprint.LinhaH(07, 01, 96, 0, false);
  vLinha := 8;
end;

end.
