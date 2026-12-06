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
    RLLabel1: TRLLabel;
    RLLabel2: TRLLabel;
    RLLabel3: TRLLabel;
    RLLabel4: TRLLabel;
    RLLabel5: TRLLabel;
    RLDBText1: TRLDBText;
    RLLabel6: TRLLabel;
    RLDBText2: TRLDBText;
    RLBand2: TRLBand;
    RLLabel7: TRLLabel;
    RLDBText3: TRLDBText;
    RLLabel8: TRLLabel;
    RLDBText4: TRLDBText;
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
