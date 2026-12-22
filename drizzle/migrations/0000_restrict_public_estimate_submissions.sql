DROP POLICY "Anyone can insert estimates" ON public.estimates;

CREATE POLICY "Public can submit new unpaid estimates"
ON public.estimates
FOR INSERT
TO anon, authenticated
WITH CHECK (
  status = 'pending'
  AND payment_status = 'unpaid'
  AND amount_paid = 0
  AND payment_option IS NULL
  AND payment_reference IS NULL
  AND amount_due IS NULL
  AND payment_channel IS NULL
  AND paid_at IS NULL
  AND grand_total >= 0
  AND jsonb_typeof(line_items) = 'array'
  AND char_length(client_name) <= 200
  AND char_length(client_email) <= 320
  AND char_length(package_name) <= 200
  AND char_length(coalesce(custom_features, '')) <= 10000
);