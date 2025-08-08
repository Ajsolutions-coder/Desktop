unit UFrmCupomPesquisaProduto;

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
  cxLookAndFeelPainters, cxStyles, dxSkinscxPCPainter,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.StdCtrls,
  Vcl.ExtCtrls, dxSkinsForm, cxImageComboBox, dxGDIPlusClasses,
  Vcl.Buttons, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  System.ImageList, Vcl.ImgList, UClassGlobal, cxCustomData, cxFilter, cxData;

type
  TFrmCupomPesquisaProduto = class(TForm)
    pnlPesquisa: TPanel;
    cxgrdbtblvwGrid1DBTableView1: TcxGridDBTableView;
    cxgrdlvlGrid1Level1: TcxGridLevel;
    cxgrdProdutos: TcxGrid;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    dxskncntrlr1: TdxSkinController;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    edtFiltro: TEdit;
    ilProduto: TImageList;
    tmrPesquisa: TTimer;
    pnlControles: TPanel;
    lbl1: TLabel;
    img2: TImage;
    lbl4: TLabel;
    img5: TImage;
    lblMenuFiscal: TLabel;
    btnSair: TBitBtn;
    cxgrdbtblvwGrid1DBTableView1PRD_STATUS: TcxGridDBColumn;
    cxgrdbtblvwGrid1DBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdbtblvwGrid1DBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwGrid1DBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbtblvwGrid1DBTableView1PRD_UN_VENDA: TcxGridDBColumn;
    cxgrdbtblvwGrid1DBTableView1PRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdbtblvwGrid1DBTableView1ESTOQUE_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwGrid1DBTableView1PRDT_ICMS_CST: TcxGridDBColumn;
    cxgrdbtblvwGrid1DBTableView1PRDT_ICMS_ALIQ: TcxGridDBColumn;
    btnConversao: TBitBtn;
    btnVender: TBitBtn;
    procedure edtFiltroChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxgrdbtblvwGrid1DBTableView1KeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure edtFiltroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure tmrPesquisaTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edtFiltroKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnVenderClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure btnConversaoClick(Sender: TObject);
  private
    { Private declarations }
    function VerNumero(Value:String):Boolean;
  public
    { Public declarations }
  end;

var
  FrmCupomPesquisaProduto: TFrmCupomPesquisaProduto;
  vAbertura: TParametro;
  vPodeFechar, vPesquisarCodigo: Boolean;
  vTempo: integer;

implementation

{$R *.dfm}

uses UDMCupomFiscal, UClassCupomFiscal, UClassConfiguracao, UFrmCupomPesquisaConvUnidade;

procedure TFrmCupomPesquisaProduto.btnConversaoClick(Sender: TObject);
begin
  UClassCupomFiscal.AbrirQueryPesquisaConvUN;
  if not(DMCupomFiscal.fdqryPESQUISA_CONV_UNIDADE.RecordCount > 0) then
  begin
    MessageDlg('Não existe conversões de Unidade para esse produto.', mtInformation, [mbOK], 0);
    UClassCupomFiscal.FecharQueryPesquisaConvUN;
    Exit;
  end;
  try
    Application.CreateForm(TFrmCupomPesquisaConvUnidade, FrmCupomPesquisaConvUnidade);
    if (FrmCupomPesquisaConvUnidade.ShowModal = mrOk) then
    begin
      btnSair.Click;
    end;
  finally
    //Fechar query pesquisa produto
    UClassCupomFiscal.FecharQueryPesquisaConvUN;
    FreeAndNil(FrmCupomPesquisaConvUnidade);
    cxgrdProdutos.SetFocus;
  end;
end;

procedure TFrmCupomPesquisaProduto.btnSairClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TFrmCupomPesquisaProduto.btnVenderClick(Sender: TObject);
begin
  if (DMCupomFiscal.fdqryPESQUISAR_PRODUTOPRD_ID.AsInteger > 0) then
  begin
    ModalResult := mrOk;
    vPodeFechar := True;
  end
  else
    edtFiltro.SetFocus;
end;

