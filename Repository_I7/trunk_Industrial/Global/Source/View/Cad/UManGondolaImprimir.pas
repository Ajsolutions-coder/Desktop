unit UManGondolaImprimir;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxGroupBox, cxRadioGroup, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  JvExStdCtrls, JvCombobox, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, frxClass, frxExportPDF, frxDBSet;

type
  TFrmManGondolaImprimir = class(TFrmManPadrao)
    grpEstoque: TGroupBox;
    cxrdgrpOpcoesImpressao: TcxRadioGroup;
    tsConfGondola: TTabSheet;
    Panel1: TPanel;
    grpGondola: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    cbbModelo: TComboBox;
    cbbPorta: TComboBox;
    chkMemoria: TCheckBox;
    cbbDPI: TComboBox;
    edtTemperatura: TEdit;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    edtAvanco: TEdit;
    cbbTipoEtq: TJvComboBox;
    Label5: TLabel;
    Label3: TLabel;
    edtEtiquetasBranco: TEdit;
    btnEtqSimples: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxrdgrpOpcoesImpressaoPropertiesChange(Sender: TObject);
    procedure btnEtqSimplesClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxrdgrpOpcoesImpressaoClick(Sender: TObject);
    procedure cxrdgrpOpcoesImpressaoExit(Sender: TObject);
  private
    { Private declarations }
    procedure GravarConfGondola();
    procedure LerConfGondola();
    procedure GerarRelatorioA4();
    procedure GerarRelatorioA4CodigoDescricao();
    procedure GerarA4_7Colunas();
    procedure GerarA4_3Colunas_Logo();
    procedure A4_Cod_Empresa_Barras_Preço();
    procedure GerarA4_2Colunas_Etiqueta_Preco();
    procedure GerarA4_2Colunas_Etiqueta_Referencia();
    procedure AjustarControlesTela();
    procedure PreencherTipoGondola();
    function MontaListaIngredientes(pProduto: Integer): string;
  public
    { Public declarations }
  end;

var
  FrmManGondolaImprimir: TFrmManGondolaImprimir;

implementation

{$R *.dfm}

uses UClassGondola, UDMGondola, UClassGlobal;

procedure TFrmManGondolaImprimir.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManGondolaImprimir.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Gravar informções de Gondola
    GravarConfGondola();
    DMGondola.fdqryLISTA_GONDOLA.Refresh;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGondolaImprimir.btnEtqSimplesClick(Sender: TObject);
var
  vEtiqueta : string;
begin
  inherited;
  vEtiqueta := EmptyStr;
  try
