unit URelTemporario;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxGridCustomView, cxGrid;

type
  TFrmRelPadrao1 = class(TFrmRelPadrao)
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    fdmVenda: TFDMemTable;
    dsVenda: TDataSource;
    fdqryVendavenda_data: TDateField;
    fdqryVendavenda_id: TIntegerField;
    cxgrdbclmnCadastroDBTableView1venda_data: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1venda_id: TcxGridDBColumn;
    cxgrdCadastro1: TcxGrid;
    cxgrdbtblvwCadastroDBTableView11: TcxGridDBTableView;
    cxgrdbclmn: TcxGridDBColumn;
    cxgrdbclmn1: TcxGridDBColumn;
    cxgrdlvlCadastroLevel11: TcxGridLevel;
    fdmpro: TFDMemTable;
    dsProd: TDataSource;
    fdqry_venda_id: TIntegerField;
    fdqry_codigo: TIntegerField;
    fdqry_descricao: TStringField;
    cxgrdbclmnCadastroDBTableView11prod_venda_id: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView11prod_codigo: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView11prod_descricao: TcxGridDBColumn;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxgrdCadastro11: TcxGrid;
    cxgrdbtblvwCadastroDBTableView111: TcxGridDBTableView;
    cxgrdbclmn2: TcxGridDBColumn;
    cxgrdbclmn3: TcxGridDBColumn;
    cxgrdbclmn4: TcxGridDBColumn;
    cxgrdbclmn5: TcxGridDBColumn;
    cxgrdbclmn6: TcxGridDBColumn;
    cxgrdlvlCadastroLevel111: TcxGridLevel;
    dsRec: TDataSource;
    fdmRec: TFDMemTable;
    dsPag: TDataSource;
    fdmPag: TFDMemTable;
    fdqry2: TIntegerField;
    fdqry3: TIntegerField;
    fdqry_descricao2: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRelPadrao1: TFrmRelPadrao1;

implementation

{$R *.dfm}

end.
