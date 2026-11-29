import { Body, Controller, Get, Param, Post } from '@nestjs/common';
import { CurrentUser } from '../auth/current-user.decorator';
import type { JwtPayload } from '../auth/jwt-auth.guard';
import { CollectionsService } from './collections.service';
import { CollectionNameDto } from './dto/collection-name.dto';
import { JoinCollectionDto } from './dto/join-collection.dto';

// Routes that act on one collection live in CollectionMemberController, behind the membership guard.
@Controller('collection-items')
export class CollectionsController {
  constructor(private readonly collectionsService: CollectionsService) {}

  @Get('id')
  getCollectionItems(@CurrentUser() user: JwtPayload, @Param('id') id: string) {
    return this.collectionsService.getTitlesCollectionById(user.sub, id);
  }
}
