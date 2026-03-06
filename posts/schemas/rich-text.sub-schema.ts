import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import * as mongoose from 'mongoose';
import { RichTextAttributes, RichTextInsertValue } from '../types/rich-text.types';

/**
 * Mongoose sub-schema for Quill Delta operations
 * Each operation represents a content insert with optional formatting
 */
@Schema({ _id: false })
export class RichTextOp {
    /**
     * The content to insert
     * - string: Plain text
     * - object with 'image': Embedded image (blobName)
     * - object with 'video': Embedded video (blobName)
     */
    @Prop({ type: mongoose.Schema.Types.Mixed, required: true })
    insert: RichTextInsertValue;

    /**
     * Optional formatting attributes (bold, italic, link, etc.)
     */
    @Prop({ type: Object, required: false })
    attributes?: RichTextAttributes;
}

export const RichTextOpSchema = SchemaFactory.createForClass(RichTextOp);
