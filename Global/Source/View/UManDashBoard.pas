unit UManDashboard;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinsDefaultPainters,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls,
  cxButtons, Vcl.ComCtrls, Vcl.ExtCtrls, cxControls, cxContainer, cxEdit,
  dxLayoutControlAdapters, dxLayoutcxEditAdapters, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalc, cxDBEdit, dxLayoutContainer, cxCheckBox, JvExStdCtrls,
  JvCombobox, JvDBCombobox, dxLayoutControl, dxLayoutLookAndFeels, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxImage, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.Buttons, cxGridLevel, cxGridViewLayoutContainer,
  cxGridLayoutView, cxGridDBLayoutView, cxGridCustomLayoutView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid;

type
  TFrmManDashboard = class(TFrmManPadrao)
    dxLayoutControl1: TdxLayoutControl;
    dbcbbDSH_TIPO_FILTRO_REC: TJvDBComboBox;
    dbchkDSH_PADRAO: TcxDBCheckBox;
    dxLayoutControl1Group_Root: TdxLayoutGroup;
    dxLayoutControl1Item8: TdxLayoutItem;
    dxLayoutControl1Item12: TdxLayoutItem;
    dxLayoutGroup1: TdxLayoutGroup;
    dxLayoutItem1: TdxLayoutItem;
    DSH_VALOR_FILTRO_RECDSH_VALOR_FILTRO_REC: TcxDBCalcEdit;
    DSH_VALOR_FILTRO_RECDSH_VALOR_FILTRO_FAT: TcxDBCalcEdit;
    DSH_VALOR_FILTRO_RECDSH_VALOR_FILTRO_PAG: TcxDBCalcEdit;
    dxLayoutItem10: TdxLayoutItem;
    dxLayoutItem9: TdxLayoutItem;
    dxLayoutItem2: TdxLayoutItem;
    dbcbbDSH_TIPO_FILTRO_FAT: TJvDBComboBox;
    dxLayoutItem3: TdxLayoutItem;
    dbcbbDSH_TIPO_FILTRO_PAG: TJvDBComboBox;
    dxLayoutGroup2: TdxLayoutGroup;
    dxLayoutGroup3: TdxLayoutGroup;
    dxLayoutGroup4: TdxLayoutGroup;
    dxLayoutItem4: TdxLayoutItem;
    dbchkDSH_ABERTO: TcxDBCheckBox;
    dxLayoutLookAndFeelList1: TdxLayoutLookAndFeelList;
    dxLayoutCxLookAndFeel1: TdxLayoutCxLookAndFeel;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbchkDSH_PADRAOExit(Sender: TObject);
  private
    { Private declarations }
    procedure DefinirPadrao;
  public
    { Public declarations }
  end;

var
  FrmManDashboard: TFrmManDashboard;

implementation

{$R *.dfm}

uses UDMDashBoard, UClassDashboard, UClassGlobal;

procedure TFrmManDashboard.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração do Dashboard?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassDashBoard.FinalizarCadastroConf('CAN');
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDashboard.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração do Dashboard?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassDashBoard.FinalizarCadastroConf('CON');
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDashboard.dbchkDSH_PADRAOExit(Sender: TObject);
begin
  inherited;
  if (dbchkDSH_PADRAO.Checked) then
  begin
    DefinirPadrao;
  end;
end;

procedure TFrmManDashboard.DefinirPadrao;
var
  vPadrao: Integer;
begin
  vPadrao := UClassDashboard.RetornarDashboardPadrao;
  try
    // Se encontrou uma natureza padrao e ela não for a que esta sendo editada altera a natureza encontrada
    if (vPadrao > 0) and (vPadrao <> DMDashBoard.fdqryTB_DASH_BOARDDSH_USUARIO.AsInteger)then
    begin
     if ((MessageDlg('O Dashboard do usuário: ' + IntToStr(vPadrao) + sLineBreak +
                     ' já está definida como padrão.' + sLineBreak +
                     'Tem certeza que deseja alterar o Dashboard padrão?', mtConfirmation, mbYesNo, 0) = mrNo))
     then
     begin
       dbchkDSH_PADRAO.Checked := False;
       Exit;
     end;
     // Desmarca NatOp Padrao encontrada
     UClassDashboard.AlterarDashboardPadrao(DMDashBoard.fdqryTB_DASH_BOARDDSH_USUARIO.AsInteger);
    end;
  finally;
  end;
end;

procedure TFrmManDashboard.FormShow(Sender: TObject);
begin
  inherited;
  btnSalvar.Visible := True;
  btnCancelar.Visible := True;
  btnProximo.Left := 0;
  try
    UClassDashBoard.IniciarCadastroConf();
    dbcbbDSH_TIPO_FILTRO_REC.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end
end;

end.
