// Reference: personalising a campaign for one subscriber. Merge tags like {{ subscriber.first_name | "there" }}
// are filled with HTML-escaped values (a name like "<script>" must not become markup), and every email
// carries one-click unsubscribe headers (RFC 8058), which Gmail and Yahoo require for bulk senders.
export interface Subscriber { id: string; email: string; attributes: Record<string, string | number | boolean | null> }
export interface RenderInput { subject: string; html: string; text: string; subscriber: Subscriber; unsubscribeUrl: string; unsubscribeMailto: string }

const TAG = /\{\{\s*([a-z_]+(?:\.[a-z_]+)*)\s*(?:\|\s*"([^"]*)")?\s*\}\}/gi;

const escapeHtml = (value: string) =>
  value.replace(/[&<>"']/g, (char) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[char]!);

function lookup(path: string, subscriber: Subscriber): string | undefined {
  const [root, key] = path.split('.');
  if (root === 'subscriber' && key === 'email') return subscriber.email;
  if (root === 'subscriber' && key !== undefined) {
    const value = subscriber.attributes[key];
    return value === null || value === undefined || value === '' ? undefined : String(value);
  }
  return undefined; // unknown tags render their fallback (or nothing), never the raw tag
}

export function fillTags(template: string, subscriber: Subscriber, escape: boolean): string {
  return template.replace(TAG, (_, path: string, fallback?: string) => {
    const value = lookup(path, subscriber) ?? fallback ?? '';
    return escape ? escapeHtml(value) : value;
  });
}

/** Tags used in a template that no known field provides (shown as a warning before sending). */
export function unknownTags(template: string, knownAttributes: string[]): string[] {
  const known = new Set(['subscriber.email', ...knownAttributes.map((name) => `subscriber.${name}`)]);
  return [...template.matchAll(TAG)].map((match) => match[1]).filter((path) => !known.has(path));
}

export function renderEmail(input: RenderInput) {
  return {
    subject: fillTags(input.subject, input.subscriber, false).replace(/[\r\n]+/g, ' '),  // no header injection
    html: fillTags(input.html, input.subscriber, true),
    text: fillTags(input.text, input.subscriber, false),
    headers: {
      'List-Unsubscribe': `<${input.unsubscribeUrl}>, <${input.unsubscribeMailto}>`,
      'List-Unsubscribe-Post': 'List-Unsubscribe=One-Click',
    },
  };
}
