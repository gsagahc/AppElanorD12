unit UPrintPedidos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, RLReport, Data.DB, Datasnap.DBClient,
  Vcl.Imaging.jpeg;

type
  TFormPrintPedidos = class(TForm)
    RLReportPedido: TRLReport;
    RLBand1: TRLBand;
    DsPedido: TDataSource;
    RLImage1: TRLImage;
    RLLabelElanor: TRLLabel;
    RLLabelEnderecoElanor: TRLLabel;
    RLLabelEnderecoElanor2: TRLLabel;
    RLLabelEnderecoElanor3: TRLLabel;
    RLLabel5: TRLLabel;
    RLDBText1: TRLDBText;
    RLLabel6: TRLLabel;
    RLDBText2: TRLDBText;
    RLBand2: TRLBand;
    RLLabelNome: TRLLabel;
    RLDBText3: TRLDBText;
    RLLabelFone: TRLLabel;
    RLDBText4: TRLDBText;
    RLDBText6: TRLDBText;
    RLLabel2: TRLLabel;
    RLDBText7: TRLDBText;
    RLLabel1: TRLLabel;
    RLLabel3: TRLLabel;
    RLDBText8: TRLDBText;
    RLLabel4: TRLLabel;
    RLDBText9: TRLDBText;
    RLDBText10: TRLDBText;
    RLDBText11: TRLDBText;
    RLDBText12: TRLDBText;
    RLDBText5: TRLDBText;
    RLBand3: TRLBand;
    RLDBText13: TRLDBText;
    RLDBText14: TRLDBText;
    RLDBText15: TRLDBText;
    RLDBText16: TRLDBText;
    RLDBText17: TRLDBText;
    RLLabel8: TRLLabel;
    RLLabel7: TRLLabel;
    RLLabel9: TRLLabel;
    RLLabel10: TRLLabel;
    RLLabel11: TRLLabel;
    RLLabel12: TRLLabel;
    RLBand4: TRLBand;
    RLLabel13: TRLLabel;
    RLDBText18: TRLDBText;
    RLLabel14: TRLLabel;
    RLDBText19: TRLDBText;
    RLLabel15: TRLLabel;
    RLDraw1: TRLDraw;
    RLLabel16: TRLLabel;
    RLLabel17: TRLLabel;
  private
    { Private declarations }
  public
    procedure carregarDadosPedido(IdPedido:Integer);
    { Public declarations }
  end;

var
  FormPrintPedidos: TFormPrintPedidos;

implementation
Uses UFacadePedidos;

{$R *.dfm}

{ TFormPrintPedidos }

procedure TFormPrintPedidos.carregarDadosPedido(IdPedido: Integer);
var FacadePedido:TFacadePedidos;
begin
  DSPedido.DataSet:=TDataSet(FacadePedido.retornaDataSetConsultaPedido(IdPedido));
end;

end.
