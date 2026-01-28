import {
  Controller,
  Post,
  Get,
  Delete,
  Body,
  Param,
  UseGuards,
  Request,
  ParseIntPipe,
  Query,
} from '@nestjs/common';
import { PostsService } from './posts.service';
import { JwtAuthGuard } from '../auth/jwt-auth.guard';

@Controller('posts')
export class PostsController {
  constructor(private readonly postsService: PostsService) {}

  @UseGuards(JwtAuthGuard)
  @Post()
  createPost(@Body() body: { content: string }, @Request() req) {
    return this.postsService.create(body.content, req.user.sub);
  }

  @Get()
  getAllPosts(
    @Query('page') page = '1',
    @Query('limit') limit = '10',
  ) {
    return this.postsService.findAll(Number(page), Number(limit));
  }

  @UseGuards(JwtAuthGuard)
  @Delete(':id')
  deletePost(
    @Param('id', ParseIntPipe) id: number,
    @Request() req,
  ) {
    return this.postsService.delete(id, req.user.sub);
  }

  @UseGuards(JwtAuthGuard)
  @Post(':id/comment')
  commentPost(
    @Param('id', ParseIntPipe) id: number,
    @Body() body: { content: string },
    @Request() req,
  ) {
    return this.postsService.addComment(id, req.user.sub, body.content);
  }

  @UseGuards(JwtAuthGuard)
  @Post(':id/like')
  likePost(
    @Param('id', ParseIntPipe) id: number,
    @Request() req,
  ) {
    return this.postsService.toggleLike(id, req.user.sub);
  }
}
