unit UFrmPesquisaProduto;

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
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, LMDBaseControl,
  LMDBaseGraphicControl, LMDBaseLabel, LMDCustomLabel, LMDLabel, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, LMDControl, LMDCustomControl, LMDCustomPanel,
  LMDCustomBevelPanel, LMDBaseEdit, LMDCustomEdit, LMDEdit, Vcl.StdCtrls,
  Vcl.ExtCtrls, dxSkinsForm, Vcl.ImgList, cxImageComboBox, dxGDIPlusClasses,
  Vcl.Buttons;

type
  TFrmPesquisaProduto = class(TForm)
    pnlPesquisa: TPanel;
    cxgrdbtblvwGrid1DBTableView1: TcxGridDBTableView;
    cxgrdlvlGrid1Level1: TcxGridLevel;
    cxgrdProdutos: TcxGrid;
    cxgrdbclmnGrid1DBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PRD_UN_VENDA: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    dxskncntrlr1: TdxSkinController;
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
    cxgrdbtblvwGrid1DBTableView1ESTOQUE_PRODUTO: TcxGridDBColumn;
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
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPesquisaProduto: TFrmPesquisaProduto;
  vPodeFechar: Boolean;
  vTempo: integer;

implementation

{$R *.dfm}

uses UDMOrcamento, UClassOrcamento;

procedure TFrmPesquisaProduto.btnSairClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TFrmPesquisaProduto.cxgrdbtblvwGrid1DBTableView1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  // Confirmo o cancelamento
  if (Key = VK_RETURN) then
  begin
    if (DMOrcamento.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger > 0) then
    begin
      ModalResult := mrOk;
      vPodeFechar := True;
    end
    else
      edtFiltro.SetFocus;
  end
  else
  // Aborto o cancelamento
  if (Key = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
    vPodeFechar := True;
  end;
end;

procedure TFrmPesquisaProduto.edtFiltroChange(Sender: TObject);
begin
  tmrPesquisa.Enabled := True;
  vTempo := 0;
end;

procedure TFrmPesquisaProduto.edtFiltroExit(Sender: TObject);
begin
  try
    UClassOrcamento.PesquisarProduto(Trim(edtFiltro.Text));
  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmPesquisaProduto.edtFiltroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // Confirmo o cancelamento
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

procedure TFrmPesquisaProduto.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmPesquisaProduto.FormCreate(Sender: TObject);
begin
  tmrPesquisa.Enabled := False;
end;

procedure TFrmPesquisaProduto.FormShow(Sender: TObject);
begin
  edtFiltro.Clear;
  edtFiltro.SetFocus;
  tmrPesquisa.Enabled := False;
  vPodeFechar := False;
end;

procedure TFrmPesquisaProduto.tmrPesquisaTimer(Sender: TObject);
begin
  vTempo := vTempo + 1;
  if (vTempo = 1) then
  begin
    try
      DMOrcamento.fdqryPESQUISA_PRODUTO.DisableControls;
      // Pesquiso o produto
      UClassOrcamento.PesquisarProduto(Trim(edtFiltro.Text));
      DMOrcamento.fdqryPESQUISA_PRODUTO.EnableControls;
      tmrPesquisa.Enabled := False;
      if (DMOrcamento.fdqryPESQUISA_PRODUTO.RecordCount = 0) then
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
