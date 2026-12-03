import { Router } from 'express';
import {
    createFocusSession,
    getFocusStats,
} from '../controllers/foucs-sessions.controller';
import { authenticateToken } from '../middleware/auth.middleware';

const router = Router(); 

router.post('/', authenticateToken, createFocusSession);
router.get('/stats', authenticateToken, getFocusStats);

export default router;