unit UCadCardapioAgenda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxLookAndFeels,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxControls, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmCadCardapioAgenda = class(TFrmCadPadrao)
    gridItensDBTableViewCadastroDBTableView1CDPA_ID: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CDPA_HORA_INICIAL: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CDPA_HORA_FINAL: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CDPA_SEGUNDA: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CDPA_TERCA: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CDPA_QUARTA: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CDPA_QUINTA: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CDPA_SEXTA: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CDPA_SABADO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CDPA_DOMINGO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CDPA_FERIADO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CDPA_GRUPO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CDPA_PRODUTO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1PGRU_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCadCardapioAgenda: TfrmCadCardapioAgenda;

implementation

uses
  UDMCardapioAgenda, UManCardapioAgenda, UClassCardapioAgenda;

{$R *.dfm}

end.
