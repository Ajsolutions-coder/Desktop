unit UManImpressora;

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
  Vcl.ComCtrls, Vcl.ExtCtrls, cxControls, cxContainer, cxEdit, JvExStdCtrls,
  JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls,
  cxTextEdit, cxDBEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxLayoutContainer,
  dxLayoutControl, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxImage, cxGridLevel,
  cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, Vcl.Buttons;

type
  TFrmManImpressora = class(TFrmManPadrao)
    dbedtIMP_ID: TcxDBTextEdit;
    dbedtIMP_CAMINHO: TJvDBComboEdit;
    dbcbbIMP_STATUS: TJvDBComboBox;
    dbedtIMP_DESCRICAO: TcxDBTextEdit;
    Label3: TLabel;
    lbl37: TLabel;
    Label2: TLabel;
    Label1: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtIMP_CAMINHOButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManImpressora: TFrmManImpressora;

implementation

{$R *.dfm}

uses UDMImpressora, UClassImpressoras, UClassGlobal, UManPesquisaImpressora,
  UDMBase;

procedure TFrmManImpressora.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+ iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Impressora?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassImpressoras.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMImpressora.fdqryTB_IMPRESSORA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManImpressora.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Impressora?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassImpressoras.FinalizarCadastro('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMImpressora.fdqryTB_IMPRESSORA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManImpressora.dbedtIMP_CAMINHOButtonClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManPesquisaImpressora, FrmManPesquisaImpressora);
  try
    if (FrmManPesquisaImpressora.ShowModal = mrOk) then
      DMImpressora.fdqryTB_IMPRESSORAIMP_CAMINHO.AsString := FrmManPesquisaImpressora.fdmtbImpressorasIMP_NOME.AsString;
  finally
    FreeAndNil(FrmManPesquisaImpressora);
  end;
end;

procedure TFrmManImpressora.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (DMImpressora.fdqryTB_IMPRESSORA.Active) then
  begin
    UClassImpressoras.FinalizarCadastro('CAN', Acao);
  end;
end;

procedure TFrmManImpressora.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Impressora';
  inherited;
  try
    UClassImpressoras.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMImpressora.fdqryTB_IMPRESSORAIMP_ID.AsInteger;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtIMP_DESCRICAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMImpressora.fdqryTB_IMPRESSORA), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManImpressora.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtIMP_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtIMP_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
