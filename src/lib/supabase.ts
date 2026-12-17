import { createClient } from '@supabase/supabase-js'

const url = import.meta.env.VITE_SUPABASE_URL as string | undefined
const key = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY as string | undefined

/** Null when the environment has no Supabase project: the app then runs on the bundled seed. */
export const supabase = url && key
  ? createClient(url, key, { auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: true } })
  : null

export async function signInWithGoogle() {
  if (!supabase) throw new Error('Login indisponível')
  const { error } = await supabase.auth.signInWithOAuth({
    provider: 'google',
    options: { redirectTo: `${window.location.origin}/entrar` },
  })
  if (error) throw error
}

export async function signOut() {
  const result = await supabase?.auth.signOut({ scope: 'local' })
  if (result?.error) throw result.error
}
