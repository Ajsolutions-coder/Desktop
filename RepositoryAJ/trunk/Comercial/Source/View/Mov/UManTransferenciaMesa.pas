unit UManTransferenciaMesa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxTextEdit, Vcl.StdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  UClassGlobal, cxGroupBox, cxRadioGroup, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxCheckBox, System.StrUtils;

type
  TfrmManTransferenciaMesa = class(TFrmManPadrao)
    pnl1: TPanel;
    pnl2: TPanel;
    grp1: TGroupBox;
    rbComanda: TRadioButton;
    rbMesa: TRadioButton;
    grpOrigem: TcxGroupBox;
    edtMesaOrigem: TcxTextEdit;
    grpDestino: TcxGroupBox;
    edtMesaDestino: TcxTextEdit;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    pnl3: TPanel;
    cxgrdMesa: TcxGrid;
    cxgrdbtblvwMesa: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxgrdComanda: TcxGrid;
    cxgrdbtblvwComanda: TcxGridDBTableView;
    gridItensDBTableViewInventarioDBTableView1ORCI_SELECIONADO: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1ORCI_SEQUENCIAL: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1ORCI_PRODUTO_DIGITADO: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1PRD_ESTOQUE: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1ORCI_VALOR_TOTAL: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1ORC_MESA: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1ORC_COMANDA: TcxGridDBColumn;
    cxgrdlvlSelecao: TcxGridLevel;
    gridItensDBTableView1MesaORC_SELECIONADO: TcxGridDBColumn;
    gridItensDBTableView1MesaORC_ID: TcxGridDBColumn;
    gridItensDBTableView1MesaORC_MESA: TcxGridDBColumn;
    gridItensDBTableView1MesaORC_COMANDA: TcxGridDBColumn;
    gridItensDBTableView1MesaORC_VALOR_TOTAL: TcxGridDBColumn;
    procedure edtMesaOrigemKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtMesaDestinoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure rbComandaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rbMesaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure gridItensDBTableViewInventarioDBTableView1PRD_SELECIONADOPropertiesChange(
      Sender: TObject);
    procedure cxgrdComandaEnter(Sender: TObject);
    procedure rbComandaClick(Sender: TObject);
    procedure rbMesaClick(Sender: TObject);
    procedure gridItensDBTableView1MesaORC_SELECIONADOPropertiesChange(
      Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    procedure VerificaComandaOrigem();
    function VerificaComandaDestino(): Boolean;
    procedure HabilitaDesabilitaGrid(pTipo: string);
  public
    { Public declarations }
  end;

var
  frmManTransferenciaMesa: TfrmManTransferenciaMesa;
  vVenda, vVendaDestino: Integer;
  vExisteComanda: Boolean;
  vAbertura: TParametro;

implementation

uses
  UClassOrcamento, UDMOrcamento;

{$R *.dfm}

procedure TfrmManTransferenciaMesa.AjustarControlesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    vExisteComanda := False;
    btnConfirmar.Enabled := False;
    grpDestino.Enabled := False;
    grpMarcar.Enabled := False;
  end;
end;

procedure TfrmManTransferenciaMesa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManTransferenciaMesa.btnConfirmarClick(Sender: TObject);
var
  registro: TBookmark;
  vOrcamentoAbertura: TParametro;
begin
  inherited;
  try

    if (rbComanda.Checked = True) then
    begin
      if (DMOrcamento.fdqryJUNTAR_COMANDA.State in [dsEdit, dsInsert]) then
        DMOrcamento.fdqryJUNTAR_COMANDA.Post;

      if (VerificaComandaDestino = True) then
      begin
        try
          if (DMOrcamento.fdqryJUNTAR_COMANDA.RecordCount > 0) then
          begin

            registro := DMOrcamento.fdqryJUNTAR_COMANDA.GetBookmark;
            DMOrcamento.fdqryJUNTAR_COMANDA.DisableControls;
            DMOrcamento.fdqryJUNTAR_COMANDA.First;

            while not(DMOrcamento.fdqryJUNTAR_COMANDA.Eof) do
            begin

              if ((vExisteComanda = False) and (vVendaDestino = 0)) then
              begin

                vOrcamentoAbertura.pInteger01 := 0;
                vOrcamentoAbertura.pInteger02 := DMOrcamento.fdqryJUNTAR_COMANDAORC_MESA.AsInteger;
                vOrcamentoAbertura.pInteger03 := StrToInt(edtMesaDestino.Text);
                vOrcamentoAbertura.pInteger04 := DMOrcamento.fdqryJUNTAR_COMANDAORC_VENDEDOR.AsInteger;

                UClassOrcamento.IniciarCadastroTouch('I', vOrcamentoAbertura);
                vVendaDestino := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
                UClassOrcamento.FinalizarCadastro('CON', 'T');
              end;

              if (DMOrcamento.fdqryJUNTAR_COMANDAORCI_SELECIONADO.AsString = 'S') then
              begin

                UClassOrcamento.TransferenciaMesaIncluirProduto(vVenda,
                                                                vVendaDestino,
                                                                StrToInt(edtMesaOrigem.Text),
                                                                StrToInt(edtMesaDestino.Text));

                UClassOrcamento.DeletarItemMesaTransferido(vVenda,
                                                           DMOrcamento.fdqryJUNTAR_COMANDAORCI_SEQUENCIAL.AsInteger);
              end;


              DMOrcamento.fdqryJUNTAR_COMANDA.Next
            end;
          end;
        finally
          if (Registro <> nil) and (DMOrcamento.fdqryJUNTAR_COMANDA.RecordCount > 0) then
          begin
            DMOrcamento.fdqryJUNTAR_COMANDA.GotoBookmark(Registro);
            DMOrcamento.fdqryJUNTAR_COMANDA.FreeBookmark(Registro);
          end;
          DMOrcamento.fdqryJUNTAR_COMANDA.EnableControls;
        end;

        DMOrcamento.fdqryJUNTAR_COMANDA.Refresh;
        UClassOrcamento.CalculaOrcamento(vVenda);
        UClassOrcamento.CalculaOrcamento(vVendaDestino);
      end;
    end
    else
    begin
      try
        registro := DMOrcamento.fdqryJUNTAR_MESA.GetBookmark;
        DMOrcamento.fdqryJUNTAR_MESA.DisableControls;
        DMOrcamento.fdqryJUNTAR_MESA.First;

        while not(DMOrcamento.fdqryJUNTAR_MESA.Eof) do
        begin

          if (DMOrcamento.fdqryJUNTAR_MESAORC_SELECIONADO.AsString = 'S') then
          begin

            UClassOrcamento.TransferirMesas(vVenda,
                                            vVendaDestino,
                                            StrToInt(edtMesaDestino.Text),
                                            'M',
                                            vExisteComanda);
          end;

          DMOrcamento.fdqryJUNTAR_MESA.Next
        end;

      finally
        if (Registro <> nil) and (DMOrcamento.fdqryJUNTAR_MESA.RecordCount > 0) then
        begin
          DMOrcamento.fdqryJUNTAR_MESA.GotoBookmark(Registro);
          DMOrcamento.fdqryJUNTAR_MESA.FreeBookmark(Registro);
        end;
        DMOrcamento.fdqryJUNTAR_MESA.EnableControls;
      end;
    end;
    Self.Close;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManTransferenciaMesa.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassOrcamento.MarcarProdutosTransferencia('N',
                                                IfThen(rbComanda.Checked = True, 'C', 'M'),
                                                vVenda,
                                                StrToInt(edtMesaOrigem.Text));

    if (rbComanda.Checked = True) then
      DMOrcamento.fdqryJUNTAR_COMANDA.Refresh
    else
      DMOrcamento.fdqryJUNTAR_MESA.Refresh;

    btnConfirmar.Enabled := (UClassOrcamento.RetornarQtdeItemTransferecia(vVenda,
                                                                          IfThen(rbComanda.Checked = True, 'C', 'M')) > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTransferenciaMesa.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
      UClassOrcamento.MarcarProdutosTransferencia('S',
                                                  IfThen(rbComanda.Checked = True, 'C', 'M'),
                                                  vVenda,
                                                  StrToInt(edtMesaOrigem.Text));

      if (rbComanda.Checked = True) then
        DMOrcamento.fdqryJUNTAR_COMANDA.Refresh
      else
        DMOrcamento.fdqryJUNTAR_MESA.Refresh;

      btnConfirmar.Enabled := (UClassOrcamento.RetornarQtdeItemTransferecia(vVenda,
                                                                            IfThen(rbComanda.Checked = True, 'C', 'M')) > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTransferenciaMesa.cxgrdComandaEnter(Sender: TObject);
begin
  inherited;
  btnConfirmar.Enabled := (UClassOrcamento.RetornarQtdeItemTransferecia(vVenda,
                                                                        IfThen(rbComanda.Checked = True, 'C', 'M')) > 0);
end;

procedure TfrmManTransferenciaMesa.edtMesaDestinoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_RETURN) then
  begin
    if (rbComanda.Checked = True) then
    begin
      if (DMOrcamento.fdqryJUNTAR_COMANDA.RecordCount > 0) then
      begin
        grpMarcar.Enabled := True;
        cxgrdComanda.SetFocus;
      end;
    end
    else
    begin
      if (DMOrcamento.fdqryJUNTAR_MESA.RecordCount > 0) then
      begin
        grpMarcar.Enabled := True;
        cxgrdMesa.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmManTransferenciaMesa.edtMesaOrigemKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_RETURN) then
  begin
    VerificaComandaOrigem;
    Exit;
  end;
end;

procedure TfrmManTransferenciaMesa.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if (edtMesaOrigem.Text <> EmptyStr) then
  begin
    UClassOrcamento.MarcarProdutosTransferencia('N',
                                                IfThen(rbComanda.Checked = True, 'C', 'M'),
                                                vVenda,
                                                StrToInt(edtMesaOrigem.Text));
  end;
  DMOrcamento.fdqryJUNTAR_COMANDA.Close;
  DMOrcamento.fdqryJUNTAR_MESA.Close;
end;

procedure TfrmManTransferenciaMesa.FormShow(Sender: TObject);
begin
  inherited;
  AjustarControlesTela('SHOW');
  rbComanda.SetFocus;
  edtMesaOrigem.SetFocus;
end;

procedure TfrmManTransferenciaMesa.gridItensDBTableView1MesaORC_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  if (DMOrcamento.fdqryJUNTAR_MESA.Active) then
    DMOrcamento.fdqryJUNTAR_MESA.Post;

  btnConfirmar.Enabled := (UClassOrcamento.RetornarQtdeItemTransferecia(vVenda, 'M') > 0);
end;

procedure TfrmManTransferenciaMesa.gridItensDBTableViewInventarioDBTableView1PRD_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  if (DMOrcamento.fdqryJUNTAR_COMANDA.Active) then
    DMOrcamento.fdqryJUNTAR_COMANDA.Post;

  btnConfirmar.Enabled := (UClassOrcamento.RetornarQtdeItemTransferecia(vVenda, 'C') > 0);
end;

procedure TfrmManTransferenciaMesa.HabilitaDesabilitaGrid(pTipo: string);
begin
  if (pTipo = 'C') then
  begin
    cxgrdComanda.Visible := True;
    cxgrdMesa.Visible := False;
    cxgrdComanda.Align := alClient;
    edtMesaOrigem.Clear;
    edtMesaDestino.Clear;
    DMOrcamento.fdqryJUNTAR_COMANDA.Close;
    //DMOrcamento.fdqryJUNTAR_COMANDA.Refresh;
  end
  else
  begin
    cxgrdComanda.Visible := False;
    cxgrdMesa.Visible := True;
    cxgrdMesa.Align := alClient;
    edtMesaOrigem.Clear;
    edtMesaDestino.Clear;
    DMOrcamento.fdqryJUNTAR_MESA.Close;
    //UClassOrcamento.AbrirQueryJuntaOrigem(-1, 'M');
    //DMOrcamento.fdqryJUNTAR_MESA.Refresh;
  end;
end;

procedure TfrmManTransferenciaMesa.rbComandaClick(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaGrid('C');
end;

procedure TfrmManTransferenciaMesa.rbComandaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
    edtMesaOrigem.SetFocus;
end;

procedure TfrmManTransferenciaMesa.rbMesaClick(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaGrid('M');
end;

procedure TfrmManTransferenciaMesa.rbMesaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
    edtMesaOrigem.SetFocus;
end;

function TfrmManTransferenciaMesa.VerificaComandaDestino: Boolean;
var
  vObjComanda: TComanda;
  vComanda: Integer;
  vMsgComanda: string;
begin
  inherited;
  Result := False;
  if (edtMesaDestino.Text = EmptyStr) then
  begin
    MessageDlg('Digite o número da Mesa/Comanda.', mtError, [mbOK], 0);
    Exit;
  end;

  vObjComanda := UClassOrcamento.RetornaDadosComanda(StrToInt(edtMesaDestino.Text));
  try
    if (vObjComanda.ComNumero = 0) then
    begin
      if (rbComanda.Checked = True) then
        vMsgComanda := sLineBreak + 'Comanda: ' + edtMesaDestino.Text + sLineBreak + sLineBreak + 'não foi encontrada. Verifique.'
      else
        vMsgComanda := sLineBreak + 'Mesa: ' + edtMesaDestino.Text + sLineBreak + sLineBreak + 'não foi encontrada. Verifique.';

      MessageDlg(vMsgComanda, mtWarning, [mbOK], 0);
      edtMesaDestino.Clear;
      edtMesaDestino.SetFocus;
    end
    else
    begin
      //Pego o número da comanda digitada
      vComanda := StrToInt(edtMesaDestino.Text);
      //Verifico se existe a comanda digitada
      vVendaDestino := UClassOrcamento.VerificaSeExisteComanda(StrToInt(edtMesaDestino.Text));
      if (vVendaDestino > 0) then
      begin
        vExisteComanda := True;

        if (rbComanda.Checked = True) then
          vMsgComanda := sLineBreak + 'Comanda: ' + edtMesaDestino.Text + sLineBreak + sLineBreak + 'encontra-se em consumo. Deseja continuar?'
        else
          vMsgComanda := sLineBreak + 'Mesa: ' + edtMesaDestino.Text + sLineBreak + sLineBreak + 'encontra-se em consumo. Deseja continuar?';

        if (MessageDlg(vMsgComanda, mtConfirmation, mbYesNo, 1) = mrNo)
        then
        begin
          Result := False;
          vExisteComanda := False;
          Exit;
        end
        else
          Result := True;
      end
      else
      begin
        if (rbComanda.Checked = True) then
        begin
          vMsgComanda := sLineBreak + 'Comanda: ' + edtMesaDestino.Text + sLineBreak + sLineBreak + 'não encontrada. Deseja abrir?';

          if (MessageDlg(vMsgComanda, mtConfirmation, mbYesNo, 1) = mrNo)
          then
          begin
            Result := False;
            vExisteComanda := False;
            Exit;
          end
          else
            Result := True;
        end;
      end;
    end;
  finally
    FreeAndNil(vObjComanda);
  end;
end;

procedure TfrmManTransferenciaMesa.VerificaComandaOrigem();
var
  vObjComanda: TComanda;
  vComanda: Integer;
  vMsgComanda, pTipo: string;
begin
  inherited;
  vMsgComanda := EmptyStr;
  pTipo := EmptyStr;

  pTipo := IfThen(rbComanda.Checked = True, 'C', 'M');

  if (edtMesaOrigem.Text = EmptyStr) then
  begin
    if (rbComanda.Checked = True) then
      MessageDlg('Digite o número da Comanda.', mtError, [mbOK], 0)
    else
      MessageDlg('Digite o número da Mesa.', mtError, [mbOK], 0);

    Exit;
  end;

  vObjComanda := UClassOrcamento.RetornaDadosComanda(StrToInt(edtMesaOrigem.Text));
  try
    if (vObjComanda.ComNumero = 0) then
    begin
      if (rbComanda.Checked = True) then
        vMsgComanda := sLineBreak + 'Comanda: ' + edtMesaOrigem.Text + sLineBreak + sLineBreak + 'não foi encontrada. Verifique.'
      else
        vMsgComanda := sLineBreak + 'Mesa: ' + edtMesaOrigem.Text + sLineBreak + sLineBreak + 'não foi encontrada. Verifique.';

      MessageDlg(vMsgComanda, mtWarning, [mbOK], 0);
      edtMesaOrigem.Clear;
      edtMesaOrigem.SetFocus;
    end
    else
    begin
      //Pego o número da comanda digitada
      vComanda := StrToInt(edtMesaOrigem.Text);

      //Verifico se existe a comanda digitada
      vVenda := UClassOrcamento.VerificaSeExisteComanda(StrToInt(edtMesaOrigem.Text),
                                                        pTipo);

      if (vVenda = 0) then
      begin
        if (rbComanda.Checked = True) then
          vMsgComanda := sLineBreak + 'Comanda: ' + edtMesaOrigem.Text + sLineBreak + sLineBreak + 'não foi encontrada. Verifique.'
        else
          vMsgComanda := sLineBreak + 'Mesa: ' + edtMesaOrigem.Text + sLineBreak + sLineBreak + 'não foi encontrada. Verifique.';

        MessageDlg(vMsgComanda, mtWarning, [mbOK], 0);
        Exit;
      end;

      grpDestino.Enabled := True;
      edtMesaDestino.SetFocus;

      UClassOrcamento.MarcarProdutosTransferencia('N',
                                                  IfThen(rbComanda.Checked = True, 'C', 'M'),
                                                  vVenda,
                                                  StrToInt(edtMesaOrigem.Text));

      UClassOrcamento.AbrirQueryJuntaOrigem(StrToInt(edtMesaOrigem.Text),
                                            pTipo);

      if (rbComanda.Checked = True) then
        DMOrcamento.fdqryJUNTAR_COMANDA.Refresh
      else
        DMOrcamento.fdqryJUNTAR_MESA.Refresh;
    end;
  finally
    FreeAndNil(vObjComanda);
  end;
end;

end.
