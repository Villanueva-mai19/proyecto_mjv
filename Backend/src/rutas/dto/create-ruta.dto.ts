import { IsAlphanumeric, IsDateString, IsInt, IsNotEmpty } from "class-validator";

export class CreateRutaDto {
    @IsNotEmpty({
        message: 'Id de Ruta es requerido'
    })
    @IsInt({ 
        message: 'El id debe ser numero entero'
    })
    
    Id_ruta: number
    @IsNotEmpty({})
    @IsAlphanumeric()
    
    Placa: string;
    @IsDateString()

    Hora_Salida?: Date;
    Hora_Entrada?: Date;
    
}

