unit URelTabelaPreco;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  JvExStdCtrls, JvCombobox, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, JvBaseEdits, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  Vcl.ExtDlgs, System.IniFiles, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmRelTabelaPreco = class(TFrmRelPadrao)
    pnl3: TPanel;
    grpTabela: TGroupBox;
    edtCodigoTabela: TJvComboEdit;
    edtDescricaoTabela: TcxTextEdit;
    pnl2: TPanel;
    grpSubGrupo: TGroupBox;
    edtCodigoSubGrupo: TJvComboEdit;
    edtDescricaoSubGrupo: TcxTextEdit;
    pnl1: TPanel;
    grpTipoProduto: TGroupBox;
    cbbTipoProduto: TJvComboBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtTipoTabela: TcxTextEdit;
    lbl3: TLabel;
    lbl4: TLabel;
    edtValor: TJvCalcEdit;
    grpMostrarRef: TGroupBox;
    grpDesVista: TGroupBox;
    edtDescVista: TJvCalcEdit;
    cbbRef: TJvComboBox;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpEstoque: TGroupBox;
    cbbExibeEstoque: TJvComboBox;
    grpPosicao: TGroupBox;
    cbbPosicao: TJvComboBox;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    grpMinimo: TGroupBox;
    cbbMinimo: TJvComboBox;
    grpOrdem: TGroupBox;
    cbbOrdemRel: TJvComboBox;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    tsCaminhoArquivo: TTabSheet;
    dlgOpenPicPicture: TOpenPictureDialog;
    Panel1: TPanel;
    grpImpressao: TGroupBox;
    Label20: TLabel;
    btnArquivo: TBitBtn;
    edtCaminho: TcxTextEdit;
    grpPercST: TGroupBox;
    edtPercST: TJvCalcEdit;
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoTabelaButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoSubGrupoExit(Sender: TObject);
    procedure edtCodigoTabelaExit(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoSubGrupoButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnArquivoClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosGrupo();
    procedure CarregarDadosSubGrupo();
    procedure CarregarDadosMarca();
    procedure CarregarDadosTabelaPreco();
    procedure ImprimirRelatorio;
    procedure GerarRelatorio();

    procedure SalvarConfiguracao();
    procedure CarregarConfiguracao();

  public
    { Public declarations }
  end;

var
  frmRelTabelaPreco: TfrmRelTabelaPreco;
  vStatus, vGrupo, vSubGrupo, vMarca, vTipoProduto, vTabelaPreco: string;
  vExibeEstoque, vOrdemRel, vMinimo, vPosicao: string;
  vLinha : Integer;

implementation

{$R *.dfm}

uses UntPesquisar, UDMProdMarca, UClassProdMarca, UClassProdGrupo,
  UClassProdSubGrupo, UClassTabelaPreco, UDMTabelaPreco, UClassGlobal,
  UDMProdGrupo, UDMProdSubGrupo, UClassProduto, UDMProduto;

procedure TfrmRelTabelaPreco.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    edtCaminho.Text := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmRelTabelaPreco.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      SalvarConfiguracao;
      PreencherFiltros;
      UClassProduto.AbrirQueryRelProdutoTabelaPreco(vStatus,
                                                    vGrupo,
                                                    vSubGrupo,
                                                    vMarca,
                                                    vTipoProduto,
                                                    vExibeEstoque,
                                                    vMinimo,
                                                    vOrdemRel,
                                                    vPosicao);
      if FileExists(edtCaminho.Text) then
        GerarRelatorio
      else
        ImprimirRelatorio;
    finally
      UClassProduto.FecharQueryRelProdutoTabelaPreco;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelTabelaPreco.CarregarConfiguracao;
var
  ini: TIniFile;
  vArquivo: String;
begin
  vArquivo := ExtractFilePath(Application.ExeName) + 'ConfRelTabelaPreco.ini';
  ini := TIniFile.Create(vArquivo);
  try
      edtCaminho.Text := Ini.ReadString('CONF', 'IMPRESSAO', edtCaminho.Text);
  finally
    ini.Free;
  end;
end;

procedure TfrmRelTabelaPreco.CarregarDadosGrupo;
var
  vProdGrupo: TProdGrupo;
begin
  if (edtCodigoGrupo.Text = EmptyStr) then
  begin
    edtDescricaoGrupo.Clear;
    Exit;
  end;
  vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToInt(edtCodigoGrupo.Text));
  try
    if (vProdGrupo.PGruId = 0) then
    begin
      edtDescricaoGrupo.Clear;
      edtCodigoGrupo.Clear;
      edtCodigoGrupo.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
    edtDescricaoGrupo.Text := vProdGrupo.PGruDescricao;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TfrmRelTabelaPreco.CarregarDadosMarca;
