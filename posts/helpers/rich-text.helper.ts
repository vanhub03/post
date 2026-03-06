import { StorageService } from '~storage/services/storage.service';
import { RichTextOp, isRichTextImageInsert, isRichTextVideoInsert } from '../types/rich-text.types';

/**
 * Extract all embedded asset blobNames from rich text content
 * Scans for image and video inserts and collects their blobNames
 *
 * @param richContent - Array of Quill Delta operations
 * @returns Array of unique blobNames for embedded assets
 */
export function extractEmbeddedAssets(richContent?: RichTextOp[]): string[] {
    if (!richContent || !Array.isArray(richContent)) {
        return [];
    }

    const assets: string[] = [];

    for (const op of richContent) {
        if (!op.insert || typeof op.insert !== 'object') {
            continue;
        }

        // Check for image insert
        if (isRichTextImageInsert(op.insert)) {
            assets.push(op.insert.image);
        }

        // Check for video insert
        if (isRichTextVideoInsert(op.insert)) {
            assets.push(op.insert.video);
        }
    }

    // Remove duplicates and return
    return [...new Set(assets)];
}

/**
 * Generate signed URL map for all embedded assets in rich content
 * Creates a lookup map of blobName -> signedUrl for frontend to resolve
 *
 * @param embeddedAssets - Array of blobNames to generate URLs for
 * @param storageService - Storage service for generating signed URLs
 * @returns Promise resolving to Map of blobName -> signedUrl
 */
export async function createRichContentSignedUrlMap(
    embeddedAssets: string[] | undefined,
    storageService: StorageService
): Promise<Record<string, string>> {
    if (!embeddedAssets || embeddedAssets.length === 0) {
        return {};
    }

    const urlMap: Record<string, string> = {};

    // Generate signed URLs in parallel for performance
    await Promise.all(
        embeddedAssets.map(async (blobName) => {
            try {
                urlMap[blobName] = await storageService.getFileUrl(blobName);
            } catch (error) {
                // Log error but don't fail the entire operation
                console.error(`Failed to generate signed URL for ${blobName}:`, error);
                urlMap[blobName] = ''; // Empty URL indicates missing/inaccessible asset
            }
        })
    );

    return urlMap;
}
/**
 * @param richContent - The original Delta Ops array (containing blobName)
 * @param urlMap - Map with structure { [blobName]: signedUrl }
 * @returns A new Delta Ops array where blobName values are replaced with the actual URLs
 */
export function injectSignedUrlsIntoRichText(richContent: RichTextOp[], urlMap: Record<string, string>): RichTextOp[] {
    if (!richContent || !Array.isArray(richContent)) {
        return [];
    }

    return richContent.map((op) => {
        const newOp = { ...op };

        if (newOp.insert && typeof newOp.insert === 'object') {
            if (isRichTextImageInsert(newOp.insert)) {
                newOp.insert = {
                    ...newOp.insert,
                    image: urlMap[newOp.insert.image] || newOp.insert.image
                };
            } else if (isRichTextVideoInsert(newOp.insert)) {
                newOp.insert = {
                    ...newOp.insert,
                    video: urlMap[newOp.insert.video] || newOp.insert.video
                };
            }
        }
        return newOp;
    });
}
/**
 * Check if a blobName represents a video file based on extension
 * Used for determining moderation service to use
 *
 * @param blobName - The blobName to check
 * @returns true if the file appears to be a video
 */
export function isVideoBlobName(blobName: string): boolean {
    return /\.(mp4|mov|avi|webm|mkv|m4v|flv|wmv)$/i.test(blobName);
}
