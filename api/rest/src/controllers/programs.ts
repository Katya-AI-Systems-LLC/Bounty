import { Request, Response } from 'express';

export const getPrograms = async (req: Request, res: Response) => {
  try {
    // TODO: Implement
    res.json({ programs: [] });
  } catch (error) {
    res.status(500).json({ error: 'Failed to get programs' });
  }
};

export const getProgram = async (req: Request, res: Response) => {
  try {
    const { id } = req.params;
    // TODO: Implement
    res.json({ program: { id } });
  } catch (error) {
    res.status(500).json({ error: 'Failed to get program' });
  }
};

export const createProgram = async (req: Request, res: Response) => {
  try {
    // TODO: Implement
    res.status(201).json({ program: req.body });
  } catch (error) {
    res.status(500).json({ error: 'Failed to create program' });
  }
};

