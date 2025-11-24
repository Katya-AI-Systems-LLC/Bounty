import { Router } from 'express';
import { searchOSINT, getOSINTResult } from '../controllers/osint';

export const osintRouter = Router();

osintRouter.post('/search', searchOSINT);
osintRouter.get('/results/:id', getOSINTResult);

