unit UManPromocaoPorDiaSemana;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Menus, cxContainer, cxEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  Data.DB, cxDBData, cxImage,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxGridLevel, dxLayoutContainer, cxGridViewLayoutContainer, cxGridLayoutView,
  cxGridDBLayoutView, cxGridCustomLayoutView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit,
  Vcl.StdCtrls, cxButtons, dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits, JvDBControls, cxDBEdit, UDMPromocao, UClassProduto,
  UClassGlobal, cxMaskEdit, cxSpinEdit, cxTimeEdit,
  Vcl.Buttons, dxSkinBlack;

type
  TFrmManPromocaoPorDiaSemana = class(TFrmManPadrao)
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    dbtmrPREP_HR_INICIAL: TcxDBTimeEdit;
    dbtmrPROS_HR_FINAL: TcxDBTimeEdit;
    dbcbbPROS_DIA_SEMANA: TJvDBComboBox;
    Label62: TLabel;
    Panel1: TPanel;
    grpProduto: TGroupBox;
    lbl2: TLabel;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    dbcbbPROS_TIPO_PRECO: TJvDBComboBox;
    lbl17: TLabel;
    dbedtPROS_PRECO_VENDA: TJvDBCalcEdit;
    Label9: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela(pSituacao: String);

  public
    { Public declarations }
  end;

var
  FrmManPromocaoPorDiaSemana: TFrmManPromocaoPorDiaSemana;

implementation

uses
  UDMProduto;

{$R *.dfm}

{ TFrmManPromocaoPorDiaSemana }

procedure TFrmManPromocaoPorDiaSemana.AjustarControleTela(pSituacao: String);
var
  vAlterar: Boolean;
begin
  vAlterar := (Acao = 'I') or (Acao = 'A');
  if (pSituacao = 'SHOW') then
  begin
    if (vAlterar) then
      dbcbbPROS_DIA_SEMANA.SetFocus;
  end;
end;

procedure TFrmManPromocaoPorDiaSemana.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da promoção do dia de semana?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;

    UClassProduto.FinalizarCadastroPromocaoSemana('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPromocao.fdqryTB_PROMO_DIA_SEMANA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPromocaoPorDiaSemana.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    if ((Acao = 'E')and (MessageDlg('Deseja excluir a promoção?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
      Exit;

    UClassProduto.FinalizarCadastroPromocaoSemana('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPromocao.fdqryTB_PROMO_DIA_SEMANA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPromocaoPorDiaSemana.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.IniciarCadastroPromocaoSemana(Acao, ParametroAbertura);
    ParametroAbertura.pInteger04 := DMPromocao.fdqryTB_PROMO_DIA_SEMANAPROS_SEQUENCIA.AsInteger;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPromocao.fdqryTB_PROMO_DIA_SEMANA), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManPromocaoPorDiaSemana.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if not(DMPromocao.fdqryTB_PROMO_DIA_SEMANAPROS_HR_FINAL.AsCurrency > 0) then
  begin
    mensagem := ' O campo obrigatório HORA FINAL não foi informado! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbtmrPROS_HR_FINAL.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMPromocao.fdqryTB_PROMO_DIA_SEMANAPROS_HR_INICIAL.AsCurrency > DMPromocao.fdqryTB_PROMO_DIA_SEMANAPROS_HR_FINAL.AsCurrency) then
  begin
    mensagem := ' O campo obrigatório HORA INICIAL não pode ser maior que a HORA FINAL! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbtmrPROS_HR_FINAL.SetFocus;
    Result := False;
    Exit;
  end;
  if not(DMPromocao.fdqryTB_PROMO_DIA_SEMANAPROS_DIA_SEMANA.AsInteger > 0) then
  begin
    mensagem := ' O campo obrigatório DIA DA SEMANA não foi informado! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPROS_DIA_SEMANA.SetFocus;
    Result := False;
    Exit;
  end;
  if (UClassProduto.VerificaSeExistePromocaoEncartePeriodo(DMPromocao.fdqryTB_PROMO_DIA_SEMANAPROS_PRODUTO.AsInteger,
                                                           DMPromocao.fdqryTB_PROMO_DIA_SEMANAPROS_DIA_SEMANA.AsInteger,
                                                           DMPromocao.fdqryTB_PROMO_DIA_SEMANAPROS_HR_INICIAL.AsDateTime,
                                                           DMPromocao.fdqryTB_PROMO_DIA_SEMANAPROS_HR_FINAL.AsDateTime))
  then
  begin
    mensagem := ' PERÍODO informada já existe - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    //dbedtPREQ_QTDE_INI.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
