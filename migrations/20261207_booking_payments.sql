-- X7 Studios booking payment ledger and Yoco webhook idempotency
CREATE TABLE IF NOT EXISTS booking_payments (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  booking_id INTEGER NOT NULL,
  provider TEXT NOT NULL DEFAULT 'yoco',
  currency TEXT NOT NULL DEFAULT 'ZAR',
  total_amount_cents INTEGER NOT NULL,
  deposit_amount_cents INTEGER NOT NULL,
  amount_paid_cents INTEGER NOT NULL DEFAULT 0,
  checkout_id TEXT UNIQUE,
  payment_url TEXT,
  status TEXT NOT NULL DEFAULT 'pending',
  reminder_stage INTEGER NOT NULL DEFAULT 0,
  next_reminder_at TEXT,
  last_reminder_at TEXT,
  paid_at TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_booking_payments_booking ON booking_payments(booking_id, created_at);
CREATE INDEX IF NOT EXISTS idx_booking_payments_reminders ON booking_payments(status, next_reminder_at);
CREATE TABLE IF NOT EXISTS payment_webhook_events (
  event_id TEXT PRIMARY KEY,
  event_type TEXT NOT NULL,
  checkout_id TEXT,
  processed_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
