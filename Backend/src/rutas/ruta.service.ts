import { HttpException, Injectable, } from '@nestjs/common';
import { CreateRutaDto } from './dto/create-ruta.dto';
import { UpdateRutaDto } from './dto/update-ruta.dto';
import { PrismaService } from 'src/prisma/prisma.service';


@Injectable()
export class RutaService {

  constructor(
    private prisma: PrismaService 
  ) {}

  async create(body: any) {
    //validacion logica de negocio
    //aquella que se realiza con una o varias 
    //consultas de base de datos
    //Determinamos si la placa ya existe

    //1. validar que la Ruta exista
    let existeRuta = await
      this.prisma.ruta.findFirst({
        where: {Id_ruta: body.Id_ruta}});
    if (!existeRuta){
      throw new HttpException({
        status: 400,
        error: "El ruta no existe"
      }, 400
      )
    }


    //2. validar que la placa no exista
    let existePlaca = await this.prisma.ruta.findFirst({
      where: {Ruta: body.placa}});
    if (existePlaca){
      throw new HttpException({
        status: 400,
        error: "La ruta ya existe"
      }, 400
      )
    }

    //3. si las dos validaciones son correctas
    //
    return this.prisma.ruta.create({
      data: body
    })
    }



  findAll() {
    return this.prisma.ruta.findMany({
      orderBy: [{Id_ruta: 'asc'}]
    })
  }

  findOne(id: number) {
    return this.prisma.ruta.findFirst({
      where:{Id_ruta:id}
    }) 
  }

  async update(id: number, 
          body: any){
    return await this.prisma.ruta.update({
      where: {Id_ruta: id},
      data: body
    });
  }

  async remove(id: number) {
    await this.prisma.ruta.delete({
      where: {Id_ruta: id}
    })
    return{
      "exito" : true,
      "mensaje" : "Eliminado correctamente ",
      "id" : id 
    }
  }
}
