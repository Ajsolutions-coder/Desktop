unit UManPDVNovo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,
  JvExStdCtrls, JvEdit, Vcl.VirtualImage, Vcl.WinXPanels, dxGDIPlusClasses,
  Vcl.ComCtrls;

type
  TForm1 = class(TForm)
    pgcManutencao: TPageControl;
    tsVenda: TTabSheet;
    pFundo: TPanel;
    pHeader: TPanel;
    lblHeaderVersao: TLabel;
    lblHeaderHorario: TLabel;
    pLateralPdv: TPanel;
    pFundoPdvImagens: TPanel;
    pFundoImagemProduto: TPanel;
    imgProduto: TImage;
    pFundoInformacoes: TPanel;
    lblNomeEmpresa: TLabel;
    lblOperador: TLabel;
    lblOperadorNome: TLabel;
    lblCaixa: TLabel;
    lblCaixaInfo: TLabel;
    shpDiv: TShape;
    pFundoItens: TPanel;
    cpItens: TCardPanel;
    cdItens_Vazio: TCard;
    cdItens_Dados: TCard;
    pFooterItens: TPanel;
    lblFooterItensDescontoDesc: TLabel;
    lblFooterItensDesconto: TLabel;
    lblFooterItensValorTotalDesc: TLabel;
    lblFooterItensValorTotal: TLabel;
    pQtdeItemFooter: TPanel;
    lblFooterItensQtdeTotalDesc: TLabel;
    shpDiv1: TShape;
    lblFooterItensQtdeTotal: TLabel;
    pFundoGridItens: TPanel;
    pFundoBusca: TPanel;
    imgBtnBuscar: TVirtualImage;
    pFundoMultiplicacao: TPanel;
    shpDiv2: TShape;
    lblMultiplicacaoItem: TLabel;
    edtQtde: TJvEdit;
    edtProdutoID: TJvEdit;
    cpItemsGrid: TCardPanel;
    cdItemsGrid_Vazio: TCard;
    imgVazioItens: TImage;
    cdItemsGrid_Dados: TCard;
    pHeaderGridItems: TPanel;
    lblHeaderItemsSequencia: TLabel;
    lblHeaderItemsCodigo: TLabel;
    lblHeaderItemsValorUnitario: TLabel;
    lblHeaderItemsQuantidade: TLabel;
    lblHeaderItemsDesconto: TLabel;
    lblHeaderItemsValorTotal: TLabel;
    shpDiv3: TShape;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

end.
