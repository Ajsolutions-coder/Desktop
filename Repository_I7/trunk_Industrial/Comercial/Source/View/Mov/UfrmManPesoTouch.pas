unit UfrmManPesoTouch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, Vcl.ExtCtrls,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalc, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits;

type
  TfrmManPesoTouch = class(TFrmManPadrao)
    pnlFoto: TPanel;
    imgFoto: TImage;
    pnlDescricao: TPanel;
    lblDescricao: TLabel;
    btnBuscaPeso: TBitBtn;
    lblPeso: TLabel;
    edtPeso: TJvCalcEdit;
    procedure btnBuscaPesoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtPesoChange(Sender: TObject);
    procedure edtPesoExit(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControleTela;
    function LerPesoBalanca(): Boolean;
  public
    { Public declarations }
    var
      vPesoTouch: string;
  end;

var
  frmManPesoTouch: TfrmManPesoTouch;
  vPodeFechar: Boolean;

implementation

uses
  UDMOrcamento, UClassGlobal, UClassProduto;

{$R *.dfm}

{ TfrmManPesoTouch }

procedure TfrmManPesoTouch.AjustarControleTela;
var
  vArqImagem, vSemFoto: String;
  vObjProduto: TProduto;
begin
    vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString +
                  '\' +
                  DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_FOTO.AsString;

  vSemFoto := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString + '/SemFoto.Jpg';

  if FileExists(vArqImagem) then
    imgFoto.Picture.LoadFromFile(vArqImagem)
  else
    imgFoto.Picture.LoadFromFile(vSemfoto);

  lblDescricao.Caption := DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_DESCRICAO.AsString;

  Self.btnConfirmar.Enabled := False;
end;

procedure TfrmManPesoTouch.btnBuscaPesoClick(Sender: TObject);
begin
  inherited;
  if not(LerPesoBalanca) then
  begin
    Exit;
  end;
  //keybd_event(VK_F12, 0, 0, 0);
end;

procedure TfrmManPesoTouch.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TfrmManPesoTouch.btnConfirmarClick(Sender: TObject);
begin
  ModalResult := mrOk;
  vPodeFechar := True;
end;

procedure TfrmManPesoTouch.edtPesoChange(Sender: TObject);
begin
  inherited;
  if (edtPeso.Value > 0) then
  begin
    btnConfirmar.Enabled := True;
    lblPeso.Caption := ' X ' +
                       FormatCurr('##,##0.00', DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_PRECO_VENDA.AsCurrency) +
                       ' = ' +
                       FormatCurr('##,##0.00', edtPeso.Value * DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_PRECO_VENDA.AsCurrency);

  end
  else
  begin
    lblPeso.Caption := 'Digite o peso!';
    btnConfirmar.Enabled := False;
  end;
end;

procedure TfrmManPesoTouch.edtPesoExit(Sender: TObject);
begin
  inherited;
  vPesoTouch := edtPeso.Text;
end;

procedure TfrmManPesoTouch.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TfrmManPesoTouch.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F6) then
  begin
    btnBuscaPesoClick(Sender);
    Exit;
  end;
  // Aborto o cancelamento
  if (Key = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
    vPodeFechar := True;
    Exit;
  end;
  // Aborto o cancelamento
  if (Key = VK_F12) then
  begin
    ModalResult := mrOk;
    vPodeFechar := True;
  end;
end;

procedure TfrmManPesoTouch.FormShow(Sender: TObject);
begin
  vPodeFechar := False;
  AjustarControleTela;
  btnBuscaPesoClick(Sender);
end;

function TfrmManPesoTouch.LerPesoBalanca: Boolean;
var
  vRetornoBal, vTimeOut: Integer;
  cRetorno : String;
  Peso, vTotalBalanca: Double;
begin
  if (DMOrcamento.fdqryTB_ECFECF_BAL_MODELO.AsInteger > 0) then
  begin
    //Se houver conexão aberta, Fecha a conexão
    if DMOrcamento.ECFBuscaPeso.Ativo then
      DMOrcamento.ECFBuscaPeso.Desativar;
    {Conecta com a balança}
    try
      Result := False;
      DMOrcamento.ECFBuscaPeso.Ativar;
      vTimeOut := 2000;
      Peso := DMOrcamento.ECFBuscaPeso.LePeso(vTimeOut);
      cRetorno := FormatFloat('##0.000', Peso);
      vRetornoBal := Trunc(DMOrcamento.ECFBuscaPeso.UltimoPesoLido);
      case vRetornoBal of
        -1 : lblPeso.Caption := 'Peso Instável!' ;
        -2 : lblPeso.Caption := 'Peso Negativo!' ;
       -10 : lblPeso.Caption := 'Sobrepeso!' ;
      end;

      if (Peso > 0) then
      begin
        Result := True;
        vPesoTouch := cRetorno;
        edtPeso.Value := Peso;
        vTotalBalanca := TGlobal.GetInstance.Arredondar(Peso * DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_PRECO_VENDA.AsCurrency, 2);
        lblPeso.Caption := ' X ' +
                           FormatCurr('##,##0.00', DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_PRECO_VENDA.AsCurrency) +
                           ' = ' +
                           FormatCurr('##,##0.00', vTotalBalanca);
        btnConfirmar.Enabled := True;
        edtpeso.Enabled := False;
      end;

      DMOrcamento.ECFBuscaPeso.Desativar;
    except
      on E : Exception do
      begin
        MessageBox(Handle, PWideChar('Erro ao ler peso' + #13 + E.Message), 'Atenção', MB_ICONEXCLAMATION + MB_OK);
        Exit;
      end;
    end;
  end
  else
  begin
    lblPeso.Caption := 'Digite o peso!';
    edtpeso.SetFocus;
  end;
end;

end.