var
  vProdMarca: TProdMarca;
begin
  if (edtCodigoMarca.Text = EmptyStr) then
  begin
    edtDescricaoMarca.Clear;
    Exit;
  end;
  vProdMarca := UClassProdMarca.RetornaDadosMarca(StrToInt(edtCodigoMarca.Text));
  try
    if (vProdMarca.PMarId = 0) then
    begin
      edtDescricaoMarca.Clear;
      edtCodigoMarca.Clear;
      edtCodigoMarca.SetFocus;
      raise Exception.Create('Marca informada não existe.');
    end;
    edtDescricaoMarca.Text := vProdMarca.PMarNome;
  finally
    FreeAndNil(vProdMarca);
  end;
end;

procedure TfrmRelTabelaPreco.CarregarDadosSubGrupo;
var
  vProdSubGrupo: TProdSubGrupo;
begin
  if (edtCodigoSubGrupo.Text = EmptyStr) then
  begin
    edtDescricaoSubGrupo.Clear;
    Exit;
  end;
  vProdSubGrupo := UClassProdSubGrupo.RetornaDadosSubGrupo(StrToInt(edtCodigoSubGrupo.Text));
  try
    if (vProdSubGrupo.PSubGrupId = 0) then
    begin
      edtDescricaoSubGrupo.Clear;
      edtCodigoSubGrupo.Clear;
      edtCodigoSubGrupo.SetFocus;
      raise Exception.Create('Sub Grupo informado não existe.');
    end;
    edtDescricaoSubGrupo.Text := vProdSubGrupo.PSubGrupoNome;
  finally
    FreeAndNil(vProdSubGrupo);
  end;
end;

procedure TfrmRelTabelaPreco.CarregarDadosTabelaPreco;
var
  vTabelaPreco: TTabelaPreco;
begin
  if (edtCodigoTabela.Text = EmptyStr) then
  begin
    edtDescricaoTabela.Clear;
    edtTipoTabela.Clear;
    edtValor.Clear;
    Exit;
  end;
  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(StrToInt(edtCodigoTabela.Text));
  try
    if (vTabelaPreco.TbpId = 0) then
    begin
      edtDescricaoSubGrupo.Clear;
      edtCodigoSubGrupo.Clear;
      edtCodigoSubGrupo.SetFocus;
      raise Exception.Create('Tabela de Preço informada não existe.');
    end;
    edtDescricaoTabela.Text := vTabelaPreco.TbpDescricao;
    if vTabelaPreco.TbpTipo = 'D' then
      edtTipoTabela.Text := 'DESCONTO'
    else
      edtTipoTabela.Text := 'ACRÉSCIMO';
    edtValor.Value := vTabelaPreco.TbpValor;
  finally
    FreeAndNil(vTabelaPreco);
  end;
end;

