unit UManOrdemProducaoItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvToolEdit, JvDBControls, JvExStdCtrls, JvCombobox,
  JvDBCombobox, JvBaseEdits, cxTextEdit, Vcl.Mask, JvExMask, cxDBEdit,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmManOrdemProducaoItem = class(TFrmManPadrao)
    grpItem: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl7: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    lbl10: TLabel;
    dbedtOPI_SEQUENCIA: TcxDBTextEdit;
    dbedtOPI_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtOPI_QUANTIDADE: TJvDBCalcEdit;
    dbcbbOPI_TIPO_PRODUTO: TJvDBComboBox;
    lbl4: TLabel;
    dbedtOPI_DT_EMISSAO: TJvDBDateEdit;
    lbl6: TLabel;
    dbedtOPI_VALOR_UNITARIO: TJvDBCalcEdit;
    lbl8: TLabel;
    dbedtOPI_VALOR_TOTAL: TJvDBCalcEdit;
    dbedtOPI_UNIDADE: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtOPI_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtOPI_PRODUTOExit(Sender: TObject);
    procedure dbedtOPI_QUANTIDADEExit(Sender: TObject);
    procedure dbedtOPI_VALOR_UNITARIOExit(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosProduto;
  public
    { Public declarations }
  end;

var
  FrmManOrdemProducaoItem: TFrmManOrdemProducaoItem;

implementation

{$R *.dfm}

uses UDMOrdemProducao, UClassOrdemProducao, UClassGlobal, UClassProduto,
  UFrmPesquisarProduto, UDMProduto, UManProduto;

procedure TFrmManOrdemProducaoItem.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_PRODUTO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_PRODUTO.AsInteger;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    if (dbedtOPI_QUANTIDADE.Enabled) then
      dbedtOPI_QUANTIDADE.SetFocus
  end;
end;

procedure TFrmManOrdemProducaoItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Ordem de Produção?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassOrdemProducao.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemProducaoItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
//    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
//      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Ordem de Produção?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar a Ordem de Produção?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassOrdemProducao.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemProducaoItem.btnIncluirProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  try
    vAberturaProduto.pInteger01 := 0;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    if (dbedtOPI_QUANTIDADE.Enabled) then
      dbedtOPI_QUANTIDADE.SetFocus
  end;
end;

procedure TFrmManOrdemProducaoItem.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if (dbedtOPI_PRODUTO.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_PRODUTO.Clear;
        dbedtOPI_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_PRODUTO.Clear;
        dbedtOPI_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;

      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_TIPO_PRODUTO.AsString := vProduto.PrdTipoProduto;
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO.AsCurrency := vProduto.PrdPrecoVenda;
      if (vProduto.PrdUNVenda <> EmptyStr) then
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_UNIDADE.AsString   := vProduto.PrdUNVenda;
      UClassOrdemProducao.CalcularValorOpItem;
      dbedtOPI_PRODUTO.Enabled := False;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManOrdemProducaoItem.dbedtOPI_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
        dbedtOPI_QUANTIDADE.SetFocus;
      end
      else
        dbedtOPI_PRODUTO.SetFocus;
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

procedure TFrmManOrdemProducaoItem.dbedtOPI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemProducaoItem.dbedtOPI_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  try
    UClassOrdemProducao.CalcularValorOpItem;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemProducaoItem.dbedtOPI_VALOR_UNITARIOExit(Sender: TObject);
begin
  inherited;
  try
    UClassOrdemProducao.CalcularValorOpItem;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemProducaoItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassOrdemProducao.IniciarCadastroItem(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA.AsInteger;
    CarregarDadosProduto;
    dbedtOPI_PRODUTO.Enabled := (Acao = 'I');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

end.
