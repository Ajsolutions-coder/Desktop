unit UFrmNFCePesquisaProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.StdCtrls,
  Vcl.ExtCtrls, dxSkinsForm, Vcl.ImgList, cxImageComboBox, dxGDIPlusClasses,
  Vcl.Buttons, System.ImageList, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxUIAClasses,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxDateRanges, dxScrollbarAnnotations;

type
  TFrmNFCePesquisaProduto = class(TForm)
    pnlPesquisa: TPanel;
    cxgrdbtblvwGrid1DBTableView1: TcxGridDBTableView;
    cxgrdlvlGrid1Level1: TcxGridLevel;
    cxgrdProdutos: TcxGrid;
    cxgrdbclmnGrid1DBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PRD_UN_VENDA: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    edtFiltro: TEdit;
    ilProduto: TImageList;
    cxgrdbclmnGrid1DBTableView1PRD_STATUS: TcxGridDBColumn;
    pnlControles: TPanel;
    btnSair: TBitBtn;
    lbl1: TLabel;
    img2: TImage;
    lbl4: TLabel;
    img5: TImage;
    tmrPesquisa: TTimer;
    gridItensDBTableView1ESTOQUE_PRODUTO_NF: TcxGridDBColumn;
    cxgrdbtblvwGrid1DBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    btnConversoes: TBitBtn;
    btnVender: TBitBtn;
    gridItensDBTableView1ESTOQUE_PRODUTO: TcxGridDBColumn;
    procedure edtFiltroChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxgrdbtblvwGrid1DBTableView1KeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure edtFiltroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnSairClick(Sender: TObject);
    procedure edtFiltroExit(Sender: TObject);
    procedure tmrPesquisaTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edtFiltroKeyPress(Sender: TObject; var Key: Char);
    procedure btnConversoesClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnVenderClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmNFCePesquisaProduto: TFrmNFCePesquisaProduto;
  vPodeFechar: Boolean;
  vTempo: integer;

implementation

{$R *.dfm}

uses UDMNFCe, UClassNotaFiscalEmitida, UClassGlobal,
  UFrmNFCePesquisaConvUnidade;

procedure TFrmNFCePesquisaProduto.btnConversoesClick(Sender: TObject);
begin
  UClassNotaFiscalEmitida.AbrirQueryPesquisaConvUNNFCe;
  if not(DMNFCe.fdqryPESQUISA_CONV_UNIDADE.RecordCount > 0) then
  begin
    MessageDlg('Não existe conversões de Unidade para esse produto.', mtInformation, [mbOK], 0);
    UClassNotaFiscalEmitida.FecharQueryPesquisaConvUNNFCe;
    Exit;
  end;
  try
    Application.CreateForm(TFrmNFCePesquisaConvUnidade, FrmNFCePesquisaConvUnidade);
    if (FrmNFCePesquisaConvUnidade.ShowModal = mrOk) then
    begin
      btnSair.Click;
    end;
  finally
    //Fechar query pesquisa produto
    UClassNotaFiscalEmitida.FecharQueryPesquisaConvUNNFCe;
    FreeAndNil(FrmNFCePesquisaConvUnidade);
    cxgrdProdutos.SetFocus;
  end;
end;

procedure TFrmNFCePesquisaProduto.btnSairClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TFrmNFCePesquisaProduto.btnVenderClick(Sender: TObject);
begin
  if (DMNFCe.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger > 0) then
  begin
    ModalResult := mrOk;
    vPodeFechar := True;
  end
  else
    edtFiltro.SetFocus;
end;

procedure TFrmNFCePesquisaProduto.cxgrdbtblvwGrid1DBTableView1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  // Confirmo o cancelamento
  if (Key = VK_RETURN) then
  begin
    btnVender.Click;
  end
  else
  // Aborto o cancelamento
  if (Key = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
    vPodeFechar := True;
  end
  else
  if (Key = VK_F4) then
    btnConversoes.Click
end;

procedure TFrmNFCePesquisaProduto.edtFiltroChange(Sender: TObject);
begin
  tmrPesquisa.Enabled := True;
  vTempo := 0;
end;

procedure TFrmNFCePesquisaProduto.edtFiltroExit(Sender: TObject);
begin
  try
    UClassNotaFiscalEmitida.PesquisarProdutoNFCe(Trim(edtFiltro.Text));
  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmNFCePesquisaProduto.edtFiltroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
  begin
    cxgrdProdutos.SetFocus;
  end
  else
  if (Key = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
    vPodeFechar := True;
  end
  else
  if (Key = VK_F4) then
    btnConversoes.Click;
end;

procedure TFrmNFCePesquisaProduto.edtFiltroKeyPress(Sender: TObject;
  var Key: Char);
begin
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmNFCePesquisaProduto.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmNFCePesquisaProduto.FormCreate(Sender: TObject);
begin
  tmrPesquisa.Enabled := False;
  DoubleBuffered := True;
end;

procedure TFrmNFCePesquisaProduto.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_ESCAPE) then
    btnSair.Click
  else
  if (Key = VK_F4) then
    btnConversoes.Click
end;

procedure TFrmNFCePesquisaProduto.FormShow(Sender: TObject);
begin
  Self.Height := 734;
  Self.Width := 1120;
  //cxgrdbtblvwGrid1DBTableView1.DataController.DataModeController.GridMode := True;
  edtFiltro.Clear;
  edtFiltro.SetFocus;
  tmrPesquisa.Enabled := False;
  vPodeFechar := False;

  cxgrdbclmnGrid1DBTableView1PRD_DESCRICAO.Width := 475;

  if (DMNFCe.fdqryTB_NFCeECF_MOSTRAR_QUAL_ESTOQUE.AsString = 'L') then
  begin
    gridItensDBTableView1ESTOQUE_PRODUTO.Visible := False;
    gridItensDBTableView1ESTOQUE_PRODUTO_NF.Visible := True;
    cxgrdbclmnGrid1DBTableView1PRD_DESCRICAO.Width := 557;
  end
  else
  if (DMNFCe.fdqryTB_NFCeECF_MOSTRAR_QUAL_ESTOQUE.AsString = 'D') then
  begin
    gridItensDBTableView1ESTOQUE_PRODUTO.Visible := True;
    gridItensDBTableView1ESTOQUE_PRODUTO_NF.Visible := False;
    cxgrdbclmnGrid1DBTableView1PRD_DESCRICAO.Width := 557;
  end;
end;

procedure TFrmNFCePesquisaProduto.tmrPesquisaTimer(Sender: TObject);
begin
  vTempo := vTempo + 1;
  if (vTempo = 1) then
  begin
    try
      DMNFCe.fdqryPESQUISA_PRODUTO.DisableControls;
      // Pesquiso o produto
      UClassNotaFiscalEmitida.PesquisarProdutoNFCe(Trim(edtFiltro.Text));
      DMNFCe.fdqryPESQUISA_PRODUTO.EnableControls;
      tmrPesquisa.Enabled := False;
      if (DMNFCe.fdqryPESQUISA_PRODUTO.RecordCount = 0) then
        edtFiltro.SetFocus;
    except
      on E : Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

end.
