unit UManFormula;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBasic, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, Vcl.Menus, cxContainer, cxEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxImage, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  dxLayoutLookAndFeels, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxGridLevel, dxLayoutContainer,
  cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit, Vcl.StdCtrls,
  cxButtons, dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls, JvExStdCtrls,
  JvCombobox, JvDBCombobox, cxDBEdit, cxMemo, Vcl.Grids, Vcl.DBGrids,

  UClassFormula, dxUIAClasses, Vcl.Buttons;

type
  TFrmManFormula = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    Label21: TLabel;
    dbedtFRM_ID: TcxDBTextEdit;
    dbedtFRM_TITULO: TcxDBTextEdit;
    dbcbbFRM_STATUS: TJvDBComboBox;
    grpComandoSQL: TGroupBox;
    dbmmoFRM_FORMULA: TcxDBMemo;
    grpDescricaoDetalhada: TGroupBox;
    dbmmoFRM_DESCRICAO: TcxDBMemo;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    vController: TFormula;
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManFormula: TFrmManFormula;

implementation

{$R *.dfm}

uses UDMFormula, UClassGlobal;

procedure TFrmManFormula.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Fórmula?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    vController.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormula.fdqryTB_FORMULA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFormula.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Fórmula?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if (Acao = 'I') then
      begin
      ParametroAbertura.pInteger01 :=  DMFormula.fdqryTB_FORMULAFRM_ID.AsInteger;
      end;
    vController.FinalizarCadastro('CON', Acao);
    Close;
    ModalResult := mrOK;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormula.fdqryTB_FORMULA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFormula.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMFormula.fdqryTB_FORMULA.Active) then
  begin
    vController.FinalizarCadastro('CAN', Acao);
  end;
end;

procedure TFrmManFormula.FormShow(Sender: TObject);
begin
  vController := TFormula.Create();
  vAction := 'act_Cad_Formula';
  inherited;
  try
    vController.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMFormula.fdqryTB_FORMULAFRM_ID.AsInteger;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtFRM_TITULO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormula.fdqryTB_FORMULA), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManFormula.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TÍTULO', dbedtFRM_TITULO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFRM_TITULO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