//    if (cxrdgrpOpcoesImpressao.ItemIndex = 0) then
//    begin
//      GravarConfGondola();
//      case (cbbTipoEtq.ItemIndex) of
//        0 : UClassGondola.ImprimirGondolaSimples(UClassGondola.RetornarConfGondola());
//        1 : UClassGondola.ImprimirGondolaSimples76x30(UClassGondola.RetornarConfGondola());
//        2 : UClassGondola.ImprimirGondolaSimples90x50(UClassGondola.RetornarConfGondola());
//        3 : UClassGondola.ImprimirGondolaSimples105x29(UClassGondola.RetornarConfGondola());
//        4 : UClassGondola.ImprimirGondola3Colunas(UClassGondola.RetornarConfGondola());
//        5 : UClassGondola.ImprimirEtiquetaBalanca(UClassGondola.RetornarConfGondola());
//        6 : UClassGondola.SemiJoiasColunaUnica(UClassGondola.RetornarConfGondola());
//        7 : UClassGondola.SemiJoiasColunaDupla(UClassGondola.RetornarConfGondola());
//        8 : UClassGondola.SemiJoiasColunaTripla(UClassGondola.RetornarConfGondola());
//        9 : UClassGondola.SemiJoias_1Col_5Prazo(UClassGondola.RetornarConfGondola());
//        10: UClassGondola.SemiJoias_3Col_5Prazo(UClassGondola.RetornarConfGondola());
//        11: UClassGondola.ImprimirGondolaSimples110x30PrecoKg(UClassGondola.RetornarConfGondola());
//      end;
//    end
//    else
    if (cxrdgrpOpcoesImpressao.ItemIndex = 0) then
    begin
      case (cbbTipoEtq.ItemIndex) of
        0: GerarRelatorioA4;
        1: GerarA4_7Colunas;
        2: GerarA4_3Colunas_Logo;
        3: GerarA4_2Colunas_Etiqueta_Preco;
        4: GerarA4_2Colunas_Etiqueta_Referencia;
        5: GerarRelatorioA4CodigoDescricao;
        6: A4_Cod_Empresa_Barras_Preço;
        7: UClassGondola.ImprimirGondola_Preco_Promocao('A4');
      end;
    end
    else
    if (cxrdgrpOpcoesImpressao.ItemIndex = 1) then
    begin
      if (cbbTipoEtq.ItemIndex = 0) then
        UClassGondola.ImprimirGondolaZebra('0')
      else
      if (cbbTipoEtq.ItemIndex = 1) then
        UClassGondola.ImprimirGondolaZebra('1')
      else
      if (cbbTipoEtq.ItemIndex = 2) then
        UClassGondola.ImprimirGondolaZebra3Colunas()
      else
      if (cbbTipoEtq.ItemIndex = 3) then
        UClassGondola.ImprimirGondolaZebra3ColunasPreco()
      else
      if (cbbTipoEtq.ItemIndex = 4) then
        UClassGondola.ImprimirGondolaZebra3ColunasPreco35x24()
      else
      if (cbbTipoEtq.ItemIndex = 5) then
        UClassGondola.ImprimirGondolaZebraMod2()
      else
      if (cbbTipoEtq.ItemIndex = 6) then
        UClassGondola.ImprimirEtiqDescriBarrasMaior()
      else
      if (cbbTipoEtq.ItemIndex = 7) then
        UClassGondola.ImprimirEtiqDescriBarrasMenor()
      else
      if (cbbTipoEtq.ItemIndex = 8) then
        UClassGondola.ImprimirGondola_2colunas_30x50()
      else
      if (cbbTipoEtq.ItemIndex = 9) then
        UClassGondola.ImprimirGondola_Preco_Promocao()
      else
      if (cbbTipoEtq.ItemIndex = 10) then
        UClassGondola.SemiJoias_3Col_5Prazo(UClassGondola.RetornarConfGondola(), False)
      else
      if (cbbTipoEtq.ItemIndex = 11) then
        UClassGondola.ImprimirGondolaZebra110X30PrecoKg('0')
      else
      if (cbbTipoEtq.ItemIndex = 12) then
        UClassGondola.ImprimirGondola60x100('0')
      else
      if (cbbTipoEtq.ItemIndex = 13) then
        UClassGondola.ImprimirGondola38x25;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGondolaImprimir.cxrdgrpOpcoesImpressaoClick(Sender: TObject);
begin
  inherited;
  PreencherTipoGondola;
end;

procedure TFrmManGondolaImprimir.cxrdgrpOpcoesImpressaoExit(Sender: TObject);
begin
  inherited;
  PreencherTipoGondola;
end;

procedure TFrmManGondolaImprimir.cxrdgrpOpcoesImpressaoPropertiesChange(Sender: TObject);
begin
  inherited;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  AjustarControlesTela;
end;

procedure TFrmManGondolaImprimir.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_F7) and (btnEtqSimples.Enabled) then
    btnEtqSimples.Click;
end;

procedure TFrmManGondolaImprimir.FormShow(Sender: TObject);
begin
  inherited;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  AjustarControlesTela;
  // Ler Configurações
  LerConfGondola;
end;

procedure TFrmManGondolaImprimir.GerarA4_2Colunas_Etiqueta_Preco;
var
  i, x : Integer;
