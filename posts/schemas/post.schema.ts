import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Document, ObjectId } from 'mongoose';
import * as mongoose from 'mongoose';
import { Transform, Type } from 'class-transformer';
import { User } from '~users/schemas/user.schema';
import { PostStatusEnum } from '~posts/enums/post-status.enum';
import { ReviewPermissionEnum } from '~posts/enums/review-permission.enum';
import { Category } from '~categories/schemas/category.schema';
import { Attachment, AttachmentSchema } from '~posts/schemas/attachment.sub-schema';
import { RichTextOp, RichTextOpSchema } from '~posts/schemas/rich-text.sub-schema';
import { Address } from '~locations/types/address.type';
import { UserProfile } from '~users/schemas/user-profile.schema';
import { BADGE_PRIORITY, UserBadgeEnum } from '~auth/enums/badge.enum';
import { PostModerationStateEnum } from '~content-moderation/enums/post-moderation-state.enum';
import { env } from '~config/env.config';

export type PostDocument = Posts & Document;

@Schema({ _id: false })
export class Location {
    @Prop({ type: String, enum: ['Point'] })
    type: string;

    @Prop({ type: [Number], required: true })
    coordinates: number[];

    @Prop({
        type: {
            formatted: { type: String, required: false },
            street: { type: String, default: null },
            city: { type: String, default: null },
            state: { type: String, default: null },
            country: { type: String, default: null },
            postalCode: { type: String, default: null }
        },
        required: false
    })
    address?: Address;

    @Prop({ type: String })
    name: string;

    @Prop({ type: Number })
    lat: number;

    @Prop({ type: Number })
    lng: number;
}

export const LocationSchema = SchemaFactory.createForClass(Location);

@Schema({ timestamps: true })
export class Posts {
    @Transform(({ value }) => value.toString())
    _id: ObjectId | string;

    @Prop()
    title: string;

    @Prop({
        trim: true
    })
    content: string;

    @Prop({ type: mongoose.Schema.Types.ObjectId, ref: 'User' })
    @Type(() => User)
    author: User;

    @Prop({ type: mongoose.Schema.Types.ObjectId, ref: 'Category' })
    @Type(() => Category)
    category: string;

    @Prop({ type: Number, default: 0 })
    reviewCount?: number;

    @Prop({ type: Number, default: 0 })
    reviewAvgRating?: number;

    @Prop({ type: Number, default: 0 })
    likeCount?: number;

    @Prop({ type: Number, default: 0 })
    shareCount?: number;

    @Prop({ type: Number, default: 0 })
    viewCount?: number;

    @Prop({ type: [AttachmentSchema], default: [] })
    attachments?: Attachment[];

    @Prop({ type: LocationSchema })
    location: Location;

    @Prop({ type: String, enum: PostStatusEnum, default: PostStatusEnum.PENDING })
    status: PostStatusEnum;

    @Prop({ type: [String] })
    hashTags?: string[];

    createdAt?: Date;

    updatedAt?: Date;

    @Prop({ type: Date })
    publishedAt?: Date;

    @Prop({ type: String })
    searchText?: string;

    @Prop({ type: String, enum: UserBadgeEnum, default: UserBadgeEnum.NONE })
    authorBadge?: UserBadgeEnum;

    @Prop({
        type: Number,
        default: BADGE_PRIORITY[UserBadgeEnum.NONE],
        min: BADGE_PRIORITY[UserBadgeEnum.NONE],
        max: BADGE_PRIORITY[UserBadgeEnum.GOLD]
    })
    authorBadgePriority?: number;

    userProfile?: UserProfile;

    @Prop({ type: [String] })
    rejectReasons?: string[];

    @Prop({ type: Boolean, default: false })
    enableLocationRealtime: boolean;

    @Prop({ type: [String] })
    moderationFlaggedLabels?: string[];

    @Prop({
        type: String,
        enum: Object.values(PostModerationStateEnum),
        default: PostModerationStateEnum.PENDING,
        index: true
    })
    moderationState?: PostModerationStateEnum;

    @Prop({ type: String, enum: ReviewPermissionEnum, default: ReviewPermissionEnum.EVERYONE })
    reviewPermission?: ReviewPermissionEnum;

    @Prop({ type: Number, default: env.POST_REPUTATION.INITIAL_POINTS })
    reputationScore?: number;

    @Prop({ type: Boolean, default: false })
    allowPostPhoneNumber?: boolean;

    /**
     * Rich text content in Quill Delta JSON format
     * Array of operations containing text, images, videos with formatting
     */
    @Prop({ type: [RichTextOpSchema], default: undefined })
    richContent?: RichTextOp[];

    /**
     * List of blobNames extracted from richContent for media management
     * Used for moderation and cleanup of embedded assets
     */
    @Prop({ type: [String], default: [] })
    embeddedAssets?: string[];

    /**
     * Runtime property: Map of blobName -> signedUrl for embedded assets
     * Not persisted to database, populated during response mapping
     */
    richContentSignedUrls?: Record<string, string>;
}

const PostSchema = SchemaFactory.createForClass(Posts);

PostSchema.index({ searchText: 'text' });
PostSchema.virtual('userProfile', {
    ref: 'UserProfile',
    localField: 'author',
    foreignField: 'user',
    justOne: true
});
PostSchema.index({ location: '2dsphere', author: 1, status: 1, authorBadgePriority: -1, createdAt: -1, _id: -1 });
PostSchema.index({ author: 1, status: 1, _id: -1 });
export { PostSchema };
