import { describe, expect, it } from 'vitest';
import {
  getPriorityWeight,
  getTimeRemainingLabel,
  parseDueDateTime,
  toIsoDate,
} from './dateUtils';

describe('dateUtils', () => {
  it('parses an assignment due date and time', () => {
    const due = parseDueDateTime('2026-12-10', '14:30');
    expect(due.getFullYear()).toBe(2026);
    expect(due.getMonth()).toBe(11);
    expect(due.getDate()).toBe(10);
  });

  it('returns overdue labels for past deadlines', () => {
    const result = getTimeRemainingLabel(
      '2026-12-09',
      '10:00',
      new Date('2026-12-09T12:00:00')
    );
    expect(result.urgency).toBe('overdue');
  });

  it('orders assignment priorities consistently', () => {
    expect(getPriorityWeight('urgent')).toBeGreaterThan(getPriorityWeight('high'));
    expect(getPriorityWeight('high')).toBeGreaterThan(getPriorityWeight('medium'));
  });

  it('formats an ISO date without timezone drift', () => {
    expect(toIsoDate(2026, 11, 9)).toBe('2026-12-09');
  });
});
