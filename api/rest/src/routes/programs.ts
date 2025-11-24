import { Router } from 'express';
import { getPrograms, getProgram, createProgram } from '../controllers/programs';

export const programsRouter = Router();

programsRouter.get('/', getPrograms);
programsRouter.get('/:id', getProgram);
programsRouter.post('/', createProgram);

