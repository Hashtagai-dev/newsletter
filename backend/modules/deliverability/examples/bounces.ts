// Reference: what to do with delivery events from the email provider (SES, Postmark, SendGrid… via webhooks).
// Hard bounces and complaints stop all future email to that address at once; soft bounces only after
// several in a row. Sending to addresses that bounce or complain destroys the sender's reputation.
export type DeliveryEvent =
  | { type: 'delivered'; email: string; at: string }
  | { type: 'bounce'; email: string; at: string; bounceType: 'hard' | 'soft'; smtpCode?: string }
  | { type: 'complaint'; email: string; at: string }
  | { type: 'unsubscribe'; email: string; at: string };

export interface AddressHealth { consecutiveSoftBounces: number; suppressed: null | 'hard_bounce' | 'complaint' | 'repeated_soft_bounce' | 'unsubscribed' }

export const SOFT_BOUNCE_LIMIT = 3;

export function applyEvent(health: AddressHealth, event: DeliveryEvent): AddressHealth {
  if (health.suppressed) return health;                               // suppression is sticky; only an admin lifts it
  switch (event.type) {
    case 'delivered':   return { ...health, consecutiveSoftBounces: 0 };
    case 'complaint':   return { ...health, suppressed: 'complaint' };
    case 'unsubscribe': return { ...health, suppressed: 'unsubscribed' };
    case 'bounce': {
      // Some providers label mailbox-does-not-exist (5.1.1) as soft; treat permanent 5.x.x codes as hard.
      const permanent = event.bounceType === 'hard' || /^5\.\d+\.\d+$/.test(event.smtpCode ?? '');
      if (permanent) return { ...health, suppressed: 'hard_bounce' };
      const consecutiveSoftBounces = health.consecutiveSoftBounces + 1;
      return { consecutiveSoftBounces, suppressed: consecutiveSoftBounces >= SOFT_BOUNCE_LIMIT ? 'repeated_soft_bounce' : null };
    }
  }
}

/** Campaign-level guard: pause sending when the rates suggest a bad list (thresholds from provider guidance). */
export function shouldPause(stats: { sent: number; bounced: number; complained: number }): string | null {
  if (stats.sent < 500) return null;                                  // too few to judge
  if (stats.bounced / stats.sent > 0.05) return `Bounce rate ${(100 * stats.bounced / stats.sent).toFixed(1)}% is above 5%`;
  if (stats.complained / stats.sent > 0.001) return `Complaint rate ${(100 * stats.complained / stats.sent).toFixed(2)}% is above 0.1%`;
  return null;
}
