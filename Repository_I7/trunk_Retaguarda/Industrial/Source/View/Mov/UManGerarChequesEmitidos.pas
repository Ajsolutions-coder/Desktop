unit UManGerarChequesEmitidos;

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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Mask,
  JvExMask, JvToolEdit, cxTextEdit, JvBaseEdits, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, JvExStdCtrls, JvCombobox, UClassGlobal,
  UClassContaBancaria, UntPesquisar, UDMContaBancaria, UDMChequeEmitido,
  UClassChequeEmitido, cxCheckBox, cxMemo;

type
  TFrmManGerarChequesEmitidos = class(TFrmManPadrao)
    pnlGerarParcela: TPanel;
    btnGerarCheques: TBitBtn;
    edtValorTotal: TJvCalcEdit;
    Label1: TLabel;
    cbbFator: TJvComboBox;
    edtDias: TJvCalcEdit;
    lblCheques: TLabel;
    edtValor: TJvCalcEdit;
    edtDataBase: TJvDateEdit;
    Label4: TLabel;
    Label3: TLabel;
    pnlTopo: TPanel;
    Label5: TLabel;
    Label9: TLabel;
    Label7: TLabel;
    Label19: TLabel;
    edtBanco: TcxTextEdit;
    edtAgencia: TcxTextEdit;
    edtConta: TJvComboEdit;
    edtNomeBanco: TcxTextEdit;
    Label2: TLabel;
    Label6: TLabel;
    chkSistema: TcxCheckBox;
    edtNumeroCheque: TcxTextEdit;
    pnlClient: TPanel;
    cxgrdCheques: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbtblvw1CHQ_NUMERO: TcxGridDBColumn;
    cxgrdbtblvw1CHQ_VALOR: TcxGridDBColumn;
    cxgrdbtblvw1CHQ_DT_VENCTO: TcxGridDBColumn;
    cxgrdbtblvw1CHQ_SISTEMA: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    pnlNominal: TPanel;
    Label8: TLabel;
    edtNominal: TcxTextEdit;
    mmoObservacao: TcxMemo;
    Label10: TLabel;
    procedure FormShow(Sender: TObject);
    procedure edtContaExit(Sender: TObject);
    procedure edtContaButtonClick(Sender: TObject);
    procedure edtContaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbbFatorChange(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnGerarChequesClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtNumeroChequeKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    procedure CarregarDadosContaBancaria();
  public
    { Public declarations }
  end;

var
  FrmManGerarChequesEmitidos: TFrmManGerarChequesEmitidos;

implementation

{$R *.dfm}

procedure TFrmManGerarChequesEmitidos.btnCancelarClick(Sender: TObject);
begin
  inherited;
  podeFechar := True;
  Self.Close;
end;

procedure TFrmManGerarChequesEmitidos.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  // Gerar Cheques
  try
    if (edtConta.Text = EmptyStr) then
    begin
      edtConta.SetFocus;
      raise Exception.Create('Para incluir cheques informe a conta bancária.');
    end;

    if not(DMChequeEmitido.fdmtbCHEQUES.RecordCount > 0) then
    begin
      btnGerarCheques.SetFocus;
      raise Exception.Create('Gere os Cheques a serem incluídos.');
    end;

    ParametroAbertura.pString02 := edtConta.Text;
    ParametroAbertura.pString03 := edtAgencia.Text;
    ParametroAbertura.pString04 := edtBanco.Text;

    UClassChequeEmitido.GerarCheques(ParametroAbertura);

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGerarChequesEmitidos.btnGerarChequesClick(Sender: TObject);
var
  vSistema: string;
begin
  inherited;
  // Gerar Cheques
  try
    if (edtConta.Text = EmptyStr) then
    begin
      edtConta.SetFocus;
      raise Exception.Create('Para gerar cheques informe a conta bancária.');
    end;

    if not(edtValorTotal.Value > 0) then
    begin
      edtValorTotal.SetFocus;
      raise Exception.Create('Para gerar cheques informe o Valor à Pagar.');
    end;

    if not(edtValor.Value > 0) then
    begin
      edtValor.SetFocus;
      case cbbFator.ItemIndex of
        0: raise Exception.Create('É necessário informar o Valor dos Cheques.');
        1: raise Exception.Create('É necessário informar a quantidade de Cheques.');
      end;
    end;

    if not(edtDataBase.Date > 0) then
    begin
      edtDataBase.SetFocus;
      raise Exception.Create('É necessário informar data base para vencimento dos cheques.');
    end;

    if (chkSistema.Checked) then
      vSistema := 'S'
    else
      vSistema := 'N';

    UClassChequeEmitido.GerarChequesTemp(edtValorTotal.Value, edtValor.Value, cbbFator.ItemIndex,
                                         StrToIntDef(edtDias.Text, 0), StrToIntDef(edtNumeroCheque.Text, 0),
                                         edtDataBase.Date, vSistema, edtNominal.Text, mmoObservacao.Text);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGerarChequesEmitidos.CarregarDadosContaBancaria;
Var
  vContaBancaria: TContaBancaria;
begin
  edtNomeBanco.Clear;
  if (edtConta.Text = EmptyStr) then
    exit;
  vContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(edtConta.Text, edtBanco.Text , edtAgencia.Text);
  try
    if (vContaBancaria.CbcNumeroConta <> EmptyStr) then
    begin
      edtAgencia.Text   := vContaBancaria.CbcBancoAgencia.BcaCodigoAgencia;
      edtBanco.Text     := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoCodigoBanco;
      edtNomeBanco.Text := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoNomeBanco;
      edtNumeroCheque.Text := IntToStr(vContaBancaria.CbcUltimoCheque + 1);
      if (vContaBancaria.CbcValorCheque > 0) then
      begin
        cbbFator.ItemIndex := 0;
        edtValor.Value    := vContaBancaria.CbcValorCheque;
      end
      else
      begin
        cbbFator.ItemIndex := 1;
        edtValor.Value    := 1;
      end;
    end
    else
    begin
      edtAgencia.Clear;
      edtBanco.Clear;
      edtNomeBanco.Clear;
      edtConta.Clear;
      edtNumeroCheque.Clear;
      edtValor.Clear;
      MessageDlg('Conta Bancária não existe.', mtWarning, [mbOK], 0);
      edtConta.SetFocus;
    end;
  finally
    FreeAndNil(vContaBancaria);
  end;
end;

procedure TFrmManGerarChequesEmitidos.cbbFatorChange(Sender: TObject);
begin
  inherited;
  case cbbFator.ItemIndex of
    0: begin
         lblCheques.Caption := 'Valor Cheques';
         edtValor.DecimalPlaces := 2;
       end;
    1: begin
         lblCheques.Caption := 'Qtde Cheques';
         edtValor.DecimalPlaces := 0;
       end;
  end;
end;

procedure TFrmManGerarChequesEmitidos.edtContaButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassContaBancaria.RetornarQueryPesquisa, 900, 400);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Conta Bancária';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtConta.Text := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
      edtAgencia.Text := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
      edtBanco.Text := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO.AsString;
      CarregarDadosContaBancaria;
      edtConta.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassContaBancaria.FecharQueryPesquisa
  end;
end;

procedure TFrmManGerarChequesEmitidos.edtContaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaBancaria;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGerarChequesEmitidos.edtContaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtConta.text = EmptyStr) then
    edtContaButtonClick(self);
end;

procedure TFrmManGerarChequesEmitidos.edtNumeroChequeKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if not(TGlobal.GetInstance.VerificarCaracterNumerais(key)) then
    key := #0;
end;

procedure TFrmManGerarChequesEmitidos.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMChequeEmitido.fdmtbCHEQUES.Close;
end;

procedure TFrmManGerarChequesEmitidos.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = vk_F2) then
    btnGerarCheques.Click;
end;

procedure TFrmManGerarChequesEmitidos.FormShow(Sender: TObject);
begin
  inherited;
  DMChequeEmitido.fdmtbCHEQUES.Close;

  cbbFator.ItemIndex := 1;
  edtValor.Value := 1;

  if (ParametroAbertura.pCurrency01 > 0) then
    edtValorTotal.Value := ParametroAbertura.pCurrency01;

  edtDataBase.Date := getDate;

  edtConta.SetFocus;
end;

end.
