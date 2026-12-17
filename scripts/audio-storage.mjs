import { createClient } from '@supabase/supabase-js'

export function audioStorage(env) {
  const url = env.VITE_SUPABASE_URL?.trim()
  const key = env.SUPABASE_SECRET_KEY?.trim()
  if (!url || !key) throw new Error('Preencha VITE_SUPABASE_URL e SUPABASE_SECRET_KEY no .env para enviar MP3.')
  const client = createClient(url, key, {
    auth: { persistSession: false, autoRefreshToken: false, detectSessionInUrl: false },
    global: {
      fetch: (input, options) => fetch(input, {
        ...options,
        redirect: 'error',
        signal: AbortSignal.any([...(options?.signal ? [options.signal] : []), AbortSignal.timeout(45_000)]),
      }),
    },
  })
  const bucket = client.storage.from('audio')

  return {
    async prepareBucket() {
      const { data: buckets, error } = await client.storage.listBuckets()
      if (error) throw new Error('O Supabase recusou a consulta dos buckets de Storage.')
      const audio = buckets.find(item => item.id === 'audio')
      if (audio) {
        if (!audio.public) throw new Error('O bucket audio precisa estar público.')
        return
      }
      const created = await client.storage.createBucket('audio', { public: true, allowedMimeTypes: ['audio/mpeg'] })
      if (created.error) throw new Error('O Supabase recusou a criação do bucket audio.')
    },

    async registeredUsage() {
      const { data, error } = await client.rpc('card_audio_uso_mes')
      const count = Number(data)
      if (error || data == null || !Number.isSafeInteger(count) || count < 0) {
        throw new Error('Não foi possível consultar os caracteres registrados no Supabase.')
      }
      return count
    },

    async registrations(ids) {
      const rows = new Map()
      for (let start = 0; start < ids.length; start += 100) {
        const { data, error } = await client.from('card_audio')
          .select('card_id,arquivo,hash').in('card_id', ids.slice(start, start + 100))
        if (error) throw new Error('Não foi possível consultar os registros de áudio.')
        for (const row of data) rows.set(row.card_id, row)
      }
      return rows
    },

    async publish(row, audio, previous) {
      const { error: uploadError } = await bucket.upload(row.arquivo, audio, {
        contentType: 'audio/mpeg', cacheControl: '31536000', upsert: false,
      })
      if (uploadError) {
        // Uma interrupção pode deixar o objeto recém-enviado sem o registro no banco.
        const { data } = bucket.getPublicUrl(row.arquivo)
        const response = await fetch(data.publicUrl, { method: 'HEAD', signal: AbortSignal.timeout(10_000) })
        if (!response.ok || response.headers.get('content-type')?.split(';')[0] !== 'audio/mpeg'
            || Number(response.headers.get('content-length')) !== audio.length) {
          throw new Error(`O Supabase recusou o upload de ${row.card_id}.`)
        }
      }
      const { error } = await client.from('card_audio').upsert(row, { onConflict: 'card_id' })
      if (error) throw new Error(`O Supabase recusou o registro de ${row.card_id}.`)

      if (previous && previous.arquivo !== row.arquivo) {
        const { data: latest, error: readError } = await client.from('card_audio')
          .select('arquivo').eq('card_id', row.card_id).single()
        if (readError) throw new Error(`Não foi possível confirmar a troca do MP3 de ${row.card_id}.`)
        if (latest.arquivo === row.arquivo) {
          const removed = await bucket.remove([previous.arquivo])
          if (removed.error) throw new Error(`O novo MP3 de ${row.card_id} foi registrado. A remoção do anterior falhou.`)
        }
      }
    },
  }
}
