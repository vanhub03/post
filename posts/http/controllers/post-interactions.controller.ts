import { Controller, Post, Body, Get, Param, Delete, UseGuards, Request, Req, Put } from '@nestjs/common';
import { ApiBearerAuth, ApiOperation, ApiResponse, ApiTags, ApiParam } from '@nestjs/swagger';
import { PostInteractionsService } from '~posts/services/post-interactions.service';
import { CreatePostShareDto } from '~posts/http/dto/create-post-share.dto';
import { CreateReviewPostDto } from '~posts/http/dto/create-review-post.dto';
import { JwtAuthenticationGuard } from '~auth/http/guards/jwt-authentication.guard';
import { BlockedUserGuard } from '~auth/http/guards/blocked-user.guard';
import RequestWithUser from '~users/types/request-with-user.type';
import { Pagination, PaginationParams } from '~core/decorators/pagination.decorator';
import { Locker } from '~core/decorators/lock.decorator';
import { Id, ReviewId } from '~core/decorators/id.decorator';
import { UpdateReviewPostDto } from '../dto/update-review-post.dto';
import { PostReviewsService } from '~posts/services/post-reviews.service';
import { CheckBlocked } from '~user-blocks/http/decorators/check-blocked.decorator';
import ParamsWithId from '~core/http/dto/params-with-id';

@ApiTags('post interactions')
@Controller('post-interactions')
@ApiBearerAuth()
@UseGuards(JwtAuthenticationGuard)
export class PostInteractionsController {
    constructor(
        private readonly postInteractionsService: PostInteractionsService,
        private readonly postReviewsService: PostReviewsService
    ) {}

    @Post(':id/shares')
    @ApiOperation({ summary: 'Share a post' })
    @ApiResponse({ status: 201 })
    @CheckBlocked({ targetLevel: 'post', param: 'id' })
    sharePost(@Body() createShareDto: CreatePostShareDto, @Req() req: RequestWithUser, @Param('id') postId: string) {
        return this.postInteractionsService.sharePost(createShareDto, req.user, postId);
    }

    @Post(':id/reviews')
    @UseGuards(BlockedUserGuard)
    @ApiOperation({ summary: 'Review a post (comment with rating)' })
    @ApiResponse({ status: 201, description: 'Review posted successfully' })
    @ApiResponse({ status: 403, description: 'User has reached the maximum number of reviews for this post' })
    @Locker({
        key: (req: RequestWithUser) => `lock:review-post:${req.params.id}`,
        ttl: 1000
    })
    @CheckBlocked({ targetLevel: 'post', param: 'id' })
    reviewPost(@Body() createReviewDto: CreateReviewPostDto, @Req() req: RequestWithUser, @Param('id') postId: string) {
        return this.postReviewsService.reviewPost(createReviewDto, req.user, postId);
    }

    @Put(':id/reviews/:reviewId')
    @ApiOperation({ summary: 'Update a review post' })
    @ApiResponse({ status: 200, description: 'Review updated successfully' })
    @ApiResponse({ status: 404, description: 'Review not found' })
    updateReviewPost(
        @Body() updateReviewDto: UpdateReviewPostDto,
        @Req() req: RequestWithUser,
        @Param('id') postId: string,
        @Param('reviewId') reviewId: string
    ) {
        return this.postReviewsService.updateReviewPost(reviewId, req.user, postId, updateReviewDto);
    }

    @Delete(':id/reviews/:reviewId')
    @ApiOperation({ summary: 'Delete a review post' })
    @ApiResponse({ status: 200, description: 'Review deleted successfully' })
    @ApiResponse({ status: 404, description: 'Review not found' })
    @Locker({
        key: (req: RequestWithUser) => `lock:review-post:${req.params.id}`,
        ttl: 1000
    })
    deleteReviewPost(@Req() req: RequestWithUser, @Id() postId: string, @ReviewId() reviewId: string) {
        return this.postReviewsService.deleteReviewPost(reviewId, req.user, postId);
    }

    @Get(':id/reviews')
    @ApiOperation({ summary: 'Get all reviews for a post' })
    @ApiResponse({ status: 200, description: 'Post reviews retrieved successfully' })
    @CheckBlocked({ targetLevel: 'post', param: 'id' })
    getPostReviews(
        @Param('id') postId: string,
        @Request() req: RequestWithUser,
        @Pagination() query: PaginationParams
    ) {
        return this.postReviewsService.getPostReviews(postId, req.user, query);
    }

    @Post(':id/likes')
    @ApiOperation({ summary: 'Like a post' })
    @ApiResponse({ status: 201, description: 'Post liked successfully' })
    @CheckBlocked({ targetLevel: 'post', param: 'id' })
    likePost(@Param('id') postId: string, @Request() req: RequestWithUser) {
        return this.postInteractionsService.likePost(postId, req.user);
    }

    @Delete(':id/likes')
    @ApiOperation({ summary: 'Unlike a post' })
    @ApiResponse({ status: 200, description: 'Post unliked successfully' })
    @ApiResponse({ status: 404, description: 'Like not found' })
    @CheckBlocked({ targetLevel: 'post', param: 'id' })
    unlikePost(@Param('id') postId: string, @Request() req: RequestWithUser) {
        return this.postInteractionsService.unlikePost(postId, req.user);
    }

    @Post(':id/saves')
    @ApiOperation({ summary: 'Save a post' })
    @ApiResponse({ status: 201, description: 'Post saved successfully' })
    @CheckBlocked({ targetLevel: 'post', param: 'id' })
    savePost(@Param('id') postId: string, @Request() req: RequestWithUser) {
        return this.postInteractionsService.savePost(postId, req.user);
    }

    @Delete(':id/saves')
    @ApiOperation({ summary: 'Unsave a post' })
    @ApiResponse({ status: 200, description: 'Post unsaved successfully' })
    @ApiResponse({ status: 404, description: 'Save not found' })
    @CheckBlocked({ targetLevel: 'post', param: 'id' })
    unsavePost(@Param('id') postId: string, @Request() req: RequestWithUser) {
        return this.postInteractionsService.unsavePost(postId, req.user);
    }

    @Get('saved-posts')
    @ApiOperation({ summary: 'Get all posts saved by current user' })
    @ApiResponse({ status: 200, description: 'Saved posts retrieved successfully' })
    getUserSavedPosts(@Request() req: RequestWithUser, @Pagination() pagination: PaginationParams) {
        return this.postInteractionsService.getUserSavedPosts(req.user, pagination);
    }

    @Post(':id/hides')
    @ApiOperation({ summary: 'Hide a post for the current user' })
    @ApiResponse({ status: 201, description: 'Post hidden successfully' })
    @CheckBlocked({ targetLevel: 'post', param: 'id' })
    hidePost(@Param('id') postId: string, @Request() req: RequestWithUser) {
        return this.postInteractionsService.hidePost(postId, req.user);
    }

    @Get(':id/view')
    @ApiOperation({ summary: 'Track a view for a post' })
    @ApiParam({ name: 'id', description: 'Post ID' })
    @ApiResponse({ status: 200, description: 'View tracked successfully' })
    @ApiResponse({ status: 404, description: 'Post not found' })
    @CheckBlocked({ targetLevel: 'post', param: 'id' })
    @Locker({
        key: (req: RequestWithUser) => `lock:track-view:${req.params.id}-${req.user._id}`,
        ttl: 1000
    })
    async trackView(@Param() { id }: ParamsWithId, @Req() req: RequestWithUser): Promise<void> {
        return this.postInteractionsService.trackPostView(id, req.user);
    }
}
