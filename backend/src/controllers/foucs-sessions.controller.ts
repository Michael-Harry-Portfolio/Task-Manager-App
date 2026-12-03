import { Response } from 'express';
import { pool } from '../db/database';
import { AuthRequest } from '../middleware/auth.middleware';

// Save a completed focus session

export async function createFocusSession(req: AuthRequest, res: Response) {
    try{
        const userId = req.userId;
        const { focus_minutes } = req.body;

    if(!userId) {
        return res.status(401).json({
            message:  'Unauthorized',
        });
    }  

     if (
        !Number.isInteger(focus_minutes) || 
        focus_minutes < 1 ||
        focus_minutes > 120
    ){
        return res.status(400).json({
            message: 'Focus duration must be an integer between 1 and 120 minutes',
        });
    }
const result = await pool.query(
      `INSERT INTO focus_sessions (user_id, focus_minutes)
       VALUES ($1, $2)
       RETURNING id, focus_minutes, completed_at`,
      [userId, focus_minutes]
    );

    return res.status(201).json({
      message: 'Focus session saved successfully',
      session: result.rows[0],
    });
  } catch (error) {
    console.error('Create focus session error:', error);

    return res.status(500).json({
      message: 'Server error while saving focus session',
    });
  }
}

// Retrieve the user's focus statistics
export async function getFocusStats(req: AuthRequest, res: Response) {
  try {
    const userId = req.userId;

    if (!userId) {
      return res.status(401).json({
        message: 'Unauthorized',
      });
    }

    const result = await pool.query(
      `SELECT
         COUNT(*)::int AS completed_sessions,
         COALESCE(SUM(focus_minutes), 0)::int AS total_focus_minutes
       FROM focus_sessions
       WHERE user_id = $1`,
      [userId]
    );

    return res.status(200).json({
      stats: result.rows[0],
    });
  } catch (error) {
    console.error('Get focus stats error:', error);

    return res.status(500).json({
      message: 'Server error while retrieving focus statistics',
    });
  }
}
