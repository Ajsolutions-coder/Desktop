unit UManGondolaNutImprimir;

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
  TFrmManGondolaNutImprimir = class(TFrmManPadrao)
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
    btnEtqSimples: TBitBtn;
    grpEstoque: TGroupBox;
    cxrdgrpOpcoesImpressao: TcxRadioGroup;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxrdgrpOpcoesImpressaoPropertiesChange(Sender: TObject);
    procedure btnEtqSimplesClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure GravarConfGondola();
    procedure LerConfGondola();
    procedure GerarA4_2Colunas_Etiqueta_Ingredientes();
    procedure AjustarControlesTela();
    function MontaListaIngredientes(pProduto: Integer): string;
  public
    { Public declarations }
  end;

var
  FrmManGondolaNutImprimir: TFrmManGondolaNutImprimir;

implementation

{$R *.dfm}

uses UClassGondola, UDMGondola, UClassGlobal;

procedure TFrmManGondolaNutImprimir.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManGondolaNutImprimir.btnConfirmarClick(Sender: TObject);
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

procedure TFrmManGondolaNutImprimir.btnEtqSimplesClick(Sender: TObject);
var
  vEtiqueta : string;
begin
  inherited;
  vEtiqueta := EmptyStr;
  try
    GerarA4_2Colunas_Etiqueta_Ingredientes;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGondolaNutImprimir.cxrdgrpOpcoesImpressaoPropertiesChange(Sender: TObject);
begin
  inherited;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  AjustarControlesTela;
end;

procedure TFrmManGondolaNutImprimir.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_F7) and (btnEtqSimples.Enabled) then
    btnEtqSimples.Click;
end;

procedure TFrmManGondolaNutImprimir.FormShow(Sender: TObject);
begin
  inherited;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  AjustarControlesTela;
  // Ler Configurações
  LerConfGondola;
end;

procedure TFrmManGondolaNutImprimir.GerarA4_2Colunas_Etiqueta_Ingredientes;
var
  i, x : Integer;
  vIngredientes: string;