procedure TFrmCupomPesquisaProduto.cxgrdbtblvwGrid1DBTableView1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  // Confirmo o cancelamento
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    if (lblMenuFiscal.Enabled = True) then
      UClassCupomFiscal.MostrarMenuFiscal(vAbertura, true);
    Exit;
  end
  else
  if (Key = VK_RETURN) then
  begin
    ModalResult := mrOk;
    vPodeFechar := True;
    edtFiltro.Text := '';
  end
  else
  // Aborto o cancelamento
  if (Key = VK_ESCAPE) then
  begin
    edtFiltro.Text := '';
    ModalResult := mrCancel;
    vPodeFechar := True;
  end;
  if (Key = VK_F4) then
  begin
    btnConversaoClick(Sender);
    Exit;
  end;
end;

procedure TFrmCupomPesquisaProduto.edtFiltroChange(Sender: TObject);
begin
  if (Length(edtFiltro.Text) >= 3) then
  begin
    tmrPesquisa.Enabled := True;
    vPesquisarCodigo := False;
  end
  else
  if (VerNumero(edtFiltro.Text) = True) then
  begin
    tmrPesquisa.Enabled := True;
    vPesquisarCodigo := True;
  end;
  vTempo := 0;
end;

procedure TFrmCupomPesquisaProduto.edtFiltroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    if (lblMenuFiscal.Enabled = True) then
      UClassCupomFiscal.MostrarMenuFiscal(vAbertura, true);
    Exit;
  end
  else
  if (Key = VK_RETURN) then
  begin
    cxgrdProdutos.SetFocus;
  end
  else
  if (Key = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
    vPodeFechar := True;
  end;
end;

procedure TFrmCupomPesquisaProduto.edtFiltroKeyPress(Sender: TObject;
  var Key: Char);
begin
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmCupomPesquisaProduto.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmCupomPesquisaProduto.FormCreate(Sender: TObject);
begin
  tmrPesquisa.Enabled := False;
  DoubleBuffered := True;
end;

procedure TFrmCupomPesquisaProduto.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    if (lblMenuFiscal.Enabled = True) then
      UClassCupomFiscal.MostrarMenuFiscal(vAbertura, true);
    Exit;
  end;
  if (Key = VK_F4) then
  begin
    btnConversaoClick(Sender);
    Exit;
  end;
  if (Key = VK_ESCAPE) then
    btnSair.Click;
end;

procedure TFrmCupomPesquisaProduto.FormShow(Sender: TObject);
begin
  Self.Height := 734;
  Self.Width := 1030;
  cxgrdbtblvwGrid1DBTableView1.DataController.DataModeController.GridMode := True;
  edtFiltro.Clear;
  edtFiltro.SetFocus;
  tmrPesquisa.Enabled := False;
  vPodeFechar := False;

  if (TConfiguracaoECF.GetInstance.ECFAbrirConsultaComDados = 'S') then
    UClassCupomFiscal.AbrirQueryPesquisaProduto;

  if (DMCupomfiscal.fdqryTB_CUPOM_FISCAL.State in [dsEdit, dsInsert]) then
    lblMenuFiscal.Enabled := False
  else
    lblMenuFiscal.Enabled := True;
end;

procedure TFrmCupomPesquisaProduto.tmrPesquisaTimer(Sender: TObject);
begin
  vTempo := vTempo + 1;
  if (vTempo = 1) then
  begin
    try
      // Pesquiso o produto
      if not(vPesquisarCodigo) then
        UClassCupomFiscal.PesquisarProduto(Trim(edtFiltro.Text))
      else
        UClassCupomFiscal.PesquisarProdutoCodigo(Trim(edtFiltro.Text));

      tmrPesquisa.Enabled := False;
      if (DMCupomFiscal.fdqryPESQUISAR_PRODUTO.RecordCount = 0) then
        edtFiltro.SetFocus;
    except
      on E : Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

function TFrmCupomPesquisaProduto.VerNumero(Value: String): Boolean;
var
  i : Integer;
begin
  Result := TryStrToInt(edtFiltro.Text, i);
end;

end.