begin
  try
    UclassGondola.AbrirQueryEtiquetaGondola;

    DMGondola.fdmmtGONDOLA_ZEBRA.Close;
    DMGondola.fdmmtGONDOLA_ZEBRA.Open;
    DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

    DMGondola.fdqryEtiqueta_Gondola.First;
    while not DMGondola.fdqryEtiqueta_Gondola.Eof do
    begin
      for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
      begin
        DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_CODIGO.AsInteger       := DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString     := DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString    := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_UN_VENDA.AsString      := DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRA.Post;
      end;
      DMGondola.fdqryEtiqueta_Gondola.Next;
    end;

    DMGondola.frxdbdtstGONDOLA.DataSet := DMGondola.fdmmtGONDOLA_ZEBRA;
    DMGondola.frxGONDOLA_A4_2COL_ETQ_PRECO.PrepareReport;
    DMGondola.frxGONDOLA_A4_2COL_ETQ_PRECO.ShowReport();

    UclassGondola.FecharQueryEtiquetaGondola;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManGondolaImprimir.GerarA4_2Colunas_Etiqueta_Referencia;
var
  i, x : Integer;
begin
  try
    UclassGondola.AbrirQueryEtiquetaGondola;

    DMGondola.fdmmtGONDOLA_ZEBRA.Close;
    DMGondola.fdmmtGONDOLA_ZEBRA.Open;
    DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

    DMGondola.fdqryEtiqueta_Gondola.First;
    while not DMGondola.fdqryEtiqueta_Gondola.Eof do
    begin
      for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
      begin
        DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_CODIGO.AsInteger       := DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString     := DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString    := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_UN_VENDA.AsString      := DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_REFERENCIA.AsString    := DMGondola.fdqryEtiqueta_GondolaPRD_REFERENCIA.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRA.Post;
      end;
      DMGondola.fdqryEtiqueta_Gondola.Next;
    end;

    DMGondola.frxdbdtstGONDOLA.DataSet := DMGondola.fdmmtGONDOLA_ZEBRA;
    DMGondola.frxGONDOLA_A4_2COL_ETQ_PRECO.PrepareReport;
    DMGondola.frxGONDOLA_A4_2COL_ETQ_PRECO.ShowReport();

    UclassGondola.FecharQueryEtiquetaGondola;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManGondolaImprimir.GerarA4_3Colunas_Logo;
var
  i, x : Integer;
begin
  try
    UclassGondola.AbrirQueryEtiquetaGondola;
    UclassGondola.AbrirQueryDadosEmpresa;

    DMGondola.fdmmtGONDOLA_ZEBRA.Close;
    DMGondola.fdmmtGONDOLA_ZEBRA.Open;
    DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

    DMGondola.fdqryEtiqueta_Gondola.First;
    while not DMGondola.fdqryEtiqueta_Gondola.Eof do
    begin
      for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
      begin
        DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_CODIGO.AsInteger       := DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString     := DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString    := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_UN_VENDA.AsString      := DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRA.Post;
      end;
      DMGondola.fdqryEtiqueta_Gondola.Next;
    end;

    DMGondola.frxdbdtstGONDOLA.DataSet := DMGondola.fdmmtGONDOLA_ZEBRA;
    DMGondola.frxGONDOLA_A4_3COL_LOGO.PrepareReport;
    DMGondola.frxGONDOLA_A4_3COL_LOGO.ShowReport();

    UclassGondola.FecharQueryEtiquetaGondola;

  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManGondolaImprimir.A4_Cod_Empresa_Barras_Preço;
var
  i, x : Integer;
