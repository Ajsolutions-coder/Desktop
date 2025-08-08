unit UManFamiliaItem;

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
  JvBaseEdits, JvDBControls, cxDBEdit, cxTextEdit, Vcl.Mask, JvExMask,
  JvToolEdit, UDMFamilia, UClassGlobal, UClassFamilia, UClassProduto,
  UFrmPesquisarProduto, UDMProduto;

type
  TFrmManFamiliaItem = class(TFrmManPadrao)
    lbl40: TLabel;
    lbl3: TLabel;
    dbedtFAMI_PRODUTO: TJvDBComboEdit;
    edtDescricao: TcxTextEdit;
    lbl1: TLabel;
    dbedtFAMI_SEQUENCIA: TcxDBTextEdit;
    lbl7: TLabel;
    dbedtFAMI_AJUSTE: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure dbedtFAMI_PRODUTOExit(Sender: TObject);
    procedure dbedtFAMI_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtFAMI_PRODUTOButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosProduto(pCampo: string = 'ID');
  public
    { Public declarations }
  end;

var
  FrmManFamiliaItem: TFrmManFamiliaItem;

implementation

{$R *.dfm}

{ TFrmManFamiliaItem }

procedure TFrmManFamiliaItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and not(MessageDlg('Deseja cancelar '+ TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Item da Família?', mtConfirmation, mbYesNo, 0) = mrYes)) then
        Exit;

    UClassFamilia.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFamilia.fdqryTB_FAMILIA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFamiliaItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and not(MessageDlg('Deseja excluir a Tabela de Preço?', mtConfirmation, mbYesNo, 0) = mrYes)) then
        Exit;
    UClassFamilia.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      podeFechar := False;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFamilia.fdqryTB_FAMILIA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFamiliaItem.CarregarDadosProduto(pCampo: string);
var
  vProduto: TProduto;
begin
  edtDescricao.Clear;
  if not(DMFamilia.fdqryTB_FAMILIA_ITEMFAMI_PRODUTO.AsInteger > 0) then
    exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMFamilia.fdqryTB_FAMILIA_ITEMFAMI_PRODUTO.AsInteger);
  try
    edtDescricao.Text := vProduto.PrdDescricao;
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMFamilia.fdqryTB_FAMILIA_ITEMFAMI_PRODUTO.Clear;
        dbedtFAMI_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMFamilia.fdqryTB_FAMILIA_ITEMFAMI_PRODUTO.Clear;
        edtDescricao.Clear;
        dbedtFAMI_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;
      DMFamilia.fdqryTB_FAMILIA_ITEMFAMI_PRODUTO.AsInteger := vProduto.PrdID;
    end;
  finally
    FreeAndNil(vProduto);
  end;

end;

procedure TFrmManFamiliaItem.dbedtFAMI_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr, True);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMFamilia.fdqryTB_FAMILIA_ITEMFAMI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsInteger;
        CarregarDadosProduto;
        dbedtFAMI_PRODUTO.SetFocus;
      end
      else
        dbedtFAMI_PRODUTO.SetFocus;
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

procedure TFrmManFamiliaItem.dbedtFAMI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFamilia.fdqryTB_FAMILIA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFamiliaItem.dbedtFAMI_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtFAMI_PRODUTO.text = EmptyStr) then
    dbedtFAMI_PRODUTOButtonClick(self);
end;

procedure TFrmManFamiliaItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassFamilia.IniciarCadastroItem(Acao, ParametroAbertura);
    CarregarDadosProduto;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtFAMI_AJUSTE.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFamilia.fdqryTB_FAMILIA_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManFamiliaItem.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMFamilia.fdqryTB_FAMILIA_ITEMFAMI_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFAMI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(DMFamilia.fdqryTB_FAMILIA_ITEMFAMI_AJUSTE.AsCurrency > 0) then
  begin
    mensagem := 'O campo AJUSTE deve ser maior que zero - VERIFIQUE!';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFAMI_AJUSTE.SetFocus;
    Result := False;
    Exit;
  end;
  result := True;
end;

end.
