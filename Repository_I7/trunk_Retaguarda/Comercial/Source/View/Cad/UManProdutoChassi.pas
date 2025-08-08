unit UManProdutoChassi;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer,
  cxDBLookupComboBox, JvCombobox,
  JvDBCombobox, cxTextEdit, cxDBEdit, UDMProdCor, UDMProduto, UClassProduto,
  UClassGlobal, UManProdCor, UntPesquisar, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, JvExStdCtrls, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray;

type
  TFrmManProdutoChassi = class(TFrmManPadrao)
    grpProduto: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    dbedtPVCH_PRODUTO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    grpChassi: TGroupBox;
    Label26: TLabel;
    Label27: TLabel;
    Label32: TLabel;
    Label34: TLabel;
    Label38: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    dbedtPVCH_CHASSI: TcxDBTextEdit;
    dbedtPVCH_ANO_FABRICACAO: TcxDBTextEdit;
    dbedtPVCH_SERIE: TcxDBTextEdit;
    dbedtPVCH_NUMERO_MOTOR: TcxDBTextEdit;
    dbcbbPVCH_COR_DENATRAN: TJvDBComboBox;
    dbedtPVCH_ANO_MODELO: TcxDBTextEdit;
    dbedtPVCH_COR_MONTADORA: TcxDBTextEdit;
    dbedtPVCH_COR_DESCRICAO: TcxDBTextEdit;
    dbcbbPVCH_CONDICAO_CHASSI: TJvDBComboBox;
    dbcbbPVCH_TIPO_PINTURA: TJvDBComboBox;
    dbcbbPVCH_PROD_COR: TcxDBLookupComboBox;
    btnAlterarCor: TSpeedButton;
    btnIncluirCor: TSpeedButton;
    btnPesquisarCor: TSpeedButton;
    lbl1: TLabel;
    dbcbbPVCH_STATUS: TJvDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnIncluirCorClick(Sender: TObject);
    procedure btnPesquisarCorClick(Sender: TObject);
    procedure btnAlterarCorClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela();
  public
    { Public declarations }
  end;

var
  FrmManProdutoChassi: TFrmManProdutoChassi;

implementation

{$R *.dfm}

procedure TFrmManProdutoChassi.AjustarControleTela;
begin
  dbcbbPVCH_PROD_COR.Enabled := (Acao = 'I');
  btnIncluirCor.Enabled      := (Acao = 'I');
  btnAlterarCor.Enabled      := (Acao = 'I');
  btnPesquisarCor.Enabled    := (Acao = 'I');
  dbedtPVCH_CHASSI.Enabled   := (Acao = 'I');
  pnlDados.Enabled := (Acao = 'I') or (Acao = 'A');
  if (Acao = 'I') then
    dbcbbPVCH_PROD_COR.SetFocus
  else
  if (Acao = 'A') then
    dbcbbPVCH_CONDICAO_CHASSI.SetFocus
  else
  if (Acao = 'B') then
    Self.Caption := Self.Caption + ' - BAIXAR'
end;

procedure TFrmManProdutoChassi.btnAlterarCorClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PROD_COR.AsInteger > 0))then
      Exit;
    vAberturaLigacao.pInteger01 := DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PROD_COR.AsInteger;
    try
      FrmManProdCor := TFrmManProdCor.Create(Self, 'A', vAberturaLigacao);
      FrmManProdCor.ShowModal;
    finally
      FrmManProdCor.Release;
    end;
    DMProdCor.fdqryPESQUISA_COR.Refresh;
  finally
    dbcbbPVCH_PROD_COR.SetFocus;
  end;
end;

procedure TFrmManProdutoChassi.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Chassi do Veículo?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroProdChassi('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoChassi.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Chassi do Veículo?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'B')and (MessageDlg('Deseja Baixar o Chassi do Veículo?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroProdChassi('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoChassi.btnIncluirCorClick(Sender: TObject);
var
  vAberturaCor: TParametro;
begin
  inherited;
  vAberturaCor.pInteger01 := 0;
  try
    FrmManProdCor := TFrmManProdCor.Create(Self, 'I', vAberturaCor);
    FrmManProdCor.ShowModal;
  finally
    FrmManProdCor.Release;
  end;
  // Refresh Cor Incluído ficar Acessivel no Produto
  DMProdCor.fdqryPESQUISA_COR.Refresh;
end;

procedure TFrmManProdutoChassi.btnPesquisarCorClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdCor.fdqryPESQUISA_COR, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Cores de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PROD_COR.AsInteger := DMProdCor.fdqryPESQUISA_CORPCOR_ID.AsInteger;
      dbcbbPVCH_PROD_COR.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManProdutoChassi.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.IniciarCadastroProdChassi(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PRODUTO.AsInteger;
    ParametroAbertura.pString01  := DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_CHASSI.AsString;
    AjustarControleTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManProdutoChassi.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'COR', dbcbbPVCH_PROD_COR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPVCH_PROD_COR.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CHASSI', dbedtPVCH_CHASSI.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPVCH_CHASSI.SetFocus;
    Result := False;
    Exit;
  end;
  if ((Acao = 'I') and (UClassProduto.VeriicarExistenciaChassi(mensagem, DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_CHASSI.AsString, EmptyStr)))
  then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPVCH_CHASSI.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'SERIE', dbedtPVCH_SERIE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPVCH_SERIE.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO MOTOR', dbedtPVCH_NUMERO_MOTOR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPVCH_NUMERO_MOTOR.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ANO FABRICAÇÃO', dbedtPVCH_ANO_FABRICACAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPVCH_ANO_FABRICACAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ANO MODELO', dbedtPVCH_ANO_MODELO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPVCH_ANO_MODELO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO PINTURA', dbcbbPVCH_TIPO_PINTURA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPVCH_TIPO_PINTURA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'COR DENATRAN', dbcbbPVCH_COR_DENATRAN.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPVCH_COR_DENATRAN.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'COR MONTADORA', dbedtPVCH_COR_MONTADORA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPVCH_COR_MONTADORA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO DA COR', dbedtPVCH_COR_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPVCH_COR_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.


