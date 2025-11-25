unit UManImpressorasSistema;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Printers;

type
  TfrmManImpressorasSistema = class(TFrmManPadrao)
    grpImpressora: TGroupBox;
    cbbImpressora: TComboBox;
    grpModelo: TGroupBox;
    cbbModelo: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManImpressorasSistema: TfrmManImpressorasSistema;
  vImpWindows, vModelo: Integer;
  vImpressora: string;

implementation

uses
  UClassGlobal;

{$R *.dfm}

procedure TfrmManImpressorasSistema.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.ModalResult := mrCancel;
end;

procedure TfrmManImpressorasSistema.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  vModelo := cbbModelo.ItemIndex;
  vImpressora := cbbImpressora.Text;
  TGlobal.GetInstance.PosPrinterGravarImpPadrao(vModelo, vImpressora);
  TGlobal.GetInstance.PosPrinterLerImpPadrao;
  Self.ModalResult := mrok;
end;

procedure TfrmManImpressorasSistema.FormCreate(Sender: TObject);
begin
  inherited;
  //Alimento os modelos da Impressora
  cbbModelo.Items.Add('TEXTO');
  cbbModelo.Items.Add('EPSON');
  cbbModelo.Items.Add('BEMATECH');
  cbbModelo.Items.Add('DARUMA');
  cbbModelo.Items.Add('ELGIN');
  cbbModelo.Items.Add('DIEBOLD');
  //Busco as impressoras do sistema
  For vImpWindows := 0 to Printer.Printers.Count-1 do
    cbbImpressora.Items.Add(Printer.Printers[vImpWindows]);
end;

procedure TfrmManImpressorasSistema.FormShow(Sender: TObject);
begin
  inherited;
  TGlobal.GetInstance.PosPrinterLerImpPadrao;
  cbbModelo.ItemIndex := TGlobal.GetInstance.ImpModeloPosPrinter;
  cbbImpressora.Text := TGlobal.GetInstance.ImpPadraoPosPrinter;
  cbbModelo.SetFocus;
end;

end.
