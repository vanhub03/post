import { ApiProperty } from '@nestjs/swagger';
import { IsNumber, IsString, IsOptional, ValidateNested } from 'class-validator';
import { AddressDto } from './address.dto';
import { Type } from 'class-transformer';
import { Latitude, Longitude } from '~core/validators/coordinates.validator';

export class LocationDto {
    @IsString()
    @IsOptional()
    @ApiProperty({ description: 'Name', required: false })
    name?: string;

    @IsOptional()
    @ValidateNested()
    @Type(() => AddressDto)
    @ApiProperty({ description: 'Address', required: false, type: AddressDto })
    address?: AddressDto;

    @Type(() => Number)
    @IsNumber()
    @IsOptional()
    @Latitude()
    @ApiProperty({ description: 'Latitude', required: true })
    lat: number;

    @Type(() => Number)
    @IsNumber()
    @IsOptional()
    @Longitude()
    @ApiProperty({ description: 'Longitude', required: true })
    lng: number;
}
