import {
    Body,
    Controller,
    Delete,
    Get,
    Param,
    Post,
    Put,
    Query,
    Req,
    UseGuards,
    HttpCode,
    HttpStatus
} from '@nestjs/common';
import { ApiTags, ApiOperation, ApiResponse, ApiParam, ApiBody, ApiBearerAuth, ApiQuery } from '@nestjs/swagger';
import ParamsWithId from '~core/http/dto/params-with-id';
import { PostsService } from '~posts/services/posts.service';
import RequestWithUser from '~users/types/request-with-user.type';
import { PostDocument, Posts } from '~posts/schemas/post.schema';
import { UpdatePostDto } from '../dto/update-post.dto';
import { CreatePostDto } from '../dto/create-post.dto';
import { GetMyPostsDto } from '../dto/get-my-posts.dto';
import { GetNextPostDto } from '../dto/get-next-post.dto';
import { JwtAuthenticationGuard } from '~auth/http/guards/jwt-authentication.guard';
import { BlockedUserGuard as BlockedStatusGuard } from '~auth/http/guards/blocked-user.guard';
import { Pagination, PaginationParams } from '~core/decorators/pagination.decorator';
import { PaginationWithCursorResponse } from '~core/http/responses/pagination-with-cursor.response';
import { BadgeAuthVerifyOtpDto } from '~badge-auth/http/dto/badge-auth-verify-otp.dto';
import { BadgeAuthSessionId } from '~auth/decorators/badge-auth-session-id.decorator';
import { BadgeAuthProgress } from '~badge-auth/types/badge-auth-progress.type';
import { BadgePostService } from '~posts/services/badge-post.service';
import { BadgeAuthSelectPhoneDto } from '~badge-auth/http/dto/badge-auth-select-phone.dto';
import { UserId } from '~core/decorators/id.decorator';
import { CheckBlocked } from '~user-blocks/http/decorators/check-blocked.decorator';
import { BlockedUserGuard } from '~user-blocks/http/guards/blocked-user.guard';
import { LocationDto } from '../dto/location.dto';

@ApiTags('Posts')
@Controller('posts')
@ApiBearerAuth()
@UseGuards(JwtAuthenticationGuard)
export default class PostsController {
    constructor(
        private readonly postsService: PostsService,
        private readonly badgePostService: BadgePostService
    ) {}

    @Get('hashtag/:hashtag')
    @ApiOperation({ summary: 'Get posts by hashtag' })
    @ApiParam({ name: 'hashtag', description: 'Hashtag to find posts for (without # prefix)' })
    @ApiQuery({ name: 'pagination', description: 'Pagination parameters' })
    @ApiResponse({ status: 200, description: 'Posts retrieved successfully' })
    @ApiResponse({ status: 404, description: 'Posts not found' })
    async getPostsByHashtag(
        @Param('hashtag') hashtag: string,
        @Pagination() pagination: PaginationParams,
        @Req() req: RequestWithUser
    ): Promise<PaginationWithCursorResponse<Posts>> {
        return this.postsService.getPostsByHashtag(hashtag, pagination, req.user);
    }

    @Get('user/:id/next')
    @ApiOperation({ summary: 'Get next post for a user' })
    @ApiParam({ name: 'id', description: 'User ID of the post owner' })
    @ApiQuery({ name: 'currentPostId', description: 'Current post ID (cursor)', required: false })
    @ApiResponse({ status: 200, description: 'Next post retrieved successfully' })
    @ApiResponse({ status: 404, description: 'No more posts available' })
    async getNextPostByUser(
        @Param() { id }: ParamsWithId,
        @Query() dto: GetNextPostDto,
        @Req() req: RequestWithUser
    ): Promise<Posts> {
        return this.postsService.getNextPostByUser(dto, req.user, id);
    }

    @Get('my')
    @ApiOperation({ summary: 'Get my posts' })
    @ApiResponse({ status: 200, description: 'Posts retrieved successfully' })
    @ApiResponse({ status: 400, description: 'Validation error' })
    async getMyPosts(
        @Req() req: RequestWithUser,
        @Pagination() pagination: PaginationParams,
        @Query() query: GetMyPostsDto
    ): Promise<PaginationWithCursorResponse<Posts>> {
        return this.postsService.getMyPosts(req.user, pagination, query);
    }

    @Get(':id')
    @ApiOperation({ summary: 'Get a specific post by ID' })
    @ApiParam({ name: 'id', description: 'Post ID' })
    @ApiResponse({ status: 200, description: 'Post retrieved successfully' })
    @ApiResponse({ status: 404, description: 'Post not found' })
    @UseGuards(BlockedUserGuard)
    @CheckBlocked({ targetLevel: 'post', param: 'id' })
    async getPost(
        @Param() { id }: ParamsWithId,
        @Req() req: RequestWithUser,
        @Query() location: LocationDto
    ): Promise<Posts> {
        return this.postsService.getPostDetail(id, req.user, location);
    }

    @Post()
    @UseGuards(BlockedStatusGuard)
    @ApiOperation({ summary: 'Create a new post' })
    @ApiBody({ type: CreatePostDto })
    @ApiResponse({ status: 201, description: 'Post created successfully' })
    async createPost(
        @Body() post: CreatePostDto,
        @Req() req: RequestWithUser
    ): Promise<PostDocument | BadgeAuthProgress> {
        return this.postsService.create(post, req.user);
    }

    @Put(':id')
    @ApiOperation({ summary: 'Update a post completely' })
    @ApiParam({ name: 'id', description: 'Post ID' })
    @ApiBody({ type: UpdatePostDto })
    @ApiResponse({ status: 200, description: 'Post updated successfully', type: Post })
    @ApiResponse({ status: 404, description: 'Post not found' })
    @ApiResponse({ status: 403, description: 'Forbidden' })
    async updatePost(
        @Param() { id }: ParamsWithId,
        @Body() post: UpdatePostDto,
        @Req() req: RequestWithUser
    ): Promise<PostDocument | BadgeAuthProgress> {
        return this.postsService.update(id, post, req.user);
    }

    @Delete(':id')
    @ApiOperation({ summary: 'Delete a post' })
    @ApiParam({ name: 'id', description: 'Post ID' })
    @ApiResponse({ status: 200, description: 'Post deleted successfully' })
    @ApiResponse({ status: 404, description: 'Post not found' })
    async deletePost(@Param() { id }: ParamsWithId, @Req() req: RequestWithUser): Promise<void> {
        return this.postsService.delete(id, req.user);
    }

    @Post('badge/send-otp-step')
    @ApiOperation({ summary: 'Send OTP for badge post creation verification' })
    @ApiResponse({ status: 200, description: 'OTP sent successfully' })
    @HttpCode(HttpStatus.OK)
    async sendBadgeOtpStep(
        @Body() dto: BadgeAuthSelectPhoneDto,
        @BadgeAuthSessionId() sessionId: string,
        @UserId() userId: string
    ): Promise<BadgeAuthProgress> {
        return this.badgePostService.sendOtpStep(sessionId, dto, userId);
    }

    @Post('badge/verify-otp-step')
    @ApiOperation({ summary: 'Verify OTP for badge post creation step' })
    @ApiResponse({ status: 200, description: 'OTP verified successfully' })
    @HttpCode(HttpStatus.OK)
    async verifyBadgeOtpStep(
        @Body() dto: BadgeAuthVerifyOtpDto,
        @BadgeAuthSessionId() sessionId: string,
        @UserId() userId: string
    ): Promise<BadgeAuthProgress> {
        return this.badgePostService.verifyOtpStep(sessionId, dto, userId);
    }
}
