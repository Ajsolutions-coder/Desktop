unit UManVendaPrecoLicitacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid,
  cxTextEdit;

type
  TfrmManVendaPrecoLicitacao = class(TFrmManPadrao)
    Panel1: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdbclmnCadastroDBTableView1PRPL_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRPL_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRPL_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRPL_DATA_INICIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRPL_DATA_TERMINO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRPL_IDENTIFICACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManVendaPrecoLicitacao: TfrmManVendaPrecoLicitacao;

implementation

uses
  UDMOrcamento, UClassOrcamento, UClassGlobal;

{$R *.dfm}

procedure TfrmManVendaPrecoLicitacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I')) and
       (MessageDlg('Deseja cancelar a venda do produto?', mtConfirmation, mbYesNo, 0) = mrNo))
    then
      Exit;

    Self.ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ORCAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManVendaPrecoLicitacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    Self.ModalResult := mrok;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ORCAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManVendaPrecoLicitacao.cxgrdCadastroDBTableView1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  // Confirmo o cancelamento
  if (Key = VK_RETURN) then
    btnConfirmar.Click
  else   // Aborto o cancelamento
  if (Key = VK_ESCAPE) then
    btnCancelar.Click;
end;

procedure TfrmManVendaPrecoLicitacao.FormShow(Sender: TObject);
begin
  inherited;
  //Abro a query com os itens do cupom que foi cancelado
  UClassOrcamento.AbrirQueryListaPrecoLicitacao(ParametroAbertura);
  //Foco
  cxgrdCadastro.SetFocus;
end;

end.