procedure TfrmRelTabelaPreco.edtCodigoGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoGrupo.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      CarregarDadosGrupo;
      edtCodigoGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelTabelaPreco.edtCodigoGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelTabelaPreco.edtCodigoMarcaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoMarca.Text := DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsString;
      CarregarDadosMarca;
      edtCodigoMarca.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelTabelaPreco.edtCodigoMarcaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosMarca;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelTabelaPreco.edtCodigoSubGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 688, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoSubGrupo.Text := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsString;
      CarregarDadosSubGrupo;
      edtCodigoSubGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelTabelaPreco.edtCodigoSubGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSubGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelTabelaPreco.edtCodigoTabelaButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPreco.RetornarQueryPesquisa, 890, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tabela de Preço';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoTabela.Text := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsString;
      CarregarDadosTabelaPreco;
      edtCodigoTabela.SetFocus;
    end
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelTabelaPreco.edtCodigoTabelaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTabelaPreco;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelTabelaPreco.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista SubGrupo para Lookup
  UClassProdSubGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;
  // Abrir Query Lista Tabela de Preço para Lookup
  UClassTabelaPreco.AbrirQueryLista;
  //Carregar configuração
  CarregarConfiguracao;
//  if (edtCaminho.Text = EmptyStr) then
//  begin
//    MessageDlg('Caminho da impressão não configurado', mtWarning, [mbOK], 0);
//    pgcManutencao.ActivePage := tsCaminhoArquivo;
//    edtCaminho.SetFocus;
//  end;
end;

