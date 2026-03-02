import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { FilterQuery, Model } from 'mongoose';
import { BaseRepository } from '~core/base/base.repository';
import { CursorPaginationOptions, ResultDoc } from '~core/base/base-repository.interface';
import { PaginationWithCursorResponse } from '~core/http/responses/pagination-with-cursor.response';
import { PostSave, PostSaveDocument } from '~posts/schemas/post-save.schema';

@Injectable()
export class PostSaveRepository extends BaseRepository<PostSaveDocument> {
    constructor(
        @InjectModel(PostSave.name)
        private readonly postSaveModel: Model<PostSaveDocument>
    ) {
        super(postSaveModel);
    }

    async cursorPaginateWithPopulate<L extends boolean = true>(
        query: FilterQuery<PostSave>,
        options: CursorPaginationOptions<PostSave> & { lean?: L }
    ): Promise<PaginationWithCursorResponse<ResultDoc<PostSave, L>>> {
        return this.cursorPaginate<L>(query, options);
    }
}
