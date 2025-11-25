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
  dxSkinOffice2013LightGray;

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
    procedure AjustarControlesTela();
    procedure PreencherTipoGondola();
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
    if (cxrdgrpOpcoesImpressao.ItemIndex = 0) then
    begin
      GravarConfGondola();
      case (cbbTipoEtq.ItemIndex) of
        0: UClassGondola.ImprimirGondolaSimples(UClassGondola.RetornarConfGondola());
        1: UClassGondola.ImprimirGondolaSimples76x30(UClassGondola.RetornarConfGondola());
        2: UClassGondola.ImprimirGondolaSimples90x50(UClassGondola.RetornarConfGondola());
        3: UClassGondola.ImprimirGondola3Colunas(UClassGondola.RetornarConfGondola());
        4: UClassGondola.ImprimirEtiquetaBalanca(UClassGondola.RetornarConfGondola());
      end;
    end
    else
    if (cxrdgrpOpcoesImpressao.ItemIndex = 1) then
    begin
      GerarRelatorioA4;
    end
    else
    if (cxrdgrpOpcoesImpressao.ItemIndex = 2) then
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
        UClassGondola.ImprimirGondolaZebra3ColunasPreco();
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
  cbbModelo.ItemIndex := vGondola.Modelo;
  cbbPorta.Text       := vGondola.Porta;
  chkMemoria.Checked  := vGondola.LimparMemoria;
  cbbDPI.ItemIndex    := vGondola.DPI;
  edtTemperatura.Text := IntToStr(vGondola.Temperatura);
  edtAvanco.Text      := IntToStr(vGondola.Avanco);
//  edtCopias.Text      := IntToStr(vGondola.Copias);
end;

procedure TFrmManGondolaImprimir.PreencherTipoGondola;
begin
  cbbTipoEtq.Items.Clear;
    if (cxrdgrpOpcoesImpressao.ItemIndex = 0) then
    begin
      cbbTipoEtq.Items.Add('SIMPLES');
      cbbTipoEtq.Items.Add('SIMPLES 76X30');
      cbbTipoEtq.Items.Add('SIMPLES 90X50');
      cbbTipoEtq.Items.Add('3 COLUNAS');
      cbbTipoEtq.Items.Add('BALANÇA');
    end
    else
    if (cxrdgrpOpcoesImpressao.ItemIndex = 1) then
    begin
      cbbTipoEtq.Items.Add('NORMAL');
    end
    else
    if (cxrdgrpOpcoesImpressao.ItemIndex = 2) then
    begin
      cbbTipoEtq.Items.Add('SIMPLES 76X30');
      cbbTipoEtq.Items.Add('SIMPLES 90X50');
      cbbTipoEtq.Items.Add('3 COLUNAS');
      cbbTipoEtq.Items.Add('3 COL C/PREÇO');
    end;
  cbbTipoEtq.Update;
  cbbTipoEtq.ItemIndex := 0;
  cbbTipoEtq.Refresh;
end;

end.
