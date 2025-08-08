unit UFrmMotivo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinsDefaultPainters,
  cxControls, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, dxDateRanges, Data.DB, cxDBData, cxColorComboBox, cxContainer,
  cxTextEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.StdCtrls,
  cxButtons, Vcl.ExtCtrls;

type
  TFrmManMotivo = class(TForm)
    pnlControles: TPanel;
    btnConfirmar: TcxButton;
    btnCancelar: TcxButton;
    pnlResultado: TPanel;
    grpResultado: TGroupBox;
    cxgrdPesquisa: TcxGrid;
    cxgrdbtblvwGridDBPesquisa: TcxGridDBTableView;
    cxgrdlvlGridLevelPesquisa: TcxGridLevel;
    grpFiltro: TGroupBox;
    edtPesquisa: TcxTextEdit;
    cxgrdbtblvwGridDBPesquisaCODIGO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaDESCRICAO: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      vCodigoMotivo, vDescricaoMotivo: String;
  end;

var
  FrmManMotivo: TFrmManMotivo;

implementation

{$R *.dfm}

uses UDMPedidoVenda;

procedure TFrmManMotivo.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmManMotivo.btnConfirmarClick(Sender: TObject);
begin
  vCodigoMotivo := DMPedidoVenda.fdmtbMOTIVOSCODIGO.AsString;
  vDescricaoMotivo := DMPedidoVenda.fdmtbMOTIVOSDESCRICAO.AsString;
  ModalResult := mrOk;
end;

procedure TFrmManMotivo.FormCreate(Sender: TObject);
begin
  DMPedidoVenda.fdmtbMOTIVOS.Open;
  DMPedidoVenda.fdmtbMOTIVOS.Append;
  DMPedidoVenda.fdmtbMOTIVOSCODIGO.AsString := '501';
  DMPedidoVenda.fdmtbMOTIVOSDESCRICAO.AsString := 'PROBLEMAS DE SISTEMA';
  DMPedidoVenda.fdmtbMOTIVOS.Post;
  DMPedidoVenda.fdmtbMOTIVOS.Append;
  DMPedidoVenda.fdmtbMOTIVOSCODIGO.AsString := '502';
  DMPedidoVenda.fdmtbMOTIVOSDESCRICAO.AsString := 'PEDIDO EM DUPLICIDADE';
  DMPedidoVenda.fdmtbMOTIVOS.Post;
  DMPedidoVenda.fdmtbMOTIVOS.Append;
  DMPedidoVenda.fdmtbMOTIVOSCODIGO.AsString := '503';
  DMPedidoVenda.fdmtbMOTIVOSDESCRICAO.AsString := 'ITEM INDISPONÍVEL';
  DMPedidoVenda.fdmtbMOTIVOS.Post;
  DMPedidoVenda.fdmtbMOTIVOS.Append;
  DMPedidoVenda.fdmtbMOTIVOSCODIGO.AsString := '504';
  DMPedidoVenda.fdmtbMOTIVOSDESCRICAO.AsString := 'RESTAURANTE SEM MOTOBOY';
  DMPedidoVenda.fdmtbMOTIVOS.Post;
  DMPedidoVenda.fdmtbMOTIVOS.Append;
  DMPedidoVenda.fdmtbMOTIVOSCODIGO.AsString := '505';
  DMPedidoVenda.fdmtbMOTIVOSDESCRICAO.AsString := 'CARDÁPIO DESATUALIZADO';
  DMPedidoVenda.fdmtbMOTIVOS.Post;
  DMPedidoVenda.fdmtbMOTIVOS.Append;
  DMPedidoVenda.fdmtbMOTIVOSCODIGO.AsString := '506';
  DMPedidoVenda.fdmtbMOTIVOSDESCRICAO.AsString := 'PEDIDO FORA DA ÁREA DE ENTREGA';
  DMPedidoVenda.fdmtbMOTIVOS.Post;
  DMPedidoVenda.fdmtbMOTIVOS.Append;
  DMPedidoVenda.fdmtbMOTIVOSCODIGO.AsString := '507';
  DMPedidoVenda.fdmtbMOTIVOSDESCRICAO.AsString := 'CLIENTE GOLPISTA / TROTE';
  DMPedidoVenda.fdmtbMOTIVOS.Post;
  DMPedidoVenda.fdmtbMOTIVOS.Append;
  DMPedidoVenda.fdmtbMOTIVOSCODIGO.AsString := '508';
  DMPedidoVenda.fdmtbMOTIVOSDESCRICAO.AsString := 'FORA DO HORÁRIO DO DELIVERY';
  DMPedidoVenda.fdmtbMOTIVOS.Post;
  DMPedidoVenda.fdmtbMOTIVOS.Append;
  DMPedidoVenda.fdmtbMOTIVOSCODIGO.AsString := '509';
  DMPedidoVenda.fdmtbMOTIVOSDESCRICAO.AsString := 'DIFICULDADES INTERNAS DO RESTAURANTE';
  DMPedidoVenda.fdmtbMOTIVOS.Post;
  DMPedidoVenda.fdmtbMOTIVOS.Append;
  DMPedidoVenda.fdmtbMOTIVOSCODIGO.AsString := '511';
  DMPedidoVenda.fdmtbMOTIVOSDESCRICAO.AsString := 'ÁREA DE RISCO';
  DMPedidoVenda.fdmtbMOTIVOS.Post;
  DMPedidoVenda.fdmtbMOTIVOS.Append;
  DMPedidoVenda.fdmtbMOTIVOSCODIGO.AsString := '512';
  DMPedidoVenda.fdmtbMOTIVOSDESCRICAO.AsString := 'RESTAURANTE ABRIRÁ MAIS TARDE';
  DMPedidoVenda.fdmtbMOTIVOS.Post;
  DMPedidoVenda.fdmtbMOTIVOS.Append;
  DMPedidoVenda.fdmtbMOTIVOSCODIGO.AsString := '513';
  DMPedidoVenda.fdmtbMOTIVOSDESCRICAO.AsString := 'RESTAURANTE FECHOU MAIS CEDO';
  DMPedidoVenda.fdmtbMOTIVOS.Post;
  DMPedidoVenda.fdmtbMOTIVOS.First;
end;

end.
