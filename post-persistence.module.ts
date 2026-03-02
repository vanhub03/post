import { Module } from '@nestjs/common';
import { MongooseModule } from '@nestjs/mongoose';
import { Posts, PostSchema } from '~posts/schemas/post.schema';
import { PostRepository } from '~posts/repositories/post.repository';

@Module({
    imports: [MongooseModule.forFeature([{ name: Posts.name, schema: PostSchema }])],
    providers: [PostRepository],
    exports: [PostRepository]
})
export class PostPersistenceModule {}
