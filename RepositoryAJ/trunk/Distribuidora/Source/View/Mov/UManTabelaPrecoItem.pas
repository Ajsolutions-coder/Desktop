unit UManTabelaPrecoItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, cxButtons,
  Vcl.ComCtrls, Vcl.ExtCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  JvToolEdit, Vcl.Mask, JvExMask, JvBaseEdits, JvDBControls, Vcl.Buttons,
  UFrmPesquisarProduto, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses;

type
  TFrmManTabelaPrecoItem = class(TFrmManPadrao)
    lbl2: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    dbedtTBP_PRECO_VENDA: TJvDBCalcEdit;
    edtDescricaoProduto: TcxTextEdit;
    Label1: TLabel;
    edtPrecoProduto: TJvCalcEdit;
    edtMarkup: TJvCalcEdit;
    dbedtTBP_PRODUTO: TJvDBComboEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtTBP_PRECO_VENDAExit(Sender: TObject);
    procedure dbedtTBP_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtTBP_PRODUTOExit(Sender: TObject);
    procedure dbedtTBP_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosProduto(pCampo: string = 'ID');
    procedure PintarMarkup();
    var
      vCustoProduto: Currency;
  public
    { Public declarations }
  end;

var
  FrmManTabelaPrecoItem: TFrmManTabelaPrecoItem;


implementation

{$R *.dfm}

uses UDMTabelaPreco, UClassProduto, UDMProduto, UClassGlobal,
  UClassTabelaPreco;

{ TFrmManTabelaPrecoItem }

procedure TFrmManTabelaPrecoItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and not(MessageDlg('Deseja cancelar '+ TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Item da Tabela de Preço?', mtConfirmation, mbYesNo, 0) = mrYes)) then
        Exit;

    UClassTabelaPreco.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTabelaPrecoItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and not(MessageDlg('Deseja excluir a Tabela de Preço?', mtConfirmation, mbYesNo, 0) = mrYes)) then
        Exit;
    UClassTabelaPreco.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      podeFechar := False;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTabelaPrecoItem.CarregarDadosProduto(pCampo: string = 'ID');
var
  vProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if not(DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEMTBP_PRODUTO.AsInteger > 0) then
    exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEMTBP_PRODUTO.AsInteger);

  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    edtPrecoProduto.Text := FormatCurr(',0.00', vProduto.PrdPrecoVenda);
    vCustoProduto := vProduto.PrdPrecoCusto;

    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEMTBP_PRODUTO.Clear;
        dbedtTBP_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEMTBP_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        dbedtTBP_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;
      DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEMTBP_PRODUTO.AsInteger := vProduto.PrdID;
    end;
    PintarMarkup();
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManTabelaPrecoItem.dbedtTBP_PRECO_VENDAExit(Sender: TObject);
begin
  inherited;
  PintarMarkup;
end;

procedure TFrmManTabelaPrecoItem.dbedtTBP_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEMTBP_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
        dbedtTBP_PRECO_VENDA.SetFocus;
      end
      else
        dbedtTBP_PRODUTO.SetFocus;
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

procedure TFrmManTabelaPrecoItem.dbedtTBP_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTabelaPrecoItem.dbedtTBP_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtTBP_PRODUTO.text = EmptyStr) then
    dbedtTBP_PRODUTOButtonClick(self);
end;

procedure TFrmManTabelaPrecoItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    vCustoProduto := 0;
    UClassTabelaPreco.IniciarCadastroItem(Acao, ParametroAbertura);
    CarregarDadosProduto;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtTBP_PRODUTO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManTabelaPrecoItem.PintarMarkup;
begin
  if (DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEMTBP_PRECO_VENDA.AsCurrency > 0) then
  begin
    if (vCustoProduto > 0) then
      edtMarkup.Value := TGlobal.GetInstance.Arredondar(((DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEMTBP_PRECO_VENDA.AsCurrency - vCustoProduto) / vCustoProduto * 100), 2)
    else
      edtMarkup.Clear;
  end
  else
    edtMarkup.Clear;

  if ((TGlobal.GetInstance.EmpcMarkupMin > 0) and (TGlobal.GetInstance.EmpcMarkupMax > 0)) then
  begin
    if (edtMarkup.Value > TGlobal.GetInstance.EmpcMarkupMin) and
       (edtMarkup.Value <= TGlobal.GetInstance.EmpcMarkupMax)
    then
    begin
      edtMarkup.Font.Style:= [fsBold];
      edtMarkup.Color := $0000EAEA;
    end
    else
    if (TGlobal.GetInstance.EmpcMarkupMin >= edtMarkup.Value) then
    begin
      edtMarkup.Font.Style:= [fsBold];
      edtMarkup.Color := $009F9FFF;
    end
    else
    begin
      edtMarkup.Font.Style:= [fsBold];
      edtMarkup.Color := $00C1FF84;
    end;
  end;
end;

function TFrmManTabelaPrecoItem.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEMTBP_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTBP_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEMTBP_PRECO_VENDA.AsCurrency > 0) then
  begin
    mensagem := 'o campor Preço Tabela deve ser maior que zero - VERIFIQUE!';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTBP_PRECO_VENDA.SetFocus;
    Result := False;
    Exit;
  end;
  result := True;
end;

end.