begin
  try
    UclassGondola.AbrirQueryEtiquetaGondola;

    DMGondola.fdmmtTAB_NUTRICIONAL.Close;
    DMGondola.fdmmtTAB_NUTRICIONAL.Open;
    DMGondola.fdmmtTAB_NUTRICIONAL.EmptyDataSet;

    DMGondola.fdqryEtiqueta_Gondola.First;
    while not DMGondola.fdqryEtiqueta_Gondola.Eof do
    begin
      for i := 1 to DMGondola.fdqryEtiqueta_GondolaGDL_QUANTIDADE.Value do
      begin
        vIngredientes := MontaListaIngredientes(DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger);

        DMGondola.fdmmtTAB_NUTRICIONAL.Insert;
          DMGondola.fdqryTAB_NUTRICIONALPRD_CODIGO.AsInteger             := DMGondola.fdqryEtiqueta_GondolaGDL_PRODUTO.AsInteger;
          DMGondola.fdqryTAB_NUTRICIONALPRD_DESCRICAO.AsString           := DMGondola.fdqryEtiqueta_GondolaGDL_DESCRICAO.AsString;
          DMGondola.fdqryTAB_NUTRICIONALPRD_INGREDIENTES.AsString        := vIngredientes;
          DMGondola.fdqryTAB_NUTRICIONALPRD_COD_BARRAS.AsString          := DMGondola.fdqryEtiqueta_GondolaPRD_COD_BARRAS.AsString;
          DMGondola.fdqryTAB_NUTRICIONALPRD_PRECO_VENDA.AsCurrency       := DMGondola.fdqryEtiqueta_GondolaPRD_PRECO_VENDA.AsCurrency;
          DMGondola.fdqryTAB_NUTRICIONALPRD_UN_VENDA.AsString            := DMGondola.fdqryEtiqueta_GondolaPRD_UN_VENDA.AsString;
          DMGondola.fdqryTAB_NUTRICIONALPRD_REFERENCIA.AsString          := DMGondola.fdqryEtiqueta_GondolaPRD_REFERENCIA.AsString;
          DMGondola.fdqryTAB_NUTRICIONALPRD_GELADEIRA.AsInteger          := DMGondola.fdqryEtiqueta_GondolaPRD_GELADEIRA.AsInteger;
          DMGondola.fdqryTAB_NUTRICIONALPRD_CONGELADOR.AsInteger         := DMGondola.fdqryEtiqueta_GondolaPRD_CONGELADOR.AsInteger;
          DMGondola.fdqryTAB_NUTRICIONALPRD_PORCAO.AsInteger             := DMGondola.fdqryEtiqueta_GondolaPRDN_PORCAO_QTDE.AsInteger;
          DMGondola.fdqryTAB_NUTRICIONALPRD_UN_PORCAO.AsString           := DMGondola.fdqryEtiqueta_GondolaPRDN_PORCAO_UN.AsString;
          DMGondola.fdqryTAB_NUTRICIONALPRDN_VLR_ENERGETICO.AsCurrency   := DMGondola.fdqryEtiqueta_GondolaPRDN_VALOR_ENERGETICO.AsCurrency;
          DMGondola.fdqryTAB_NUTRICIONALPRDN_CARBOIDRATO.AsCurrency      := DMGondola.fdqryEtiqueta_GondolaPRDN_CARBOIDRATO.AsCurrency;
          DMGondola.fdqryTAB_NUTRICIONALPRDN_PROTEINA.AsCurrency         := DMGondola.fdqryEtiqueta_GondolaPRDN_PROTEINA.AsCurrency;
          DMGondola.fdqryTAB_NUTRICIONALPRDN_GORDURA_TOTAL.AsCurrency    := DMGondola.fdqryEtiqueta_GondolaPRDN_GORDURA_TOTAL.AsCurrency;
          DMGondola.fdqryTAB_NUTRICIONALPRDN_GORDURA_TRANS.AsCurrency    := DMGondola.fdqryEtiqueta_GondolaPRDN_GORDURA_TRANS.AsCurrency;
          DMGondola.fdqryTAB_NUTRICIONALPRDN_GORDURA_SATURADA.AsCurrency := DMGondola.fdqryEtiqueta_GondolaPRDN_GORDURA_SATURADA.AsCurrency;
          DMGondola.fdqryTAB_NUTRICIONALPRDN_FIBRA.AsCurrency            := DMGondola.fdqryEtiqueta_GondolaPRDN_FIBRA.AsCurrency;
          DMGondola.fdqryTAB_NUTRICIONALPRDN_SODIO.AsCurrency            := DMGondola.fdqryEtiqueta_GondolaPRDN_SODIO.AsCurrency;
        DMGondola.fdmmtTAB_NUTRICIONAL.Post;
      end;
      DMGondola.fdqryEtiqueta_Gondola.Next;
    end;

    if cxrdgrpOpcoesImpressao.ItemIndex = 0 then
    begin
      DMGondola.frxETIQUETA_INGREDIENTE.PrepareReport;
      DMGondola.frxETIQUETA_INGREDIENTE.ShowReport();
    end
    else
    begin
      DMGondola.frxTABELA_NUTRICIONAL.PrepareReport;
      DMGondola.frxTABELA_NUTRICIONAL.ShowReport();
    end;

    UclassGondola.FecharQueryEtiquetaGondola;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManGondolaNutImprimir.GravarConfGondola;
var
  vGondola: TGondolaConf;
begin
  vGondola.Modelo        := cbbModelo.ItemIndex;
  vGondola.Porta         := cbbPorta.Text;
  vGondola.LimparMemoria := chkMemoria.Checked;
  vGondola.DPI           := cbbDPI.ItemIndex;
  vGondola.Temperatura   := StrToIntDef(edtTemperatura.Text, 0);
  UClassGondola.ConfigurarGondola(vGondola);
end;

procedure TFrmManGondolaNutImprimir.AjustarControlesTela();
begin
  tsConfGondola.TabVisible := False;
end;

procedure TFrmManGondolaNutImprimir.LerConfGondola;
var
  vGondola: TGondolaConf;
begin
  vGondola := UClassGondola.RetornarConfGondola();
  cbbModelo.ItemIndex  := vGondola.Modelo;
  cbbPorta.Text        := vGondola.Porta;
  chkMemoria.Checked   := vGondola.LimparMemoria;
  cbbDPI.ItemIndex     := vGondola.DPI;
  edtTemperatura.Text  := IntToStr(vGondola.Temperatura);
end;

function TFrmManGondolaNutImprimir.MontaListaIngredientes(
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

end.