begin
  try
    UclassGondola.AbrirQueryEtiquetaGondola;
    UclassGondola.AbrirQueryDadosEmpresa;

    DMGondola.fdmmtGONDOLA_ZEBRA.Close;
    DMGondola.fdmmtGONDOLA_ZEBRA.Open;
    DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

    DMGondola.fdqryEtiqueta_Gondola.First;
    while not DMGondola.fdqryEtiqueta_Gondola.Eof do
    begin
      for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
      begin
        DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_CODIGO.AsInteger       := DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString     := DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString    := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_UN_VENDA.AsString      := DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRA.Post;
      end;
      DMGondola.fdqryEtiqueta_Gondola.Next;
    end;

    DMGondola.frxdbdtstGONDOLA.DataSet := DMGondola.fdmmtGONDOLA_ZEBRA;


    DMGondola.frxA4_Cod_Empresa_Barras_Preço.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    //DMGondola.frxA4_Cod_Empresa_Barras_Preço.variables['vPrecoVenda']  := QuotedStr(FormatFloat('##,##0.00', DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsCurrency));

    DMGondola.frxA4_Cod_Empresa_Barras_Preço.PrepareReport;
    DMGondola.frxA4_Cod_Empresa_Barras_Preço.ShowReport();

    UclassGondola.FecharQueryEtiquetaGondola;

  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManGondolaImprimir.GerarA4_7Colunas;
var
  i, x : Integer;
begin
  try
    UclassGondola.AbrirQueryEtiquetaGondola;

    DMGondola.fdmmtGONDOLA_ZEBRA.Close;
    DMGondola.fdmmtGONDOLA_ZEBRA.Open;
    DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

    DMGondola.fdqryEtiqueta_Gondola.First;
    while not DMGondola.fdqryEtiqueta_Gondola.Eof do
    begin
      for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
      begin
        DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_CODIGO.AsInteger       := DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString     := DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString    := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_UN_VENDA.AsString      := DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRA.Post;
      end;
      DMGondola.fdqryEtiqueta_Gondola.Next;
    end;

    DMGondola.frxdbdtstGONDOLA.DataSet := DMGondola.fdmmtGONDOLA_ZEBRA;

    DMGondola.frxGONDOLA_A4_7COL.PrepareReport;
    DMGondola.frxGONDOLA_A4_7COL.ShowReport();

    UclassGondola.FecharQueryEtiquetaGondola;

  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManGondolaImprimir.GerarRelatorioA4;
var
  i, x : Integer;
begin
  try
    UclassGondola.AbrirQueryEtiquetaGondola;

    DMGondola.fdmmtGONDOLA_ZEBRA.Close;
    DMGondola.fdmmtGONDOLA_ZEBRA.Open;
    DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

    DMGondola.fdqryEtiqueta_Gondola.First;
    while not DMGondola.fdqryEtiqueta_Gondola.Eof do
    begin
      for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
      begin
        DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_CODIGO.AsInteger       := DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString     := DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString    := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_UN_VENDA.AsString      := DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRA.Post;
      end;
      DMGondola.fdqryEtiqueta_Gondola.Next;
    end;

    DMGondola.frxdbdtstGONDOLA.DataSet := DMGondola.fdmmtGONDOLA_ZEBRA;

    DMGondola.frxrprtGONDOLA_A4.PrepareReport;
    DMGondola.frxrprtGONDOLA_A4.ShowReport();

    UclassGondola.FecharQueryEtiquetaGondola;

  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManGondolaImprimir.GerarRelatorioA4CodigoDescricao;
var
  i, x : Integer;
begin
  try
    UclassGondola.AbrirQueryEtiquetaGondola;

    DMGondola.fdmmtGONDOLA_ZEBRA.Close;
    DMGondola.fdmmtGONDOLA_ZEBRA.Open;
    DMGondola.fdmmtGONDOLA_ZEBRA.EmptyDataSet;

    DMGondola.fdqryEtiqueta_Gondola.First;
    while not DMGondola.fdqryEtiqueta_Gondola.Eof do
    begin
      for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
      begin
        DMGondola.fdmmtGONDOLA_ZEBRA.Insert;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_CODIGO.AsInteger       := DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_DESCRICAO.AsString     := DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS.AsString    := DMGondola.fdqryEtiqueta_GondolaPRD_REFERENCIA.AsString;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency;
          DMGondola.fdmmtGONDOLA_ZEBRAPRD_UN_VENDA.AsString      := DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString;
        DMGondola.fdmmtGONDOLA_ZEBRA.Post;
      end;
      DMGondola.fdqryEtiqueta_Gondola.Next;
    end;

    DMGondola.frxdbdtstGONDOLA.DataSet := DMGondola.fdmmtGONDOLA_ZEBRA;

    DMGondola.frxrprtGONDOLA_A4_Mod1.PrepareReport;
    DMGondola.frxrprtGONDOLA_A4_Mod1.ShowReport();

    UclassGondola.FecharQueryEtiquetaGondola;

  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManGondolaImprimir.GravarConfGondola;
