'use client';
import { useEffect, useState } from 'react';
import { siteConfig } from '@/site.config';
import { createClient } from '@/lib/supabase/client';

export function useWhatsappNumber() {
  const [whatsapp, setWhatsapp] = useState(siteConfig.whatsapp);
  useEffect(() => {
    createClient().from('site_settings').select('value').eq('key', 'whatsapp').maybeSingle()
      .then(({ data }) => { if (data?.value) setWhatsapp(data.value); });
  }, []);
  return whatsapp;
}
