unit UnitfrmNovaPastaRel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, ComCtrls, cxGraphics, cxLookAndFeels,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxButtons,
  ACBrBase, ACBrEnterTab, cxControls, cxContainer, cxEdit, cxCheckBox;

type
  TfrmNovaPastaRel = class(TForm)
    pnlDadosPrincipais: TPanel;
    lbl_nome: TLabel;
    lbl_descricao: TLabel;
    edt_nome: TEdit;
    edt_descricao: TEdit;
    pnlControles: TPanel;
    btnCancelar: TcxButton;
    btnSalvar: TcxButton;
    ACBrEnterTab1: TACBrEnterTab;
    chkInvisivel: TcxCheckBox;
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    CodigoForm, TagNovaPasta: integer;
    Node:TTreeNode;
  end;

var
  frmNovaPastaRel: TfrmNovaPastaRel;


implementation

uses UnitfrmGeradorRelatorio;

{$R *.dfm}

procedure TfrmNovaPastaRel.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TfrmNovaPastaRel.btnSalvarClick(Sender: TObject);
begin
  //  case CodigoForm of
//    1:begin
//      frmGeradorRelatorio.Tree_PastaRelatorio.InsereConta(inttostr(TagNovaPasta),'12',edt_nome.Text,edt_descricao.text);
//      frmGeradorRelatorio.ModificouRelatorios := true;
//    end;
//    2:begin
//      PastaMae := frmGeradorRelatorio.Tree_PastaRelatorio.PegaCdPasta(frmGeradorRelatorio.Tree_PastaRelatorio.selected);
//      frmGeradorRelatorio.Tree_PastaRelatorio.InsereConta(inttostr(TagNovaPasta),PastaMae,edt_nome.Text,edt_descricao.text);
//      frmGeradorRelatorio.ModificouRelatorios := true;
//    end;
//    3:begin
//      frmGeradorRelatorio.Tree_PastaRelatorio.RenomeiaConta(frmGeradorRelatorio.Tree_PastaRelatorio.Selected,edt_nome.text,edt_descricao.text);
//      frmGeradorRelatorio.ModificouRelatorios := true;
//    end;
//  end;
  if (edt_nome.Text = '') then
  begin
    MessageDlg('Informe o Nome da Pasta!', mtWarning, [mbOK], 0);
    edt_nome.SetFocus;
    abort;
  end;
  ModalResult := mrOk;
end;

procedure TfrmNovaPastaRel.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = vk_ESCAPE) then
    btnCancelar.Click
  else
  if (key = vk_F12) then
    btnSalvar.Click;
end;

end.