var
  vGondola: TGondolaConf;
begin
  vGondola.Modelo        := cbbModelo.ItemIndex;
  vGondola.Porta         := cbbPorta.Text;
  vGondola.LimparMemoria := chkMemoria.Checked;
  vGondola.DPI           := cbbDPI.ItemIndex;
  vGondola.Temperatura   := StrToIntDef(edtTemperatura.Text, 0);
  vGondola.Avanco        := StrToIntDef(edtAvanco.Text, 0);
  vGondola.TipoImpressao := cxrdgrpOpcoesImpressao.ItemIndex;
  vGondola.TipoEtiqueta  := cbbTipoEtq.ItemIndex;
//  vGondola.Copias        := StrToIntDef(edtCopias.Text, 0);
  UClassGondola.ConfigurarGondola(vGondola);
end;

procedure TFrmManGondolaImprimir.AjustarControlesTela();
var
  vIndice : Boolean;
  vImpressora : string;
begin
  if (cxrdgrpOpcoesImpressao.ItemIndex <> 3) then
  begin
    vIndice := True;
    vImpressora := 'G';
  end
  else
  begin
    vIndice := False;
    vImpressora := 'Z';
  end;

//  edtCopias.Enabled  := vIndice;
  edtAvanco.Enabled  := vIndice;

  if (vImpressora = 'Z') then
  begin
    btnEtqSimples.Enabled := True;
    cbbTipoEtq.Enabled  := True;
  end
  else
  begin
    btnEtqSimples.Enabled := vIndice;
    cbbTipoEtq.Enabled  := vIndice;
  end;

  grpGondola.Enabled := vIndice;
end;

procedure TFrmManGondolaImprimir.LerConfGondola;
var
  vGondola: TGondolaConf;
begin
  vGondola := UClassGondola.RetornarConfGondola();
  cbbModelo.ItemIndex  := vGondola.Modelo;
  cbbPorta.Text        := vGondola.Porta;
  chkMemoria.Checked   := vGondola.LimparMemoria;
  cbbDPI.ItemIndex     := vGondola.DPI;
  edtTemperatura.Text  := IntToStr(vGondola.Temperatura);
  edtAvanco.Text       := IntToStr(vGondola.Avanco);
  cxrdgrpOpcoesImpressao.ItemIndex := vGondola.TipoImpressao;
  PreencherTipoGondola;
  cbbTipoEtq.ItemIndex := vGondola.TipoEtiqueta;
end;

function TFrmManGondolaImprimir.MontaListaIngredientes(
  pProduto: Integer): string;
var
  vMonta: string;
  i: Integer;
begin
  vMonta := EmptyStr;
  i := 0;

  UclassGondola.AbrirQueryComposicaoProduto(pProduto);

  if (DMGondola.fdqryPRODUTO_COMPOSICAO.RecordCount > 0) then
  begin
    DMGondola.fdqryPRODUTO_COMPOSICAO.First;
    while not DMGondola.fdqryPRODUTO_COMPOSICAO.Eof do
    begin
      i := i +1;
      vMonta := vMonta + DMGondola.fdqryPRODUTO_COMPOSICAOPRD_DESCRICAO.AsString;

      if (DMGondola.fdqryPRODUTO_COMPOSICAO.RecordCount > i) then
        vMonta := vMonta + ', ';

      DMGondola.fdqryPRODUTO_COMPOSICAO.Next;
    end;
  end;

  Result := vMonta;
  DMGondola.fdqryPRODUTO_COMPOSICAO.Close;