procedure TfrmRelTabelaPreco.GerarRelatorio;
begin
  if FileExists(edtCaminho.Text) then
  begin
    with DMProduto.frxTabela_Preco do
    begin
      // Abro o arquivo para impressão
      Clear;
      LoadFromFile(edtCaminho.Text);
      variables['vNomeEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);
      PrepareReport();
      ShowReport();
    end;
  end
  else
    MessageDlg('Caminho do arquivo não encontrado.', mtWarning, [mbOK], 0);
end;

procedure TfrmRelTabelaPreco.ImprimirRelatorio;
//var
//  vTotalItem, vDescItem, vTotalGrupo, vTotalConversao: Currency;
//  vPrVista, vPrUniVista, vPrUniPrazo: Currency;
//  vGrupo, vST: string;
//  procedure IncrementaLinha();
//  begin
//    if (vLinha = 65) then
//      RDprint.Novapagina
//    else
//      vLinha := vLinha + 1;
//  end;
begin
//
//  RDprint.Abrir;
//  DMProduto.fdqryRel_Prod_Tabela_Preco.First;
//  while not(DMProduto.fdqryRel_Prod_Tabela_Preco.Eof) do
//  begin
//    vTotalItem  := 0;
//    vDescItem   := 0;
//    vTotalGrupo := 0;
//    vPrVista    := 0;
//    vPrUniVista := 0;
//    vPrUniPrazo := 0;
//    vST         := EmptyStr;
//
//    //Calculo o valor do item levando em consideração a tabela de preço
//    if (edtTipoTabela.Text = 'DESCONTO') then
//      vTotalItem := DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_PRECO_VENDA.AsCurrency
//                    - ((DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_PRECO_VENDA.AsCurrency * edtValor.Value) / 100)
//    else
//      vTotalItem := DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_PRECO_VENDA.AsCurrency
//                    + ((DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_PRECO_VENDA.AsCurrency * edtValor.Value) / 100);
//
//    if DMProduto.fdqryRel_Prod_Tabela_PrecoPRDT_ICMS_CST.AsInteger = 10  then
//    begin
//      vTotalItem := DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_PRECO_VENDA.AsCurrency
//                    + ((DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_PRECO_VENDA.AsCurrency * edtPercST.Value) / 100);
//      vST := '.';
//    end;
//
//    //Calculo o valor do item levando em consideração a tabela de preço e desconto
//    if (edtDescVista.Value > 0 ) then
//    begin
//      vDescItem  := TGlobal.GetInstance.Arredondar(((vTotalItem * edtDescVista.Value) / 100), 2);
//
//      vPrVista   := TGlobal.GetInstance.Arredondar(vTotalItem - vDescItem, 2);
//
//      if (DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_QTDE_CAIXA.AsCurrency > 0) then
//        vPrUniVista := TGlobal.GetInstance.Arredondar(vPrVista / DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_QTDE_CAIXA.AsCurrency, 2);
//
//      if (DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_QTDE_CAIXA.AsCurrency > 0) then
//        vPrUniPrazo := TGlobal.GetInstance.Arredondar(vTotalItem / DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_QTDE_CAIXA.AsCurrency, 2);
//    end;
//
//    if (vOrdemRel = 'G') then
//    begin
//      vTotalGrupo := vTotalGrupo + 1;
//      if (vGrupo <> DMProduto.fdqryRel_Prod_Tabela_PrecoPGRU_DESCRICAO.AsString) then
//      begin
//        if (vGrupo = EmptyStr) then
//        begin
//          if (edtDescVista.Value > 0 ) then
//            RDprint.ImpF(vLinha, 01, 'GRUPO: ' + DMProduto.fdqryRel_Prod_Tabela_PrecoPGRU_DESCRICAO.AsString, [comp17]+[negrito])
//          else
//            RDprint.ImpF(vLinha, 01, 'GRUPO: ' + DMProduto.fdqryRel_Prod_Tabela_PrecoPGRU_DESCRICAO.AsString, [negrito]);
//          IncrementaLinha;
//        end
//        else
//        begin
//          RDprint.LinhaH(vLinha, 01, 96, 0, false);
//          IncrementaLinha;
//          if (edtDescVista.Value > 0 ) then
//            RDprint.ImpF(vLinha, 01, 'GRUPO: ' + DMProduto.fdqryRel_Prod_Tabela_PrecoPGRU_DESCRICAO.AsString, [comp17]+[negrito])
//          else
//            RDprint.ImpF(vLinha, 01, 'GRUPO: ' + DMProduto.fdqryRel_Prod_Tabela_PrecoPGRU_DESCRICAO.AsString, [negrito]);
//          IncrementaLinha;
//        end;
//        vGrupo      := DMProduto.fdqryRel_Prod_Tabela_PrecoPGRU_DESCRICAO.AsString;
//      end;
//    end;
//
//    if (edtDescVista.Value > 0 ) then
//    begin
//      RDprint.ImpVal(vLinha, 01, '######0', DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_CODIGO.AsInteger, []); //Código
//      RDprint.ImpF(vLinha, 08, vST, [comp17]);
//
//      if cbbRef.ItemIndex = 0 then
//      begin
//        if (DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_APLICA_DESCONTO.AsString <> 'N' ) then
//          RDprint.ImpF(vLinha, 07, Copy(DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_DESCRICAO.AsString, 1, 90), [comp17]) //Descrição
//        else
//          RDprint.ImpF(vLinha, 07, Copy('*' + DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_DESCRICAO.AsString, 1, 90), [comp17]); //Descrição
//      end
//      else
//      begin
//        if (DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_APLICA_DESCONTO.AsString <> 'N' ) then
//        begin
//          RDprint.ImpF(vLinha, 07, Copy(DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_REFERENCIA.AsString, 1, 10), [comp17]); //referência
//          RDprint.ImpF(vLinha, 11, Copy(DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_DESCRICAO.AsString, 1, 79), [comp17]); //Descrição
//        end
//        else
//        begin
//          RDprint.ImpF(vLinha, 07, Copy(DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_REFERENCIA.AsString, 1, 10), [comp17]); //referência
//          RDprint.ImpF(vLinha, 11, Copy('*' + DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_DESCRICAO.AsString, 1, 79), [comp17]); //Descrição
//        end;
//      end;
//
//      RDprint.ImpVal(vLinha, 60, '##,##0', DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_QTDE_CAIXA.AsCurrency, [comp17]); //Embalagem venda
//      RDprint.ImpVal(vLinha, 66, '###,##0.00', vPrVista, [comp17]); //Preco a vista
//      RDprint.ImpVal(vLinha, 74, '###,##0.00', vPrUniVista, [comp17]); //Unitário a vista
//      RDprint.ImpVal(vLinha, 82, '###,##0.00', vTotalItem, [comp17]); //Preco prazo
//      RDprint.ImpVal(vLinha, 90, '###,##0.00', vPrUniPrazo, [comp17]); //Unitário prazo
//      IncrementaLinha;
//
//      //Promoção por data
//      //Verifico se tem promoção no período
//      if (DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_DT_INI_PROM.AsDateTime <= getDate) and (getDate <= DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_DT_FIM_PROM.AsDateTime) then
//      begin
//        RDprint.ImpF(vLinha, 07, '** PROMOCAO DO DIA: ' + DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_DT_INI_PROM.AsString + ' ATE ' + DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_DT_FIM_PROM.AsString, [comp17]);
//        RDprint.ImpVal(vLinha, 66, '###,##0.00', DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_VALOR_PROM.AsCurrency, [comp17]); //Preco a vista
//
//        if (DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_QTDE_CAIXA.AsCurrency > 0) then
//          RDprint.ImpVal(vLinha, 74, '###,##0.00', TGlobal.GetInstance.Arredondar(DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_VALOR_PROM.AsCurrency / DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_QTDE_CAIXA.AsCurrency, 2), [comp17])
//        else
//          RDprint.ImpVal(vLinha, 74, '###,##0.00', DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_VALOR_PROM.AsCurrency, [comp17]);
//
//        RDprint.ImpVal(vLinha, 82, '###,##0.00', DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_VALOR_PROM.AsCurrency, [comp17]); //Preco prazo
//        if (DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_QTDE_CAIXA.AsCurrency > 0) then
//          RDprint.ImpVal(vLinha, 90, '###,##0.00', TGlobal.GetInstance.Arredondar(DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_VALOR_PROM.AsCurrency / DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_QTDE_CAIXA.AsCurrency, 2), [comp17])
//        else
//          RDprint.ImpVal(vLinha, 90, '###,##0.00', DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_VALOR_PROM.AsCurrency, [comp17]);
//
//        IncrementaLinha;
//      end;
//
//      //Promoção por quantidade
//      UClassProduto.AbrirQueryRelPromocaoQtde(DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_CODIGO.AsInteger);
//      if (DMProduto.fdqryRel_Prod_Promocao_Qtde.RecordCount > 0) then
//      begin
//        DMProduto.fdqryRel_Prod_Promocao_Qtde.First;
//        while not(DMProduto.fdqryRel_Prod_Promocao_Qtde.Eof) do
//        begin
//          RDprint.ImpF(vLinha, 07, '*** PROMOCAO QTDE: DE ' + DMProduto.fdqryRel_Prod_Promocao_QtdePRDM_QTDE_INI.AsString + ' ATE ' + DMProduto.fdqryRel_Prod_Promocao_QtdePRDM_QTDE_FIM.AsString, [comp17]);
//          RDprint.ImpVal(vLinha, 66, '###,##0.00', DMProduto.fdqryRel_Prod_Promocao_QtdePRDM_VALOR_PROM.AsCurrency, [comp17]); //Preco a vista
//
//          if (DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_QTDE_CAIXA.AsCurrency > 0) then
//            RDprint.ImpVal(vLinha, 74, '###,##0.00', TGlobal.GetInstance.Arredondar(DMProduto.fdqryRel_Prod_Promocao_QtdePRDM_VALOR_PROM.AsCurrency / DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_QTDE_CAIXA.AsCurrency, 2), [comp17])
//          else
//            RDprint.ImpVal(vLinha, 74, '###,##0.00', DMProduto.fdqryRel_Prod_Promocao_QtdePRDM_VALOR_PROM.AsCurrency, [comp17]);
//
//          RDprint.ImpVal(vLinha, 82, '###,##0.00', DMProduto.fdqryRel_Prod_Promocao_QtdePRDM_VALOR_PROM.AsCurrency, [comp17]); //Preco prazo
//          if (DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_QTDE_CAIXA.AsCurrency > 0) then
//            RDprint.ImpVal(vLinha, 90, '###,##0.00', TGlobal.GetInstance.Arredondar(DMProduto.fdqryRel_Prod_Promocao_QtdePRDM_VALOR_PROM.AsCurrency / DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_QTDE_CAIXA.AsCurrency, 2), [comp17])
//          else
//            RDprint.ImpVal(vLinha, 90, '###,##0.00', DMProduto.fdqryRel_Prod_Promocao_QtdePRDM_VALOR_PROM.AsCurrency, [comp17]);
//
//          IncrementaLinha;
//          DMProduto.fdqryRel_Prod_Promocao_Qtde.Next;
//        end;
//        DMProduto.fdqryRel_Prod_Promocao_Qtde.Close;
//      end;
//
//    end
//    else
//    begin
//      RDprint.ImpVal(vLinha, 01, '######0', DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_CODIGO.AsInteger, []); //Código
//      RDprint.ImpF(vLinha, 08, vST, [comp17]);
//
//      if (cbbRef.ItemIndex = 1) then
//      begin
//        RDprint.ImpF(vLinha, 09, Copy(DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_REFERENCIA.AsString, 1, 10), []);
//        RDprint.ImpF(vLinha, 20, Copy(DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_DESCRICAO.AsString, 1, 65), []);
//      end
//      else
//        RDprint.ImpF(vLinha, 09, Copy(DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_DESCRICAO.AsString, 1, 76), []);
//
//      RDprint.ImpVal(vLinha, 86, '###,##0.00', vTotalItem, []);
//      IncrementaLinha;
//
//      //Promoção por data
//      //Verifico se tem promoção no período
//      if (DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_DT_INI_PROM.AsDateTime <= getDate) and (getDate <= DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_DT_FIM_PROM.AsDateTime) then
//      begin
//        RDprint.ImpF(vLinha, 09, '** PROMOCAO DO DIA: ' + DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_DT_INI_PROM.AsString + ' ATE ' + DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_DT_FIM_PROM.AsString, []);
//        RDprint.ImpVal(vLinha, 86, '###,##0.00', DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_VALOR_PROM.AsCurrency, []);
//        IncrementaLinha;
//      end;
//
//      //Promoção por quantidade
//      UClassProduto.AbrirQueryRelPromocaoQtde(DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_CODIGO.AsInteger);
//      if (DMProduto.fdqryRel_Prod_Promocao_Qtde.RecordCount > 0) then
//      begin
//        DMProduto.fdqryRel_Prod_Promocao_Qtde.First;
//        while not(DMProduto.fdqryRel_Prod_Promocao_Qtde.Eof) do
//        begin
//          RDprint.ImpF(vLinha, 09, '*** PROMOCAO QTDE: DE ' + DMProduto.fdqryRel_Prod_Promocao_QtdePRDM_QTDE_INI.AsString + ' ATE ' + DMProduto.fdqryRel_Prod_Promocao_QtdePRDM_QTDE_FIM.AsString, []);
//          RDprint.ImpVal(vLinha, 86, '###,##0.00', DMProduto.fdqryRel_Prod_Promocao_QtdePRDM_VALOR_PROM.AsCurrency, []);
//          IncrementaLinha;
//          DMProduto.fdqryRel_Prod_Promocao_Qtde.Next;
//        end;
//        DMProduto.fdqryRel_Prod_Promocao_Qtde.Close;
//      end;
//
//      //Conversão de Unidade
//      vTotalConversao := 0;
//
//      UClassProduto.AbrirQueryRelProdConversao(DMProduto.fdqryRel_Prod_Tabela_PrecoPRD_CODIGO.AsInteger);
//      if (DMProduto.fdqryRel_Prod_Conversao.RecordCount > 0) then
//      begin
//        DMProduto.fdqryRel_Prod_Conversao.First;
//        while not(DMProduto.fdqryRel_Prod_Conversao.Eof) do
//        begin
//          //Calculo o valor do item levando em consideração a tabela de preço
//          if (edtTipoTabela.Text = 'DESCONTO') then
//            vTotalConversao := DMProduto.fdqryRel_Prod_ConversaoPRDU_PRECO_VENDA.AsCurrency
//                               - ((DMProduto.fdqryRel_Prod_ConversaoPRDU_PRECO_VENDA.AsCurrency * edtValor.Value) / 100)
//          else
//            vTotalConversao := DMProduto.fdqryRel_Prod_ConversaoPRDU_PRECO_VENDA.AsCurrency
//                               + ((DMProduto.fdqryRel_Prod_ConversaoPRDU_PRECO_VENDA.AsCurrency * edtValor.Value) / 100);
//
//          RDprint.ImpF(vLinha, 09, '[*]' + DMProduto.fdqryRel_Prod_ConversaoUN_DESCRICAO.AsString + ' COM ' + DMProduto.fdqryRel_Prod_ConversaoPRDU_QUANTIDADE.AsString, []);
//          RDprint.ImpVal(vLinha, 86, '###,##0.00', vTotalConversao, []);
//          IncrementaLinha;
//          DMProduto.fdqryRel_Prod_Conversao.Next;
//        end;
//        DMProduto.fdqryRel_Prod_Conversao.Close;
//      end;
//    end;
//
//    DMProduto.fdqryRel_Prod_Tabela_Preco.Next;
//
//    if (vOrdemRel = 'G') then
//    begin
//      if ((vGrupo <> DMProduto.fdqryRel_Prod_Tabela_PrecoPGRU_DESCRICAO.AsString) or (DMProduto.fdqryRel_Prod_Tabela_Preco.Eof)) then
//      begin
//        RDprint.LinhaH(vLinha, 01, 96, 0, false);
//        IncrementaLinha;
//        if (edtDescVista.Value > 0 ) then
//        begin
//          RDprint.ImpF(vLinha, 01, 'Total Grupo(s) -> ', [comp17]);
//          RDprint.ImpVal(vLinha, 22, '###,##0', vTotalGrupo, [comp17]);
//        end
//        else
//        begin
//          RDprint.ImpF(vLinha, 01, 'Total Grupo(s) -> ', []);
//          RDprint.ImpVal(vLinha, 22, '###,##0', vTotalGrupo, []);
//        end;
//        IncrementaLinha;
//        vTotalGrupo := 0;
//      end;
//    end;
//  end;
//
//  RDprint.LinhaH(vLinha, 01, 96, 0, false);
//  IncrementaLinha;
//  if (edtDescVista.Value > 0 ) then
//  begin
//    RDprint.ImpF(vLinha, 01, 'Total Registro(s) -> ', [comp17]);
//    RDprint.ImpVal(vLinha, 22, '###,##0', DMProduto.fdqryRel_Prod_Tabela_Preco.RecordCount, [comp17]);
//  end
//  else
//  begin
//    RDprint.ImpF(vLinha, 01, 'Total Registro(s) -> ', []);
//    RDprint.ImpVal(vLinha, 22, '###,##0', DMProduto.fdqryRel_Prod_Tabela_Preco.RecordCount, []);
//  end;
//  IncrementaLinha;
//  RDprint.Fechar;
end;

procedure TfrmRelTabelaPreco.PreencherFiltros;
begin
  vStatus          := EmptyStr;
  vGrupo           := EmptyStr;
  vSubGrupo        := EmptyStr;
  vMarca           := EmptyStr;
  vTipoProduto     := EmptyStr;
  vTabelaPreco     := EmptyStr;
  vExibeEstoque    := EmptyStr;
  vOrdemRel        := EmptyStr;
  vMinimo          := EmptyStr;
  vPosicao         := EmptyStr;

  vTabelaPreco := edtCodigoTabela.Text;

  if (edtCodigoGrupo.Text <> EmptyStr) then
    vGrupo   := edtCodigoGrupo.Text
  else
    vGrupo   := EmptyStr;

  if (edtCodigoSubGrupo.Text <> EmptyStr) then
    vSubGrupo   := edtCodigoSubGrupo.Text
  else
    vSubGrupo   := EmptyStr;

  if (edtCodigoMarca.Text <> EmptyStr) then
    vMarca   := edtCodigoMarca.Text
  else
    vMarca   := EmptyStr;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'I';
  end;

  case cbbTipoProduto.ItemIndex of
    0 : vTipoProduto := EmptyStr;
    1 : vTipoProduto := 'N';
    2 : vTipoProduto := 'G';
    3 : vTipoProduto := 'V';
    4 : vTipoProduto := 'M';
    5 : vTipoProduto := 'U';
  end;

  case cbbExibeEstoque.ItemIndex of
    0 : vExibeEstoque := 'L';
    1 : vExibeEstoque := 'D';
  end;

  case cbbOrdemRel.ItemIndex of
    0 : vOrdemRel := 'A';
    1 : vOrdemRel := 'G';
  end;

  case cbbMinimo.ItemIndex of
    0 : vMinimo := 'N';
    1 : vMinimo := 'S';
  end;

  case cbbPosicao.ItemIndex of
    0 : vPosicao := EmptyStr;
    1 : vPosicao := 'P';
    2 : vPosicao := 'Z';
    3 : vPosicao := 'N';
  end;
end;

procedure TfrmRelTabelaPreco.RDprintNewPage(Sender: TObject; Pagina: Integer);
var
  vTitulo: string;
begin
  inherited;
{
         10        20        30        40        50        60        70        80        90    96
123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456
                               RAZAO SOCIAL DA EMPRESA
 LISTAGEM TABELA DE PRECO
 TABELA DE PRECO A VISTA                                    EMISSAO: 01/01/9999         PAG: 999
------------------------------------------------------------------------------------------------
 CODIGO   REFERENCIA  DESCRICAO DO PRODUTO                                           PREÇO VENDA
------------------------------------------------------------------------------------------------
 XXXXXX   XXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   XXXXXXXXXXX
------------------------------------------------------------------------------------------------
Total Registros -> XXXXXX
}
  vTitulo := 'LISTAGEM TABELA DE PRECO';

//  RDprint.ImpF(02, 02, TGlobal.GetInstance.EmpRazao_social, [negrito]);
//  RDprint.ImpF(03, 02, vTitulo, [negrito]);
//  RDprint.ImpF(04, 02, Copy(edtDescricaoTabela.text,1,58), [negrito]);
//
//  RDprint.ImpF(04, 60, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), []);
//  RDprint.ImpF(04, 88, 'PAG: ' + FormatFloat('0000', Pagina), []);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//
//  if cbbRef.ItemIndex = 0 then
//  begin
//    if (edtDescVista.Value > 0 ) then
//      //RDprint.ImpF(06, 01, ' CODIGO  DESCRICAO DO PRODUTO                                                EMB/F    EMB.   PR. VISTA  UNI. VISTA  PR. VENDA  UNI. PRAZO', [comp17]+[negrito])
//      RDprint.ImpF(06, 01, ' CODIGO  DESCRICAO DO PRODUTO                                                         EMB.   PR. VISTA  UNI. VISTA  PR. VENDA  UNI. PRAZO', [comp17]+[negrito])
//    else
//      RDprint.ImpF(06, 01, ' CODIGO DESCRICAO DO PRODUTO                                                        PREÇO VENDA ', [negrito]);
//  end
//  else
//  begin
//    if (edtDescVista.Value > 0 ) then
//      //RDprint.ImpF(06, 01, ' CODIGO  DESCRICAO DO PRODUTO                                                EMB/F    EMB.   PR. VISTA  UNI. VISTA  PR. VENDA  UNI. PRAZO', [comp17]+[negrito])
//      RDprint.ImpF(06, 01, ' CODIGO  REFERENCIA  DESCRICAO DO PRODUTO                                             EMB.   PR. VISTA  UNI. VISTA  PR. VENDA  UNI. PRAZO', [comp17]+[negrito])
//    else
//      RDprint.ImpF(06, 01, ' CODIGO REFERENCIA DESCRICAO DO PRODUTO                                             PREÇO VENDA ', [negrito]);
//  end;
//
//  RDprint.LinhaH(07, 01, 96, 0, false);
//  vLinha := 8;
end;

procedure TfrmRelTabelaPreco.SalvarConfiguracao;
var
  vArquivo, vcaminhoPasta: string;
  ini : TIniFile;
begin
  vArquivo := ExtractFilePath(Application.ExeName) + 'ConfRelTabelaPreco.ini';
  try
    Ini := TIniFile.Create(vArquivo);
    Ini.WriteString('CONF', 'IMPRESSAO', edtCaminho.Text);
  finally
    Ini.Free;
  end;
end;

end.
