unit UFrmManOrdemProducaoEnvasamentoAvulso;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxTextEdit, cxDBEdit, JvBaseEdits, JvDBControls, Vcl.Mask, JvExMask,
  JvToolEdit;

type
  TFrmManOrdemProducaoEnvasamentoAvulso = class(TFrmManPadrao)
    pnl2: TPanel;
    grpItem: TGroupBox;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl6: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    lbl7: TLabel;
    edtOPE_PRODUTO: TJvDBComboEdit;
    edtPRDE_QUANTIDADE: TJvDBCalcEdit;
    dbedtOP_UNIDADE: TcxDBTextEdit;
    edtDescricaoProduto: TcxTextEdit;
    procedure edtOPE_PRODUTOButtonClick(Sender: TObject);
    procedure edtOPE_PRODUTOExit(Sender: TObject);
    procedure edtOPE_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosProduto();
  public
    { Public declarations }
  end;

var
  FrmManOrdemProducaoEnvasamentoAvulso: TFrmManOrdemProducaoEnvasamentoAvulso;

implementation

{$R *.dfm}

uses UClassProduto, UFrmPesquisarProduto, UClassGlobal, UDMOrdemProducao,
  UDMProduto, UClassOrdemProducao;

procedure TFrmManOrdemProducaoEnvasamentoAvulso.btnCancelarClick(
  Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão deste produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    //UClassOrdemProducao.FinalizarCadastroEnvasamentoAvulso('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ENVASAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemProducaoEnvasamentoAvulso.btnConfirmarClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassOrdemProducao.FinalizarCadastroEnvasamentoOP('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ENVASAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemProducaoEnvasamentoAvulso.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if (edtOPE_PRODUTO.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO.Clear;
        edtOPE_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO.Clear;
        edtOPE_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;

      if (vProduto.PrdUNVenda <> EmptyStr) then
        DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_UNIDADE.AsString   := vProduto.PrdUNVenda;
      //UClassOrdemProducao.CalcularValorOpItem;
      edtOPE_PRODUTO.Enabled := False;
    end;
  finally
    FreeAndNil(vProduto);
  end;
  if (Acao = 'I') or (Acao = 'A') then
    edtPRDE_QUANTIDADE.SetFocus;
end;

procedure TFrmManOrdemProducaoEnvasamentoAvulso.edtOPE_PRODUTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr, True);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsInteger;
        CarregarDadosProduto;
        edtPRDE_QUANTIDADE.SetFocus;
      end
      else
        edtOPE_PRODUTO.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemProducaoEnvasamentoAvulso.edtOPE_PRODUTOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdtrnsOrdemProducao), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemProducaoEnvasamentoAvulso.edtOPE_PRODUTOKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtOPE_PRODUTO.text = EmptyStr) then
    edtOPE_PRODUTOButtonClick(self);
end;

procedure TFrmManOrdemProducaoEnvasamentoAvulso.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassOrdemProducao.IniciarCadastroEnvasamentoOP(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_SEQUENCIA.AsInteger;
    CarregarDadosProduto;
    edtOPE_PRODUTO.Enabled := (Acao = 'I');
    if (Acao = 'I') then
      edtOPE_PRODUTO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ENVASAMENTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;



end.
