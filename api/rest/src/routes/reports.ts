import { Router } from 'express';
import { getReports, getReport, createReport, updateReport } from '../controllers/reports';

export const reportsRouter = Router();

reportsRouter.get('/', getReports);
reportsRouter.get('/:id', getReport);
reportsRouter.post('/', createReport);
reportsRouter.put('/:id', updateReport);