end;

procedure TFrmManGondolaImprimir.PreencherTipoGondola;
begin
  cbbTipoEtq.Items.Clear;
//    if (cxrdgrpOpcoesImpressao.ItemIndex = 0) then
//    begin
//      cbbTipoEtq.Items.Add('SIMPLES');                                      //0
//      cbbTipoEtq.Items.Add('SIMPLES 76X30');                                //1
//      cbbTipoEtq.Items.Add('SIMPLES 90X50');                                //2
//      cbbTipoEtq.Items.Add('SIMPLES 105X29 PROMOÇÃO QTDE');                 //3
//      cbbTipoEtq.Items.Add('3 COLUNAS');                                    //4
//      cbbTipoEtq.Items.Add('BALANÇA');                                      //5
//      cbbTipoEtq.Items.Add('SEMIJOIAS COLUNA UNICA');                       //6
//      cbbTipoEtq.Items.Add('SEMIJOIAS COLUNA DUPLA');                       //7
//      cbbTipoEtq.Items.Add('SEMIJOIAS COLUNA TRIPLA');                      //8
//      cbbTipoEtq.Items.Add('SEMIJOIAS 01 COLUNA COM PRAZOS 5x');            //9
//      cbbTipoEtq.Items.Add('SEMIJOIAS 03 COLUNAS COM PRAZOS 5x');           //10
//      cbbTipoEtq.Items.Add('SIMPLES 110X30 PRECO KG');                      //11
//    end
//    else
    if (cxrdgrpOpcoesImpressao.ItemIndex = 0) then
    begin
      cbbTipoEtq.Items.Add('NORMAL');
      cbbTipoEtq.Items.Add('27x15 - 7 COLUNAS');
      cbbTipoEtq.Items.Add('67x25 - 3 COLUNAS COM LOGO');
      cbbTipoEtq.Items.Add('80x12 - 2 COLUNAS ETIQUETA COM PREÇO');
      cbbTipoEtq.Items.Add('80x12 - 2 COLUNAS ETIQUETA COM REFERÊNCIA');
      cbbTipoEtq.Items.Add('CÓDIGO E DESCRIÇÃO');
      cbbTipoEtq.Items.Add('63x46 - 3 COL COD EMP BARRAS PREÇO');
      cbbTipoEtq.Items.Add('PREÇO NORMAL E PREÇO PROMOÇÃO');
    end
    else
    if (cxrdgrpOpcoesImpressao.ItemIndex = 1) then
    begin
      cbbTipoEtq.Items.Add('SIMPLES 76X30');
      cbbTipoEtq.Items.Add('SIMPLES 90X50');
      cbbTipoEtq.Items.Add('3 COLUNAS');
      cbbTipoEtq.Items.Add('3 COL C/PREÇO MOD 1');
      cbbTipoEtq.Items.Add('3 COL C/PREÇO MOD 2');
      cbbTipoEtq.Items.Add('DESCRIÇÃO E VALOR 110X30');
      cbbTipoEtq.Items.Add('DESCRIÇÃO E BARRAS > (RN)');
      cbbTipoEtq.Items.Add('DESCRIÇÃO E BARRAS < (RN)');
      cbbTipoEtq.Items.Add('LOJA/DESCRIÇÃO/PRODUTO/BARRAS/PRECO');
      cbbTipoEtq.Items.Add('PREÇO NORMAL E PREÇO PROMOÇÃO');
      cbbTipoEtq.Items.Add('SEMIJOIAS 03 COLUNAS COM PRAZOS 5x REF');
      cbbTipoEtq.Items.Add('SIMPLES 110X30 PRECO KG');
      cbbTipoEtq.Items.Add('SIMPLES 60X100');
      cbbTipoEtq.Items.Add('2 COL 35X28');
    end;
  cbbTipoEtq.Update;
  cbbTipoEtq.ItemIndex := 0;
  cbbTipoEtq.Refresh;
end;

end.
