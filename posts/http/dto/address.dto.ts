import { ApiProperty } from '@nestjs/swagger';
import { IsString, IsOptional } from 'class-validator';

export class AddressDto {
    @IsString()
    @IsOptional()
    @ApiProperty({ description: 'Formatted address string', required: true })
    formatted: string;

    @IsString()
    @IsOptional()
    @ApiProperty({ description: 'Street address', required: false })
    street?: string;

    @IsString()
    @IsOptional()
    @ApiProperty({ description: 'City name', required: false })
    city?: string;

    @IsString()
    @IsOptional()
    @ApiProperty({ description: 'State or province', required: false })
    state?: string;

    @IsString()
    @IsOptional()
    @ApiProperty({ description: 'Country name', required: false })
    country?: string;

    @IsString()
    @IsOptional()
    @ApiProperty({ description: 'Postal code', required: false })
    postalCode?: string;
}
