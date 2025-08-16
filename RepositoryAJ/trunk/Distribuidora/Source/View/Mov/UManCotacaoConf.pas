unit UManCotacaoConf;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinsDefaultPainters,
  Vcl.Menus, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, Data.DB, cxDBData, cxImage,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Vcl.StdCtrls, Vcl.Mask, JvExMask,
  JvToolEdit, JvBaseEdits, JvDBControls, dxLayoutLookAndFeels,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, cxGridLevel, dxLayoutContainer, cxGridViewLayoutContainer,
  cxGridLayoutView, cxGridDBLayoutView, cxGridCustomLayoutView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxTextEdit, cxButtons, dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls,
  cxGroupBox, cxRadioGroup, cxDBEdit, JvBaseDlg, JvSelectDirectory, cxMemo,
  dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxScrollbarAnnotations,
  Vcl.Buttons;

type
  TFrmManCotacaoConf = class(TFrmManPadrao)
    lbl9: TLabel;
    dbedtCOTC_DIAS_LIMITE: TJvDBCalcEdit;
    grp1: TGroupBox;
    lbl45: TLabel;
    dbedtCOTC_DIRETORIO_PLANILHAS: TJvDBComboEdit;
    Label1: TLabel;
    dbedtCOTC_DIRETORIO_PROPOSTAS: TJvDBComboEdit;
    dbrgpCOTC_OPCAO_PADRAO: TcxDBRadioGroup;
    JvSelectDirectory1: TJvSelectDirectory;
    grpEmail: TGroupBox;
    lbl7: TLabel;
    lbl6: TLabel;
    dbedtCOTC_ASSUNTO: TcxDBTextEdit;
    dbmmoCOTC_MESNAGEM: TcxDBMemo;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtCOTC_DIRETORIO_PLANILHASButtonClick(Sender: TObject);
    procedure dbedtCOTC_DIRETORIO_PROPOSTASButtonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManCotacaoConf: TFrmManCotacaoConf;

implementation

{$R *.dfm}

uses UDMCotacao, UClassCotacaoConf, UClassGlobal, UDMBase;

procedure TFrmManCotacaoConf.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração da Cotação?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    TCotacaoConf.FinalizarCadastro('CAN');
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacaoConf.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração da Cotação?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    TCotacaoConf.FinalizarCadastro('CON');
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacaoConf.dbedtCOTC_DIRETORIO_PLANILHASButtonClick(
  Sender: TObject);
begin
  inherited;
  JvSelectDirectory1.InitialDir := ExtractFileDir(Application.ExeName);
  if (JvSelectDirectory1.Execute) then
    DMCotacao.fdqryTB_COTACAO_CONFCOTC_DIRETORIO_PLANILHAS.AsString := JvSelectDirectory1.Directory;
end;

procedure TFrmManCotacaoConf.dbedtCOTC_DIRETORIO_PROPOSTASButtonClick(
  Sender: TObject);
begin
  inherited;
  JvSelectDirectory1.InitialDir := ExtractFileDir(Application.ExeName);
  if (JvSelectDirectory1.Execute) then
    DMCotacao.fdqryTB_COTACAO_CONFCOTC_DIRETORIO_PROPOSTAS.AsString := JvSelectDirectory1.Directory;
end;

procedure TFrmManCotacaoConf.FormShow(Sender: TObject);
begin
  inherited;
  try
    //btnSalvar.Visible := True;
    btnCancelar.Visible := True;
    TCotacaoConf.IniciarCadastro();
    dbedtCOTC_DIAS_LIMITE.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
