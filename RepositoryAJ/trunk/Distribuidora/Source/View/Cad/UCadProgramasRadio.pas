unit UCadProgramasRadio;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, dxSkinsCore, dxSkinBasic,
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
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Vcl.Menus, cxControls, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, dxBarBuiltInMenu, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, ACBrBase, ACBrEnterTab,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ExtCtrls, System.ImageList,
  Vcl.ImgList, cxImageList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu,
  cxGridPopupMenu, Vcl.AppEvnts, cxClasses, Vcl.ToolWin, Vcl.ActnMan,
  Vcl.ActnCtrls, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, Vcl.Buttons, cxButtons,
  cxImageComboBox, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls;

type
  TfrmCadProgramasRadio = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1GRR_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1GRR_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1GRR_HOR_INI: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1GRR_HOR_FIN: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1GRR_RESPONSAVEL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1GRR_STATUS: TcxGridDBColumn;
    actnmngrLegenda: TActionManager;
    actTodos: TAction;
    actAtivo: TAction;
    actInativo: TAction;
    cxgrdbclmnCadastroDBTableView1GRR_SEGUNDA_FEIRA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1GRR_TERCA_FEIRA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1GRR_QUARTA_FEIRA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1GRR_QUINTA_FEIRA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1GRR_SEXTA_FEIRA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1GRR_SABADO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1GRR_DOMINGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1GRR_JINGLE: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure actAtivoExecute(Sender: TObject);
    procedure actInativoExecute(Sender: TObject);
    procedure actTodosExecute(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadProgramasRadio: TfrmCadProgramasRadio;

implementation

uses
  UDMProgramasRadio, UClassProgramasRadio, UClassRegistroUtilizado, UManProgramasRadio, UDMBase;

{$R *.dfm}

procedure TfrmCadProgramasRadio.AbrirFormularioManutencao;
begin
  if (DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PROGRAMACAO DA RADIO', DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIOGRR_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('PROGRAMACAO DA RADIO', DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIOGRR_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIOGRR_ID.AsInteger;
    frmManProgramasRadio := TfrmManProgramasRadio.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManProgramasRadio.ShowModal;
  finally
    frmManProgramasRadio.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PROGRAMACAO DA RADIO', DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIOGRR_ID.AsString);
  end;
  DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIO.Refresh;
end;

procedure TfrmCadProgramasRadio.actAtivoExecute(Sender: TObject);
begin
  inherited;
////
end;

procedure TfrmCadProgramasRadio.actInativoExecute(Sender: TObject);
begin
  inherited;
////
end;

procedure TfrmCadProgramasRadio.actTodosExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TfrmCadProgramasRadio.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadProgramasRadio.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadProgramasRadio.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadProgramasRadio.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassProgramasRadio.FecharQueryLista();
  DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIO.SQL.Text := SqlPadrao;
end;

procedure TfrmCadProgramasRadio.FormShow(Sender: TObject);
begin

  vAction:='act_Cad_Programas_Radio';
  inherited;

  // Guarda Sql Query
  SqlPadrao := DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassProgramasRadio.FecharQueryLista;
  UClassProgramasRadio.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
