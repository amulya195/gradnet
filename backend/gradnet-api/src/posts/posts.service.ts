import { Injectable } from '@nestjs/common';
import { PrismaService } from '../prisma/prisma.service';

@Injectable()
export class PostsService {
  constructor(private prisma: PrismaService) {}

  create(content: string, userId: number) {
    return this.prisma.post.create({
      data: {
        content,
        authorId: userId,
      },
    });
  }

  async findAll(page = 1, limit = 10) {
    const skip = (page - 1) * limit;

    const posts = await this.prisma.post.findMany({
      skip,
      take: limit,
      include: {
        author: {
          select: { id: true, email: true },
        },
        comments: true,
        likes: true,
      },
      orderBy: { createdAt: 'desc' },
    });

    const total = await this.prisma.post.count();

    return {
      data: posts,
      meta: {
        total,
        page,
        limit,
        totalPages: Math.ceil(total / limit),
      },
    };
  }

  delete(postId: number, userId: number) {
    return this.prisma.post.deleteMany({
      where: { id: postId, authorId: userId },
    });
  }

  addComment(postId: number, userId: number, content: string) {
    return this.prisma.comment.create({
      data: {
        content,
        postId,
        userId,
      },
    });
  }

  async toggleLike(postId: number, userId: number) {
    const existing = await this.prisma.like.findUnique({
      where: {
        postId_userId: { postId, userId },
      },
    });

    if (existing) {
      return this.prisma.like.delete({
        where: { id: existing.id },
      });
    }

    return this.prisma.like.create({
      data: { postId, userId },
    });
  }
}
