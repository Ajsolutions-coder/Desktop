unit UManProdutoComplemento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvBaseEdits, JvDBControls, JvExStdCtrls, JvCombobox,
  JvDBCombobox, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, cxDBEdit,
  UClassProduto, UClassComplemento, UClassGlobal, UDMProduto, UntPesquisar,
  UDMComplemento, UManComplemento, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Menus, cxButtons;

type
  TFrmManProdutoComplemento = class(TFrmManPadrao)
    grpProduto: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtPCO_PRODUTO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    grpUnidade: TGroupBox;
    lbl40: TLabel;
    btnAlterarComplemento: TSpeedButton;
    btnIncluirComplemento: TSpeedButton;
    btnPesquisarGrade: TSpeedButton;
    dbedtPCO_COMPLEMENTO: TJvDBComboEdit;
    edtDescricaoComplemento: TcxTextEdit;
    lbl37: TLabel;
    lbl44: TLabel;
    edtStatus: TcxTextEdit;
    edtValor: TJvCalcEdit;
    procedure dbedtPCO_COMPLEMENTOExit(Sender: TObject);
    procedure dbedtPCO_COMPLEMENTOButtonClick(Sender: TObject);
    procedure dbedtPCO_COMPLEMENTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnIncluirComplementoClick(Sender: TObject);
    procedure btnAlterarComplementoClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosComplemento;
  public
    { Public declarations }
  end;

var
  FrmManProdutoComplemento: TFrmManProdutoComplemento;

implementation

{$R *.dfm}

{ TFrmManProdutoComplemento }

procedure TFrmManProdutoComplemento.btnAlterarComplementoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdqryTB_PROD_COMPLEMENTOPCO_COMPLEMENTO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMProduto.fdqryTB_PROD_COMPLEMENTOPCO_COMPLEMENTO.AsInteger;
    try
      FrmManComplemento := TFrmManComplemento.Create(Self, 'A', vAberturaProduto);
      FrmManComplemento.ShowModal;
    finally
      FrmManComplemento.Release;
    end;
  finally
    dbedtPCO_COMPLEMENTO.SetFocus;
  end;
end;

procedure TFrmManProdutoComplemento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Complemento?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;
    UClassProduto.FinalizarCadastroProdComplemento('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoComplemento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Complemento do Produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroProdComplemento('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoComplemento.btnIncluirComplementoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  vAberturaProduto.pInteger01 := 0;
  try
    FrmManComplemento := TFrmManComplemento.Create(Self, 'I', vAberturaProduto);
    FrmManComplemento.ShowModal;
  finally
    FrmManComplemento.Release;
  end;
end;

procedure TFrmManProdutoComplemento.CarregarDadosComplemento;
var
  vComplemento: TComplemento;
begin
  edtDescricaoComplemento.Clear;
  edtStatus.Clear;
  edtValor.Clear;

  if not(DMProduto.fdqryTB_PROD_COMPLEMENTOPCO_COMPLEMENTO.AsInteger > 0) then
    Exit;
  vComplemento := UClassComplemento.RetornaDadosComplemento(DMProduto.fdqryTB_PROD_COMPLEMENTOPCO_COMPLEMENTO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'E') then
    begin
      if not(vComplemento.ComId > 0) then
      begin
        DMProduto.fdqryTB_PROD_COMPLEMENTOPCO_COMPLEMENTO.Clear;
        dbedtPCO_COMPLEMENTO.SetFocus;
        raise Exception.Create('Complemento informado não Existe');
      end;
      if (vComplemento.ComStatus = 'I') then
      begin
        DMProduto.fdqryTB_PROD_COMPLEMENTOPCO_COMPLEMENTO.Clear;
        dbedtPCO_COMPLEMENTO.SetFocus;
        raise Exception.Create('Complemento com Status INATIVO não pode ser informado.');
      end;
      edtDescricaoComplemento.Text := vComplemento.ComDescricao;
      edtStatus.Text := TGlobal.GetInstance.iif(vComplemento.ComStatus = 'A', 'ADICIONAR', 'RETIRAR');
      edtValor.Value := vComplemento.ComValor;
    end;
  finally
    FreeAndNil(vComplemento);
  end;
end;

procedure TFrmManProdutoComplemento.dbedtPCO_COMPLEMENTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassComplemento.RetornarQueryPesquisa, 600, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Complementos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProduto.fdqryTB_PROD_COMPLEMENTOPCO_COMPLEMENTO.AsInteger := DMComplemento.fdqryPESQUISA_COMPLEMENTOCOM_ID.AsInteger;
        CarregarDadosComplemento;
      end
      else
        dbedtPCO_COMPLEMENTO.SetFocus;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoComplemento.dbedtPCO_COMPLEMENTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosComplemento;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoComplemento.dbedtPCO_COMPLEMENTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtPCO_COMPLEMENTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtPCO_COMPLEMENTOButtonClick(Sender);
end;

procedure TFrmManProdutoComplemento.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.IniciarCadastroProdComplemento(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMProduto.fdqryTB_PROD_COMPLEMENTOPCO_COMPLEMENTO.AsInteger;
    CarregarDadosComplemento;
    if (Acao = 'I') or (Acao = 'A') then
      dbedtPCO_COMPLEMENTO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManProdutoComplemento.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'COMPLEMENTO', DMProduto.fdqryTB_PROD_COMPLEMENTOPCO_COMPLEMENTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPCO_COMPLEMENTO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
